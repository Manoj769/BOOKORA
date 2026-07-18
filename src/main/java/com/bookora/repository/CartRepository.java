package com.bookora.repository;

import com.bookora.model.CartItem;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class CartRepository {

    private final JdbcTemplate jdbcTemplate;

    public CartRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<CartItem> rowMapper = (rs, rowNum) -> {

        CartItem item = new CartItem();

        item.setId(rs.getLong("id"));
        item.setUserId(rs.getLong("user_id"));
        item.setBookId(rs.getLong("book_id"));
        item.setQuantity(rs.getInt("quantity"));
        item.setAddedAt(rs.getTimestamp("added_at"));

        item.setTitle(rs.getString("title"));
        item.setAuthor(rs.getString("author"));
        item.setCoverImage(rs.getString("cover_image"));
        item.setPrice(rs.getDouble("price"));

        return item;
    };

    public void addToCart(Long userId, Long bookId) {

        String checkSql =
                "SELECT COUNT(*) FROM cart WHERE user_id=? AND book_id=?";

        Integer count = jdbcTemplate.queryForObject(
                checkSql,
                Integer.class,
                userId,
                bookId
        );

        if (count != null && count > 0) {

            jdbcTemplate.update(
                    "UPDATE cart SET quantity=quantity+1 WHERE user_id=? AND book_id=?",
                    userId,
                    bookId
            );

        } else {

            jdbcTemplate.update(
                    "INSERT INTO cart(user_id,book_id,quantity) VALUES(?,?,1)",
                    userId,
                    bookId
            );

        }
    }

    public List<CartItem> getCartItems(Long userId) {

        String sql = """
                SELECT
                    c.*,
                    b.title,
                    b.author,
                    b.cover_image,
                    b.price
                FROM cart c
                JOIN books b ON c.book_id=b.id
                WHERE c.user_id=?
                ORDER BY c.added_at DESC
                """;

        return jdbcTemplate.query(sql, rowMapper, userId);
    }

    public Optional<CartItem> findByUserAndBook(Long userId, Long bookId) {

        String sql = """
                SELECT
                    c.*,
                    b.title,
                    b.author,
                    b.cover_image,
                    b.price
                FROM cart c
                JOIN books b ON c.book_id=b.id
                WHERE c.user_id=? AND c.book_id=?
                """;

        List<CartItem> list = jdbcTemplate.query(
                sql,
                rowMapper,
                userId,
                bookId
        );

        return list.stream().findFirst();
    }

    public void updateQuantity(Long cartId, int quantity) {

        jdbcTemplate.update(
                "UPDATE cart SET quantity=? WHERE id=?",
                quantity,
                cartId
        );
    }

    public void removeItem(Long cartId) {

        jdbcTemplate.update(
                "DELETE FROM cart WHERE id=?",
                cartId
        );
    }

    public int getCartCount(Long userId) {

        Integer count = jdbcTemplate.queryForObject(
                "SELECT SUM(quantity) FROM cart WHERE user_id=?",
                Integer.class,
                userId
        );

        return count == null ? 0 : count;
    }

    public void clearCart(Long userId) {

        jdbcTemplate.update(
                "DELETE FROM cart WHERE user_id=?",
                userId
        );
    }
}
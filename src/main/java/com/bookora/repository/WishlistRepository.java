package com.bookora.repository;

import com.bookora.model.Book;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class WishlistRepository {

    private final JdbcTemplate jdbcTemplate;

    public WishlistRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<Book> bookRowMapper = (resultSet, rowNum) -> {

        Book book = new Book();

        book.setId(resultSet.getLong("id"));
        book.setTitle(resultSet.getString("title"));
        book.setAuthor(resultSet.getString("author"));
        book.setGenre(resultSet.getString("genre"));
        book.setRating(resultSet.getDouble("rating"));
        book.setDescription(resultSet.getString("description"));
        book.setCoverImage(resultSet.getString("cover_image"));
        book.setPublishedYear(resultSet.getInt("published_year"));

        return book;
    };

    public boolean addToWishlist(Long userId, Long bookId) {

        String sql = """
                INSERT INTO wishlist
                (user_id, book_id)
                VALUES (?, ?)
                """;

        try {

            int rowsAffected = jdbcTemplate.update(
                    sql,
                    userId,
                    bookId
            );

            return rowsAffected > 0;

        } catch (DuplicateKeyException exception) {

            return false;
        }
    }

    public boolean exists(Long userId, Long bookId) {

        String sql = """
                SELECT COUNT(*)
                FROM wishlist
                WHERE user_id = ?
                AND book_id = ?
                """;

        Integer count = jdbcTemplate.queryForObject(
                sql,
                Integer.class,
                userId,
                bookId
        );

        return count != null && count > 0;
    }

    public List<Book> findBooksByUserId(Long userId) {

        String sql = """
                SELECT b.*
                FROM books b
                INNER JOIN wishlist w
                    ON b.id = w.book_id
                WHERE w.user_id = ?
                ORDER BY w.created_at DESC
                """;

        return jdbcTemplate.query(
                sql,
                bookRowMapper,
                userId
        );
    }

    public boolean removeFromWishlist(
            Long userId,
            Long bookId) {

        String sql = """
                DELETE FROM wishlist
                WHERE user_id = ?
                AND book_id = ?
                """;

        int rowsAffected = jdbcTemplate.update(
                sql,
                userId,
                bookId
        );

        return rowsAffected > 0;
    }

    public int countByUserId(Long userId) {

        String sql = """
                SELECT COUNT(*)
                FROM wishlist
                WHERE user_id = ?
                """;

        Integer count = jdbcTemplate.queryForObject(
                sql,
                Integer.class,
                userId
        );

        return count == null ? 0 : count;
    }
}
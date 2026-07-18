package com.bookora.repository;

import com.bookora.model.Book;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class WishlistRepository {

    private final JdbcTemplate jdbcTemplate;

    public WishlistRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public boolean exists(Long userId, Long bookId) {

        Integer count = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM wishlist WHERE user_id=? AND book_id=?",
                Integer.class,
                userId,
                bookId
        );

        return count != null && count > 0;
    }

    public boolean addToWishlist(Long userId, Long bookId) {

        return jdbcTemplate.update(
                "INSERT INTO wishlist(user_id, book_id) VALUES (?, ?)",
                userId,
                bookId
        ) > 0;
    }

    public boolean removeFromWishlist(Long userId, Long bookId) {

        return jdbcTemplate.update(
                "DELETE FROM wishlist WHERE user_id=? AND book_id=?",
                userId,
                bookId
        ) > 0;
    }

    public int countByUserId(Long userId) {

        Integer count = jdbcTemplate.queryForObject(
                "SELECT COUNT(*) FROM wishlist WHERE user_id=?",
                Integer.class,
                userId
        );

        return count == null ? 0 : count;
    }

    public List<Book> findBooksByUserId(Long userId) {

        return jdbcTemplate.query(

                """
                SELECT b.*
                FROM books b
                JOIN wishlist w
                ON b.id = w.book_id
                WHERE w.user_id = ?
                """,

                (rs, rowNum) -> {

                    Book book = new Book();

                    book.setId(rs.getLong("id"));
                    book.setTitle(rs.getString("title"));
                    book.setAuthor(rs.getString("author"));
                    book.setGenre(rs.getString("genre"));
                    book.setDescription(rs.getString("description"));
                    book.setCoverImage(rs.getString("cover_image"));

                    return book;
                },

                userId
        );
    }
}
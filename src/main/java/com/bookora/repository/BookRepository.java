package com.bookora.repository;

import com.bookora.model.Book;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class BookRepository {

    private final JdbcTemplate jdbcTemplate;

    public BookRepository(JdbcTemplate jdbcTemplate) {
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
book.setTextPath(resultSet.getString("text_path"));
book.setGutenbergId(resultSet.getLong("gutenberg_id"));

        return book;
    };

    public List<Book> findAll() {

        String sql = """
                SELECT *
                FROM books
                ORDER BY rating DESC, title ASC
                """;

        return jdbcTemplate.query(sql, bookRowMapper);
    }

    public Optional<Book> findById(Long id) {

        String sql = """
                SELECT *
                FROM books
                WHERE id = ?
                """;

        List<Book> books = jdbcTemplate.query(
                sql,
                bookRowMapper,
                id
        );

        return books.stream().findFirst();
    }

    public List<Book> searchBooks(String keyword) {

        String sql = """
                SELECT *
                FROM books
                WHERE LOWER(title) LIKE LOWER(?)
                   OR LOWER(author) LIKE LOWER(?)
                   OR LOWER(genre) LIKE LOWER(?)
                ORDER BY rating DESC, title ASC
                """;

        String searchKeyword = "%" + keyword.trim() + "%";

        return jdbcTemplate.query(
                sql,
                bookRowMapper,
                searchKeyword,
                searchKeyword,
                searchKeyword
        );
    }

    public List<Book> findByGenre(String genre) {

        String sql = """
                SELECT *
                FROM books
                WHERE LOWER(genre) = LOWER(?)
                ORDER BY rating DESC, title ASC
                """;

        return jdbcTemplate.query(
                sql,
                bookRowMapper,
                genre
        );
    }

    public List<Book> findTopRatedBooks(int limit) {

        String sql = """
                SELECT *
                FROM books
                ORDER BY rating DESC, title ASC
                LIMIT ?
                """;

        return jdbcTemplate.query(
                sql,
                bookRowMapper,
                limit
        );
    }

    public List<Book> findRecommendationsByGenre(
            String genre,
            int limit) {

        String sql = """
                SELECT *
                FROM books
                WHERE LOWER(genre) = LOWER(?)
                ORDER BY rating DESC, title ASC
                LIMIT ?
                """;

        return jdbcTemplate.query(
                sql,
                bookRowMapper,
                genre,
                limit
        );
    }

    public List<Book> searchBooksByKeywordAndGenre(
            String keyword,
            String genre) {

        String sql = """
                SELECT *
                FROM books
                WHERE (
                    LOWER(title) LIKE LOWER(?)
                    OR LOWER(author) LIKE LOWER(?)
                    OR LOWER(genre) LIKE LOWER(?)
                )
                AND LOWER(genre) = LOWER(?)
                ORDER BY rating DESC, title ASC
                """;

        String searchKeyword = "%" + keyword.trim() + "%";

        return jdbcTemplate.query(
                sql,
                bookRowMapper,
                searchKeyword,
                searchKeyword,
                searchKeyword,
                genre
        );
    }
}
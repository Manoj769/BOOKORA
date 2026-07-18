package com.bookora.repository;

import com.bookora.model.Review;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class ReviewRepository {

    private final JdbcTemplate jdbcTemplate;

    public ReviewRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<Review> reviewMapper = (rs, rowNum) -> {

        Review review = new Review();

        review.setId(rs.getLong("id"));
        review.setUserId(rs.getLong("user_id"));
        review.setBookId(rs.getLong("book_id"));
        review.setRating(rs.getInt("rating"));
        review.setReview(rs.getString("review"));
        review.setUserName(rs.getString("user_name"));
        review.setCreatedAt(rs.getTimestamp("created_at"));
        review.setUpdatedAt(rs.getTimestamp("updated_at"));

        return review;
    };

    public void save(Review review) {

        String sql = """
                INSERT INTO reviews
                (
                    user_id,
                    book_id,
                    rating,
                    review,
                    user_name
                )
                VALUES
                (
                    ?,?,?,?,?
                )
                """;

        jdbcTemplate.update(
                sql,
                review.getUserId(),
                review.getBookId(),
                review.getRating(),
                review.getReview(),
                review.getUserName()
        );
    }

    public void update(Review review) {

        String sql = """
                UPDATE reviews
                SET
                    rating=?,
                    review=?,
                    updated_at=CURRENT_TIMESTAMP
                WHERE id=?
                """;

        jdbcTemplate.update(
                sql,
                review.getRating(),
                review.getReview(),
                review.getId()
        );
    }

    public void delete(Long id) {

        jdbcTemplate.update(
                "DELETE FROM reviews WHERE id=?",
                id
        );
    }

    public Optional<Review> findUserReview(
            Long userId,
            Long bookId) {

        String sql = """
                SELECT *
                FROM reviews
                WHERE user_id=?
                AND book_id=?
                """;

        List<Review> list =
                jdbcTemplate.query(
                        sql,
                        reviewMapper,
                        userId,
                        bookId
                );

        return list.stream().findFirst();
    }

    public List<Review> findBookReviews(
            Long bookId) {

        String sql = """
                SELECT *
                FROM reviews
                WHERE book_id=?
                ORDER BY created_at DESC
                """;

        return jdbcTemplate.query(
                sql,
                reviewMapper,
                bookId
        );
    }

    public double getAverageRating(
            Long bookId) {

        String sql = """
                SELECT COALESCE(
                    ROUND(AVG(rating),1),
                    0
                )
                FROM reviews
                WHERE book_id=?
                """;

        Double value =
                jdbcTemplate.queryForObject(
                        sql,
                        Double.class,
                        bookId
                );

        return value == null ? 0 : value;
    }

    public int getTotalReviews(
            Long bookId) {

        String sql = """
                SELECT COUNT(*)
                FROM reviews
                WHERE book_id=?
                """;

        Integer value =
                jdbcTemplate.queryForObject(
                        sql,
                        Integer.class,
                        bookId
                );

        return value == null ? 0 : value;
    }

public boolean hasUserReviewed(Long userId, Long bookId) {

    String sql = """
            SELECT COUNT(*)
            FROM reviews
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

public List<Review> getRecentReviews(int limit) {

    String sql = """
            SELECT *
            FROM reviews
            ORDER BY created_at DESC
            LIMIT ?
            """;

    return jdbcTemplate.query(
            sql,
            reviewMapper,
            limit
    );
}
}
package com.bookora.repository;

import com.bookora.model.Bookmark;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class BookmarkRepository {

    private final JdbcTemplate jdbcTemplate;

    public BookmarkRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<Bookmark> bookmarkMapper = (rs, rowNum) -> {

        Bookmark bookmark = new Bookmark();

        bookmark.setId(rs.getLong("id"));
        bookmark.setUserId(rs.getLong("user_id"));
        bookmark.setBookId(rs.getLong("book_id"));
        bookmark.setBookTitle(rs.getString("book_title"));
        bookmark.setBookCover(rs.getString("book_cover"));
        bookmark.setScrollPosition(rs.getInt("scroll_position"));
       bookmark.setProgress(rs.getInt("progress"));
bookmark.setBookmarkTop(rs.getInt("bookmark_top"));
bookmark.setCreatedAt(rs.getTimestamp("created_at"));
        bookmark.setUpdatedAt(rs.getTimestamp("updated_at"));

        return bookmark;
    };

    public void save(Bookmark bookmark) {

        String sql = """
        INSERT INTO bookmarks
        (
            user_id,
            book_id,
            book_title,
            book_cover,
            scroll_position,
            progress,
            bookmark_top
        )
        VALUES
        (
            ?,?,?,?,?,?,?
        )
        ON DUPLICATE KEY UPDATE
            scroll_position = VALUES(scroll_position),
            progress = VALUES(progress),
            bookmark_top = VALUES(bookmark_top),
            updated_at = CURRENT_TIMESTAMP
        """;

        jdbcTemplate.update(
        sql,
        bookmark.getUserId(),
        bookmark.getBookId(),
        bookmark.getBookTitle(),
        bookmark.getBookCover(),
        bookmark.getScrollPosition(),
        bookmark.getProgress(),
        bookmark.getBookmarkTop()
);
    }

    public List<Bookmark> findByUserId(Long userId) {

        String sql = """
                SELECT *
                FROM bookmarks
                WHERE user_id = ?
                ORDER BY updated_at DESC
                """;

        return jdbcTemplate.query(
                sql,
                bookmarkMapper,
                userId
        );
    }

    public Optional<Bookmark> findByUserAndBook(
            Long userId,
            Long bookId) {

        String sql = """
                SELECT *
                FROM bookmarks
                WHERE user_id = ?
                AND book_id = ?
                """;

        List<Bookmark> list = jdbcTemplate.query(
                sql,
                bookmarkMapper,
                userId,
                bookId
        );

        return list.stream().findFirst();
    }

    public void delete(Long id) {

        jdbcTemplate.update(
                "DELETE FROM bookmarks WHERE id=?",
                id
        );
    }

}
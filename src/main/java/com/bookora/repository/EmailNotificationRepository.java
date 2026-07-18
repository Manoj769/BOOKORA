package com.bookora.repository;

import com.bookora.model.EmailNotification;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class EmailNotificationRepository {

    private final JdbcTemplate jdbcTemplate;

    public EmailNotificationRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<EmailNotification> mapper =
            (rs, rowNum) -> {

                EmailNotification notification =
                        new EmailNotification();

                notification.setId(rs.getLong("id"));
                notification.setUserId(rs.getLong("user_id"));
                notification.setEmail(rs.getString("email"));
                notification.setEnabled(rs.getBoolean("enabled"));
                notification.setCreatedAt(rs.getTimestamp("created_at"));

                return notification;
            };

    public void save(EmailNotification notification) {

        String sql = """
                INSERT INTO email_notifications
                (
                    user_id,
                    email,
                    enabled
                )
                VALUES
                (
                    ?,?,?
                )
                ON DUPLICATE KEY UPDATE
                    email = VALUES(email),
                    enabled = VALUES(enabled)
                """;

        jdbcTemplate.update(
                sql,
                notification.getUserId(),
                notification.getEmail(),
                notification.isEnabled()
        );
    }

    public Optional<EmailNotification> findByUserId(Long userId) {

        String sql = """
                SELECT *
                FROM email_notifications
                WHERE user_id = ?
                """;

        List<EmailNotification> list =
                jdbcTemplate.query(
                        sql,
                        mapper,
                        userId
                );

        return list.stream().findFirst();
    }

    public List<EmailNotification> findEnabledUsers() {

        return jdbcTemplate.query(
                """
                SELECT *
                FROM email_notifications
                WHERE enabled = true
                """,
                mapper
        );
    }

    public void delete(Long userId) {

        jdbcTemplate.update(
                "DELETE FROM email_notifications WHERE user_id=?",
                userId
        );
    }

}
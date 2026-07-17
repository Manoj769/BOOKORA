package com.bookora.repository;

import com.bookora.model.User;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class UserRepository {

    private final JdbcTemplate jdbcTemplate;

    public UserRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<User> userRowMapper = (resultSet, rowNum) -> {

        User user = new User();

        user.setId(resultSet.getLong("id"));
        user.setName(resultSet.getString("name"));
        user.setEmail(resultSet.getString("email"));
        user.setPassword(resultSet.getString("password"));
        user.setCreatedAt(resultSet.getTimestamp("created_at"));

        return user;
    };

    public int save(User user) {

        String sql = """
                INSERT INTO users
                (name, email, password)
                VALUES (?, ?, ?)
                """;

        return jdbcTemplate.update(
                sql,
                user.getName(),
                user.getEmail().toLowerCase().trim(),
                user.getPassword()
        );
    }

    public Optional<User> findByEmail(String email) {

        String sql = """
                SELECT *
                FROM users
                WHERE LOWER(email) = LOWER(?)
                """;

        List<User> users = jdbcTemplate.query(
                sql,
                userRowMapper,
                email.trim()
        );

        return users.stream().findFirst();
    }

    public Optional<User> findById(Long id) {

        String sql = """
                SELECT *
                FROM users
                WHERE id = ?
                """;

        List<User> users = jdbcTemplate.query(
                sql,
                userRowMapper,
                id
        );

        return users.stream().findFirst();
    }

    public boolean existsByEmail(String email) {

        String sql = """
                SELECT COUNT(*)
                FROM users
                WHERE LOWER(email) = LOWER(?)
                """;

        Integer count = jdbcTemplate.queryForObject(
                sql,
                Integer.class,
                email.trim()
        );

        return count != null && count > 0;
    }
}
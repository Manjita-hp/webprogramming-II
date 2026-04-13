package com.example.dao;

import com.example.dto.UserDTO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.List;

@Repository
public class UserDAOImpl implements UserDAO {

    private static final Logger logger = LoggerFactory.getLogger(UserDAOImpl.class);

    private final JdbcTemplate jdbcTemplate;

    private final RowMapper<UserDTO> rowMapper = (rs, rowNum) -> new UserDTO(
            rs.getLong("id"),
            rs.getString("username"),
            rs.getString("password"),
            rs.getString("email"),
            rs.getString("address"),
            rs.getString("contact")
    );

    public UserDAOImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
        initTable();
    }

    private void initTable() {
        try {
            jdbcTemplate.execute(
                    "CREATE TABLE IF NOT EXISTS app_users (" +
                            "id BIGINT AUTO_INCREMENT PRIMARY KEY, " +
                            "username VARCHAR(255) NOT NULL UNIQUE, " +
                            "password VARCHAR(255) NOT NULL, " +
                            "email VARCHAR(255) NOT NULL, " +
                            "address VARCHAR(255), " +
                            "contact VARCHAR(255)" +
                            ")"
            );
            
            try {
                jdbcTemplate.execute("ALTER TABLE app_users ADD COLUMN address VARCHAR(255)");
            } catch (Exception e) {
                logger.warn("Could not add address column: " + e.getMessage());
            }
            
            try {
                jdbcTemplate.execute("ALTER TABLE app_users ADD COLUMN contact VARCHAR(255)");
            } catch (Exception e) {
                logger.warn("Could not add contact column: " + e.getMessage());
            }
            
            logger.info("app_users table initialized successfully");
        } catch (Exception e) {
            logger.error("Failed to initialize app_users table: {}", e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public UserDTO save(UserDTO user) {
        String sql = "INSERT INTO app_users (username, password, email, address, contact) VALUES (?, ?, ?, ?, ?)";
        try {
            KeyHolder keyHolder = new GeneratedKeyHolder();

            jdbcTemplate.update(connection -> {
                PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
                ps.setString(1, user.getUsername());
                ps.setString(2, user.getPassword());
                ps.setString(3, user.getEmail());
                ps.setString(4, user.getAddress());
                ps.setString(5, user.getContact());
                return ps;
            }, keyHolder);

            Long generatedId = keyHolder.getKey().longValue();
            user.setId(generatedId);

            logger.info("User registered successfully with id: {}", generatedId);
            return user;

        } catch (Exception e) {
            logger.error("Database error while saving user: {}", e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public UserDTO findByUsername(String username) {
        try {
            List<UserDTO> results = jdbcTemplate.query(
                    "SELECT * FROM app_users WHERE username = ? OR email = ?", rowMapper, username, username
            );

            return results.isEmpty() ? null : results.get(0);

        } catch (Exception e) {
            logger.error("Database error while finding user '{}': {}", username, e.getMessage(), e);
            throw e;
        }
    }
}
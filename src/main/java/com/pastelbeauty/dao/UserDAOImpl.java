package com.pastelbeauty.dao;

import com.pastelbeauty.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;

@Repository
public class UserDAOImpl implements UserDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Override
    public void saveUser(User user) {
        String sql = "INSERT INTO `users` (username, email, password, address, contact, skin_tone, skin_type) VALUES (?, ?, ?, ?, ?, ?, ?)";
        jdbcTemplate.update(sql, user.getUsername(), user.getEmail(), user.getPassword(), user.getAddress(), user.getContact(), user.getSkinTone(), user.getSkinType());
    }

    @Override
    public User findByEmailAndPassword(String email, String password) {
        String sql = "SELECT * FROM `users` WHERE email = ? AND password = ?";
        System.out.println("DEBUG: Executing query: " + sql + " with email: " + email);
        try {
            return jdbcTemplate.queryForObject(sql, new Object[]{email, password}, new RowMapper<User>() {
                @Override
                public User mapRow(ResultSet rs, int rowNum) throws SQLException {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setUsername(rs.getString("username"));
                    user.setEmail(rs.getString("email"));
                    user.setPassword(rs.getString("password"));
                    user.setAddress(rs.getString("address"));
                    user.setContact(rs.getString("contact"));
                    user.setSkinTone(rs.getString("skin_tone"));
                    user.setSkinType(rs.getString("skin_type"));
                    return user;
                }
            });
        } catch (EmptyResultDataAccessException e) {
            System.out.println("DEBUG: No user found for email: " + email);
            return null;
        } catch (Exception e) {
            System.out.println("DEBUG: Error during login query: " + e.getMessage());
            e.printStackTrace();
            return null;
        }
    }

    @Override
    public User findByEmail(String email) {
        String sql = "SELECT * FROM `users` WHERE email = ?";
        try {
            return jdbcTemplate.queryForObject(sql, new Object[]{email}, new RowMapper<User>() {
                @Override
                public User mapRow(ResultSet rs, int rowNum) throws SQLException {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setUsername(rs.getString("username"));
                    user.setEmail(rs.getString("email"));
                    user.setPassword(rs.getString("password"));
                    user.setAddress(rs.getString("address"));
                    user.setContact(rs.getString("contact"));
                    user.setSkinTone(rs.getString("skin_tone"));
                    user.setSkinType(rs.getString("skin_type"));
                    return user;
                }
            });
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }
}

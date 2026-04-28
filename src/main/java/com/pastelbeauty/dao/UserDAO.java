package com.pastelbeauty.dao;

import com.pastelbeauty.model.User;

public interface UserDAO {
    void saveUser(User user);
    User findByEmailAndPassword(String email, String password);
    User findByEmail(String email);
}

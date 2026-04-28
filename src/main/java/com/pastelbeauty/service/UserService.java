package com.pastelbeauty.service;

import com.pastelbeauty.model.User;

public interface UserService {
    void registerUser(User user);
    User loginUser(String email, String password);
    boolean isEmailTaken(String email);
    User getUserByEmail(String email);
}

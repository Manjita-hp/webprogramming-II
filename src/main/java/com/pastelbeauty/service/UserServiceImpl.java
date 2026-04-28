package com.pastelbeauty.service;

import com.pastelbeauty.dao.UserDAO;
import com.pastelbeauty.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserDAO userDAO;

    @Override
    public void registerUser(User user) {
        userDAO.saveUser(user);
    }

    @Override
    public User loginUser(String email, String password) {
        return userDAO.findByEmailAndPassword(email, password);
    }

    @Override
    public boolean isEmailTaken(String email) {
        return userDAO.findByEmail(email) != null;
    }

    @Override
    public User getUserByEmail(String email) {
        return userDAO.findByEmail(email);
    }
}

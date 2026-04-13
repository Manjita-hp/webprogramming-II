package com.example.controller;

import com.example.security.JwtUtil;
import com.example.service.UserService;
import com.example.dto.UserDTO;
import com.example.model.User;
import jakarta.servlet.http.HttpSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.http.ResponseEntity;
import java.util.Map;
import java.util.HashMap;

/**
 * Handles user registration, login, and logout.
 * Stores the logged-in username and JWT token in the HTTP session.
 * See AUTHENTICATION_DOCUMENTATION.md for full details.
 */
@Controller
public class UserController {

    private static final Logger logger = LoggerFactory.getLogger(UserController.class);

    @Autowired
    private UserService userService;

    @Autowired
    private JwtUtil jwtUtil;

    // ==================== LOGIN ====================

    @GetMapping("/login")
    public String showLoginPage() {
        return "login";
    }

    @PostMapping("/login")
    public String login(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            HttpSession session,
            Model model) {

        if (userService.authenticate(username, password)) {
            session.setAttribute("loggedInUser", username);
            // Generate a JWT token and store it in the session so that the
            // employee form's JavaScript fetch() can send it in the Authorization
            // header when calling JWT-protected API endpoints like /api/register.
            String token = jwtUtil.generateToken(username);
            session.setAttribute("jwtToken", token);
            return "redirect:/register";
        }

        model.addAttribute("error", "Invalid username or password.");
        return "login";
    }

    // ==================== REGISTER (User Account) ====================

    @GetMapping("/signup")
    public String showSignupPage() {
        return "signup";
    }

    @GetMapping("/user/register")
    public String showUserRegisterPage() {
        return "register";
    }

    @PostMapping("/api/users")
    @ResponseBody
    public ResponseEntity<?> registerUserApi(@RequestBody User user, HttpSession session) {
        try {
            String name = user.getName();
            String email = user.getEmail();
            String password = user.getPassword();

            if (name == null || name.isBlank() || password == null || password.isBlank() || email == null || email.isBlank()) {
                Map<String, Object> response = new HashMap<>();
                response.put("status", "error");
                response.put("message", "Name, email, and password are required.");
                return ResponseEntity.badRequest().body(response);
            }

            UserDTO dto = new UserDTO(name, password, email, user.getAddress(), user.getContact());

            // We use 'name' as 'username' to be compatible with the database schema
            if (userService.registerUser(dto)) {
                // Log the user in upon successful registration
                String token = jwtUtil.generateToken(name);
                session.setAttribute("loggedInUser", name);
                session.setAttribute("jwtToken", token);

                Map<String, Object> response = new HashMap<>();
                response.put("status", "success");
                response.put("message", "User registered successfully");
                return ResponseEntity.ok(response);
            }

            Map<String, Object> response = new HashMap<>();
            response.put("status", "error");
            response.put("message", "Username already exists.");
            return ResponseEntity.badRequest().body(response);
            
        } catch (Exception e) {
            logger.error("Error in registerUserApi", e);
            Map<String, Object> response = new HashMap<>();
            response.put("status", "error");
            response.put("message", "Database Error: " + e.getMessage());
            return ResponseEntity.status(500).body(response);
        }
    }

    @PostMapping("/signup")
    public String signup(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            @RequestParam("email") String email,
            Model model) {

        if (username.isBlank() || password.isBlank() || email.isBlank()) {
            model.addAttribute("error", "All fields are required.");
            return "signup";
        }

        if (password.length() < 6) {
            model.addAttribute("error", "Password must be at least 6 characters.");
            return "signup";
        }

        if (userService.registerUser(username, password, email)) {
            return "redirect:/login?registered=true";
        }

        model.addAttribute("error", "Username already exists. Please choose another.");
        return "signup";
    }

    // ==================== LOGOUT ====================

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login?loggedOut=true";
    }
}

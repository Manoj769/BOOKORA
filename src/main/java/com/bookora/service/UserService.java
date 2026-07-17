package com.bookora.service;

import com.bookora.model.User;
import com.bookora.repository.UserRepository;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.Optional;
import java.util.regex.Pattern;

@Service
public class UserService {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    private static final Pattern EMAIL_PATTERN =
            Pattern.compile(
                    "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$"
            );

    public UserService(
            UserRepository userRepository,
            PasswordEncoder passwordEncoder) {

        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
    }

    public String registerUser(
            String name,
            String email,
            String password,
            String confirmPassword) {

        if (name == null
                || email == null
                || password == null
                || confirmPassword == null
                || name.trim().isEmpty()
                || email.trim().isEmpty()
                || password.isEmpty()
                || confirmPassword.isEmpty()) {

            return "All fields are required.";
        }

        if (!EMAIL_PATTERN
                .matcher(email.trim())
                .matches()) {

            return "Please enter a valid email address.";
        }

        if (password.length() < 6) {
            return "Password must contain at least 6 characters.";
        }

        if (!password.equals(confirmPassword)) {
            return "Password and confirm password must match.";
        }

        if (userRepository.existsByEmail(email)) {
            return "An account with this email already exists.";
        }

        User user = new User();

        user.setName(name.trim());
        user.setEmail(email.trim().toLowerCase());

        user.setPassword(
                passwordEncoder.encode(password)
        );

        int saved = userRepository.save(user);

        if (saved > 0) {
            return null;
        }

        return "Unable to create account. Please try again.";
    }

    public Optional<User> authenticateUser(
            String email,
            String password) {

        if (email == null
                || password == null
                || email.trim().isEmpty()
                || password.isEmpty()) {

            return Optional.empty();
        }

        Optional<User> userOptional =
                userRepository.findByEmail(email);

        if (userOptional.isEmpty()) {
            return Optional.empty();
        }

        User user = userOptional.get();

        if (!passwordEncoder.matches(
                password,
                user.getPassword())) {

            return Optional.empty();
        }

        return Optional.of(user);
    }

    public Optional<User> getUserById(Long id) {
        return userRepository.findById(id);
    }
}
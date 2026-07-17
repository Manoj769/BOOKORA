package com.bookora.controller;

import com.bookora.model.User;
import com.bookora.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.Optional;

@Controller
public class AuthController {

    private final UserService userService;

    public AuthController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping("/register")
    public String registerPage(HttpSession session) {

        if (session.getAttribute("loggedInUser") != null) {
            return "redirect:/";
        }

        return "register";
    }

    @PostMapping("/register")
    public String registerUser(
            @RequestParam String name,
            @RequestParam String email,
            @RequestParam String password,
            @RequestParam String confirmPassword,
            Model model,
            RedirectAttributes redirectAttributes) {

        String errorMessage =
                userService.registerUser(
                        name,
                        email,
                        password,
                        confirmPassword
                );

        if (errorMessage != null) {

            model.addAttribute("error", errorMessage);
            model.addAttribute("name", name);
            model.addAttribute("email", email);

            return "register";
        }

        redirectAttributes.addFlashAttribute(
                "success",
                "Account created successfully. Please login."
        );

        return "redirect:/login";
    }

    @GetMapping("/login")
    public String loginPage(HttpSession session) {

        if (session.getAttribute("loggedInUser") != null) {
            return "redirect:/";
        }

        return "login";
    }

    @PostMapping("/login")
    public String loginUser(
            @RequestParam String email,
            @RequestParam String password,
            HttpSession session,
            Model model) {

        Optional<User> userOptional =
                userService.authenticateUser(
                        email,
                        password
                );

        if (userOptional.isEmpty()) {

            model.addAttribute(
                    "error",
                    "Invalid email or password."
            );

            model.addAttribute("email", email);

            return "login";
        }

        session.setAttribute(
                "loggedInUser",
                userOptional.get()
        );

        return "redirect:/";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {

        session.invalidate();

        return "redirect:/";
    }
}
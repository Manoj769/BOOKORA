package com.bookora.controller;

import com.bookora.model.EmailNotification;
import com.bookora.model.User;
import com.bookora.service.EmailNotificationService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/email")
public class EmailNotificationController {

    private final EmailNotificationService emailNotificationService;

    public EmailNotificationController(
            EmailNotificationService emailNotificationService) {

        this.emailNotificationService = emailNotificationService;
    }

    @PostMapping("/save")
    public String saveNotification(
            @RequestParam String email,
            @RequestParam(defaultValue = "true") boolean enabled,
            HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            return "redirect:/login";
        }

        EmailNotification notification = new EmailNotification();

        notification.setUserId(user.getId());
        notification.setEmail(email);
        notification.setEnabled(enabled);

        emailNotificationService.saveNotification(notification);

        return "redirect:/profile";
    }

    @GetMapping("/disable")
    public String disableNotification(HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            return "redirect:/login";
        }

        emailNotificationService.deleteNotification(user.getId());

        return "redirect:/profile";
    }
}
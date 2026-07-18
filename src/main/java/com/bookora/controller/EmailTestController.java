package com.bookora.controller;

import com.bookora.model.User;
import com.bookora.service.EmailNotificationService;
import com.bookora.service.EmailService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class EmailTestController {

    private final EmailService emailService;
    private final EmailNotificationService notificationService;

    public EmailTestController(
            EmailService emailService,
            EmailNotificationService notificationService) {

        this.emailService = emailService;
        this.notificationService = notificationService;
    }

    @GetMapping("/email/test")
    public String sendTestEmail(HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            System.out.println("❌ User not logged in.");
            return "redirect:/login";
        }

        notificationService
                .getNotification(user.getId())
                .ifPresentOrElse(notification -> {

                    if (notification.isEnabled()) {

                        System.out.println("📧 Sending email to: " + notification.getEmail());

                        emailService.sendEmail(
                                notification.getEmail(),
                                "Welcome to BOOKORA",
                                """
                                Hello,

                                This is a test email from BOOKORA.

                                Your email notification system is working successfully.

                                Happy Reading!

                                - BOOKORA Team
                                """
                        );

                        System.out.println("✅ Email sent successfully.");

                    } else {

                        System.out.println("❌ Email notifications are disabled.");

                    }

                }, () -> {

                    System.out.println("❌ No email notification settings found for this user.");

                });

        return "redirect:/profile";
    }
}
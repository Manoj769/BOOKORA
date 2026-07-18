package com.bookora.controller;

import com.bookora.model.User;
import com.bookora.service.BookService;
import com.bookora.service.RecommendationService;
import com.bookora.service.ReviewService;
import com.bookora.service.WishlistService;

import jakarta.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class DashboardController {

    private final BookService bookService;
    private final RecommendationService recommendationService;
    private final WishlistService wishlistService;
    private final ReviewService reviewService;

    public DashboardController(
            BookService bookService,
            RecommendationService recommendationService,
            WishlistService wishlistService,
            ReviewService reviewService) {

        this.bookService = bookService;
        this.recommendationService = recommendationService;
        this.wishlistService = wishlistService;
        this.reviewService = reviewService;
    }

    @GetMapping("/dashboard")
    public String dashboard(
            Model model,
            HttpSession session) {

        User loggedInUser =
                (User) session.getAttribute("loggedInUser");

        if (loggedInUser == null) {
            return "redirect:/login";
        }

        model.addAttribute("user", loggedInUser);

        model.addAttribute(
                "recommendedBooks",
                recommendationService.getTopPicks());

        model.addAttribute(
                "topBooks",
                bookService.getTopRatedBooks(8));

        model.addAttribute(
                "wishlistCount",
                wishlistService.getWishlistCount(
                        loggedInUser.getId()));

        model.addAttribute(
                "recentReviews",
                reviewService.getRecentReviews(5));

        /*
         * Temporary Dashboard Statistics
         * These will be replaced by actual
         * database values in later modules.
         */

        model.addAttribute("booksRead", 12);
        model.addAttribute("currentlyReading", 3);
        model.addAttribute("readingHours", 86);
        model.addAttribute("readingStreak", 18);

        return "dashboard";
    }
}
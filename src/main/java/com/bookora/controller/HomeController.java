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
public class HomeController {

    private final BookService bookService;
    private final RecommendationService recommendationService;
    private final WishlistService wishlistService;
    private final ReviewService reviewService;

    public HomeController(
            BookService bookService,
            RecommendationService recommendationService,
            WishlistService wishlistService,
            ReviewService reviewService) {

        this.bookService = bookService;
        this.recommendationService = recommendationService;
        this.wishlistService = wishlistService;
        this.reviewService = reviewService;
    }

    @GetMapping("/")
    public String home(
            Model model,
            HttpSession session) {

        User loggedInUser =
                (User) session.getAttribute("loggedInUser");

        /*
         * USER MUST LOGIN FIRST
         */
        if (loggedInUser == null) {
            return "redirect:/login";
        }

        model.addAttribute(
                "recommendedBooks",
                recommendationService.getTopPicks()
        );

        model.addAttribute(
                "books",
                bookService.getTopRatedBooks(8)
        );

        model.addAttribute(
                "wishlistCount",
                wishlistService.getWishlistCount(
                        loggedInUser.getId()
                )
        );

        model.addAttribute(
                "recentReviews",
                reviewService.getRecentReviews(5)
        );

        return "index";
    }

    @GetMapping("/about")
    public String about(
            HttpSession session) {

        User loggedInUser =
                (User) session.getAttribute("loggedInUser");

        if (loggedInUser == null) {
            return "redirect:/login";
        }

        return "redirect:/#about";
    }
}
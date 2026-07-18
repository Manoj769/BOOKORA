package com.bookora.controller;

import com.bookora.model.Review;
import com.bookora.model.User;
import com.bookora.service.ReviewService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/reviews")
public class ReviewController {

    private final ReviewService reviewService;

    public ReviewController(ReviewService reviewService) {
        this.reviewService = reviewService;
    }

    @PostMapping("/add")
    public String saveReview(
            @RequestParam Long bookId,
            @RequestParam int rating,
            @RequestParam String review,
            HttpSession session) {

       User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            return "redirect:/";
        }

        Review newReview = new Review();
        newReview.setBookId(bookId);
        newReview.setUserId(user.getId());
        newReview.setUserName(user.getName());
        newReview.setRating(rating);
        newReview.setReview(review);

        reviewService.saveReview(newReview);

        return "redirect:/read/" + bookId;
    }

    @GetMapping("/delete")
    public String deleteReview(
            @RequestParam Long reviewId,
            @RequestParam Long bookId,
            HttpSession session) {

       User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            return "redirect:/";
        }

        reviewService.deleteReview(reviewId);

        return "redirect:/read/" + bookId;
    }
}
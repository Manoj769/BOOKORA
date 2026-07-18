package com.bookora.controller;

import com.bookora.model.Book;
import com.bookora.model.User;
import com.bookora.service.WishlistService;
import jakarta.servlet.http.HttpSession;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
public class WishlistController {

    private final WishlistService wishlistService;

    public WishlistController(WishlistService wishlistService) {
        this.wishlistService = wishlistService;
    }

    // ---------------- WISHLIST PAGE ----------------

    @GetMapping("/wishlist")
    public String wishlistPage(
            HttpSession session,
            Model model) {

        User user =
                (User) session.getAttribute("loggedInUser");

        if (user == null) {
            return "redirect:/login";
        }

        List<Book> wishlistBooks =
                wishlistService.getUserWishlist(user.getId());

        model.addAttribute(
                "wishlistBooks",
                wishlistBooks
        );

        return "wishlist";
    }

    // ---------------- NORMAL ADD ----------------

    @PostMapping("/wishlist/add")
    public String addToWishlist(
            @RequestParam Long bookId,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        User user =
                (User) session.getAttribute("loggedInUser");

        if (user == null) {
            return "redirect:/login";
        }

        String error =
                wishlistService.addBookToWishlist(
                        user.getId(),
                        bookId
                );

        if (error == null) {

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Book added to wishlist."
            );

        } else {

            redirectAttributes.addFlashAttribute(
                    "error",
                    error
            );
        }

        return "redirect:/read/" + bookId;
    }

    // ---------------- NORMAL REMOVE ----------------

    @PostMapping("/wishlist/remove")
    public String removeFromWishlist(
            @RequestParam Long bookId,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        User user =
                (User) session.getAttribute("loggedInUser");

        if (user == null) {
            return "redirect:/login";
        }

        wishlistService.removeBookFromWishlist(
                user.getId(),
                bookId
        );

        redirectAttributes.addFlashAttribute(
                "success",
                "Book removed from wishlist."
        );

        return "redirect:/read/" + bookId;
    }

    // ---------------- AJAX TOGGLE ----------------

    @PostMapping("/wishlist/toggle-ajax")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> toggleWishlistAjax(
            @RequestParam Long bookId,
            HttpSession session) {

        Map<String, Object> response = new HashMap<>();

        User user =
                (User) session.getAttribute("loggedInUser");

        if (user == null) {

            response.put("success", false);
            response.put("message", "Please login.");

            return ResponseEntity.ok(response);
        }

        boolean exists =
                wishlistService.isInWishlist(
                        user.getId(),
                        bookId
                );

        if (exists) {

            wishlistService.removeBookFromWishlist(
                    user.getId(),
                    bookId
            );

            response.put("success", true);
            response.put("added", false);
            response.put("message", "Removed from Wishlist");

        } else {

            wishlistService.addBookToWishlist(
                    user.getId(),
                    bookId
            );

            response.put("success", true);
            response.put("added", true);
            response.put("message", "Added to Wishlist");
        }

        return ResponseEntity.ok(response);
    }
}
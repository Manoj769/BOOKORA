package com.bookora.controller;

import com.bookora.model.Book;
import com.bookora.model.User;
import com.bookora.service.WishlistService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
public class WishlistController {

    private final WishlistService wishlistService;

    public WishlistController(
            WishlistService wishlistService) {

        this.wishlistService = wishlistService;
    }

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
                wishlistService.getUserWishlist(
                        user.getId()
                );

        model.addAttribute(
                "wishlistBooks",
                wishlistBooks
        );

        return "wishlist";
    }

    @PostMapping("/wishlist/add")
    public String addToWishlist(
            @RequestParam Long bookId,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        User user =
                (User) session.getAttribute("loggedInUser");

        if (user == null) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    "Please login to add books to your wishlist."
            );

            return "redirect:/login";
        }

        String error =
                wishlistService.addBookToWishlist(
                        user.getId(),
                        bookId
                );

        if (error != null) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    error
            );

        } else {

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Book added to your wishlist."
            );
        }

        return "redirect:/wishlist";
    }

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

        boolean removed =
                wishlistService.removeBookFromWishlist(
                        user.getId(),
                        bookId
                );

        if (removed) {

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Book removed from your wishlist."
            );

        } else {

            redirectAttributes.addFlashAttribute(
                    "error",
                    "Unable to remove book from wishlist."
            );
        }

        return "redirect:/wishlist";
    }
}
package com.bookora.controller;

import com.bookora.model.Book;
import com.bookora.model.User;
import com.bookora.service.BookService;
import com.bookora.service.BookmarkService;
import com.bookora.service.ReviewService;
import com.bookora.service.WishlistService;
import jakarta.servlet.http.HttpSession;
import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.Optional;

@Controller
public class ReaderController {

    private final BookService bookService;
    private final ReviewService reviewService;
    private final BookmarkService bookmarkService;
    private final WishlistService wishlistService;

    public ReaderController(BookService bookService,
                            ReviewService reviewService,
                            BookmarkService bookmarkService,
                            WishlistService wishlistService) {

        this.bookService = bookService;
        this.reviewService = reviewService;
        this.bookmarkService = bookmarkService;
        this.wishlistService = wishlistService;
    }

    @GetMapping("/read/{id}")
    public String readBook(@PathVariable Long id,
                           Model model,
                           HttpSession session) {

        Optional<Book> optionalBook = bookService.getBookById(id);

        if (optionalBook.isEmpty()) {
            return "redirect:/";
        }

        Book book = optionalBook.get();
        model.addAttribute("book", book);

        try {

            String textPath = book.getTextPath();

            while (textPath.startsWith("/")) {
                textPath = textPath.substring(1);
            }

            ClassPathResource resource =
                    new ClassPathResource("static/" + textPath);

            InputStream inputStream = resource.getInputStream();

            String bookText = new String(
                    inputStream.readAllBytes(),
                    StandardCharsets.UTF_8
            );

            inputStream.close();

            model.addAttribute("bookText", bookText);

            model.addAttribute(
                    "reviews",
                    reviewService.getBookReviews(id)
            );

            model.addAttribute(
                    "averageRating",
                    reviewService.getAverageRating(id)
            );

            model.addAttribute(
                    "totalReviews",
                    reviewService.getTotalReviews(id)
            );

            User user = (User) session.getAttribute("loggedInUser");

            if (user != null) {

                model.addAttribute(
                        "hasReviewed",
                        reviewService.hasUserReviewed(
                                user.getId(),
                                id
                        )
                );

                reviewService.getUserReview(
                        user.getId(),
                        id
                ).ifPresent(review ->
                        model.addAttribute(
                                "myReview",
                                review
                        )
                );

                bookmarkService
                        .getBookmark(user.getId(), id)
                        .ifPresent(bookmark ->
                                model.addAttribute(
                                        "bookmark",
                                        bookmark
                                )
                        );

                model.addAttribute(
                        "wishlistBooks",
                        wishlistService.getUserWishlist(
                                user.getId()
                        )
                );
            }

        } catch (Exception e) {

            model.addAttribute(
                    "readerError",
                    e.getMessage()
            );
        }

        return "reader";
    }
}
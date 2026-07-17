package com.bookora.controller;

import com.bookora.model.Book;
import com.bookora.service.BookService;
import com.bookora.service.RecommendationService;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
public class BookController {

    private final BookService bookService;
    private final RecommendationService recommendationService;

    public BookController(
            BookService bookService,
            RecommendationService recommendationService) {

        this.bookService = bookService;
        this.recommendationService = recommendationService;
    }

    @GetMapping("/books/search")
    public String searchBooks(
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String genre,
            Model model) {

        List<Book> books =
                bookService.searchBooks(
                        keyword,
                        genre
                );

        model.addAttribute(
                "books",
                books
        );

        model.addAttribute(
                "recommendedBooks",
                recommendationService
                        .getRecommendations(genre)
        );

        model.addAttribute(
                "keyword",
                keyword
        );

        model.addAttribute(
                "selectedGenre",
                genre
        );

        /*
         * Tells index.jsp to automatically
         * move to Explore Books.
         */
        model.addAttribute(
                "scrollToDiscover",
                true
        );

        if (books.isEmpty()) {

            model.addAttribute(
                    "message",
                    "No books found for your search."
            );
        }

        return "index";
    }


    @GetMapping("/books/genre")
    public String booksByGenre(
            @RequestParam String genre,
            Model model) {

        List<Book> books =
                bookService.getBooksByGenre(
                        genre
                );

        model.addAttribute(
                "books",
                books
        );

        model.addAttribute(
                "recommendedBooks",
                recommendationService
                        .getRecommendations(genre)
        );

        model.addAttribute(
                "selectedGenre",
                genre
        );

        /*
         * Genre cards also automatically
         * move to Explore Books.
         */
        model.addAttribute(
                "scrollToDiscover",
                true
        );

        if (books.isEmpty()) {

            model.addAttribute(
                    "message",
                    "No books found for the selected genre."
            );
        }

        return "index";
    }
}
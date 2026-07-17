package com.bookora.controller;

import com.bookora.model.Book;
import com.bookora.service.BookService;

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

    public ReaderController(BookService bookService) {
        this.bookService = bookService;
    }

    @GetMapping("/read/{id}")
    public String readBook(
            @PathVariable Long id,
            Model model) {

        System.out.println();
        System.out.println("======================================");
        System.out.println("BOOKORA READER");
        System.out.println("BOOK ID: " + id);
        System.out.println("======================================");

        Optional<Book> optionalBook =
                bookService.getBookById(id);

        if (optionalBook.isEmpty()) {

            System.out.println("ERROR: BOOK NOT FOUND");

            return "redirect:/";
        }

        Book book = optionalBook.get();

        model.addAttribute("book", book);

        try {

            String textPath = book.getTextPath();

            System.out.println(
                    "TITLE: " + book.getTitle()
            );

            System.out.println(
                    "DATABASE TEXT PATH: " + textPath
            );

            if (textPath == null
                    || textPath.isBlank()) {

                throw new IllegalStateException(
                        "text_path is empty"
                );
            }

            String cleanPath = textPath.trim();

            while (cleanPath.startsWith("/")) {

                cleanPath =
                        cleanPath.substring(1);
            }

            String resourcePath =
                    "static/" + cleanPath;

            System.out.println(
                    "CLASSPATH RESOURCE: "
                    + resourcePath
            );

            ClassPathResource resource =
                    new ClassPathResource(
                            resourcePath
                    );

            System.out.println(
                    "RESOURCE EXISTS: "
                    + resource.exists()
            );

            if (!resource.exists()) {

                throw new IllegalStateException(
                        "Book resource does not exist: "
                        + resourcePath
                );
            }

            String bookText;

            try (InputStream inputStream =
                         resource.getInputStream()) {

                bookText =
                        new String(
                                inputStream.readAllBytes(),
                                StandardCharsets.UTF_8
                        );
            }

            System.out.println(
                    "TEXT LENGTH: "
                    + bookText.length()
            );

            if (bookText.isBlank()) {

                throw new IllegalStateException(
                        "Book text file is empty"
                );
            }

            model.addAttribute(
                    "bookText",
                    bookText
            );

            System.out.println(
                    "BOOK OPENED SUCCESSFULLY"
            );

            System.out.println(
                    "======================================"
            );

            return "reader";

        } catch (Exception exception) {

            System.err.println();
            System.err.println(
                    "BOOKORA READER ERROR"
            );

            System.err.println(
                    "BOOK ID: " + id
            );

            System.err.println(
                    "BOOK TITLE: "
                    + book.getTitle()
            );

            System.err.println(
                    "ERROR TYPE: "
                    + exception
                            .getClass()
                            .getName()
            );

            System.err.println(
                    "ERROR MESSAGE: "
                    + exception.getMessage()
            );

            exception.printStackTrace();

            model.addAttribute(
                    "readerError",
                    "Unable to open this book: "
                    + exception.getMessage()
            );

            return "reader";
        }
    }
}
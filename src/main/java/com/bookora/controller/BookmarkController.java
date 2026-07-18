package com.bookora.controller;

import com.bookora.model.Book;
import com.bookora.model.Bookmark;
import com.bookora.model.User;
import com.bookora.service.BookService;
import com.bookora.service.BookmarkService;
import jakarta.servlet.http.HttpSession;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

@Controller
@RequestMapping("/bookmarks")
public class BookmarkController {

    private final BookmarkService bookmarkService;
    private final BookService bookService;

    public BookmarkController(
            BookmarkService bookmarkService,
            BookService bookService) {

        this.bookmarkService = bookmarkService;
        this.bookService = bookService;
    }

    // ---------------- NORMAL SAVE ----------------

    @PostMapping("/save")
public String saveBookmark(

        @RequestParam Long bookId,

        @RequestParam Integer scrollPosition,

        @RequestParam Integer progress,

        @RequestParam Integer bookmarkTop,

        HttpSession session) {

    User user =
            (User) session.getAttribute("loggedInUser");

    if (user == null) {

        return "redirect:/login";
    }

    Optional<Book> optionalBook =
            bookService.getBookById(bookId);

    if (optionalBook.isEmpty()) {

        return "redirect:/";
    }

    Book book = optionalBook.get();

    Bookmark bookmark = new Bookmark();

    bookmark.setUserId(user.getId());
    bookmark.setBookId(book.getId());
    bookmark.setBookTitle(book.getTitle());
    bookmark.setBookCover(book.getCoverImage());
    bookmark.setScrollPosition(scrollPosition);
    bookmark.setProgress(progress);
    bookmark.setBookmarkTop(bookmarkTop);

    bookmarkService.saveBookmark(bookmark);

    return "redirect:/read/" + bookId;
}

    // ---------------- AJAX SAVE ----------------

  @PostMapping("/save-ajax")
@ResponseBody
public ResponseEntity<Map<String, Object>> saveBookmarkAjax(

        @RequestParam Long bookId,

        @RequestParam Integer scrollPosition,

        @RequestParam Integer progress,

        @RequestParam Integer bookmarkTop,

        HttpSession session) {

    Map<String, Object> response = new HashMap<>();

    User user =
            (User) session.getAttribute("loggedInUser");

    if (user == null) {

        response.put("success", false);
        response.put("message", "Please login.");

        return ResponseEntity.ok(response);
    }

    Optional<Book> optionalBook =
            bookService.getBookById(bookId);

    if (optionalBook.isEmpty()) {

        response.put("success", false);
        response.put("message", "Book not found.");

        return ResponseEntity.ok(response);
    }

    Book book = optionalBook.get();

    Bookmark bookmark = new Bookmark();

    bookmark.setUserId(user.getId());
    bookmark.setBookId(book.getId());
    bookmark.setBookTitle(book.getTitle());
    bookmark.setBookCover(book.getCoverImage());
    bookmark.setScrollPosition(scrollPosition);
    bookmark.setProgress(progress);
    bookmark.setBookmarkTop(bookmarkTop);

    bookmarkService.saveBookmark(bookmark);

    response.put("success", true);
    response.put("message", "Bookmark Saved");
    response.put("progress", progress);

    return ResponseEntity.ok(response);
}

    // ---------------- BOOKMARK PAGE ----------------

    @GetMapping
    public String bookmarks(
            HttpSession session,
            Model model) {

        User user =
                (User) session.getAttribute("loggedInUser");

        if (user == null) {

            return "redirect:/login";
        }

        model.addAttribute(
                "bookmarks",
                bookmarkService.getBookmarks(
                        user.getId()
                )
        );

        return "bookmarks";
    }

    // ---------------- DELETE ----------------

    @GetMapping("/delete")
    public String deleteBookmark(

            @RequestParam Long id,

            HttpSession session) {

        User user =
                (User) session.getAttribute("loggedInUser");

        if (user == null) {

            return "redirect:/login";
        }

        bookmarkService.deleteBookmark(id);

        return "redirect:/bookmarks";
    }
}
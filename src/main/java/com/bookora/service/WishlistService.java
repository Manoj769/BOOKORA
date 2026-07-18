package com.bookora.service;

import com.bookora.model.Book;
import com.bookora.repository.BookRepository;
import com.bookora.repository.WishlistRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class WishlistService {

    private final WishlistRepository wishlistRepository;
    private final BookRepository bookRepository;

    public WishlistService(
            WishlistRepository wishlistRepository,
            BookRepository bookRepository) {

        this.wishlistRepository = wishlistRepository;
        this.bookRepository = bookRepository;
    }

    public String addBookToWishlist(
            Long userId,
            Long bookId) {

        if (userId == null) {
            return "Please login to add books to your wishlist.";
        }

        if (bookId == null
                || bookRepository.findById(bookId).isEmpty()) {

            return "Book not found.";
        }

        if (wishlistRepository.exists(userId, bookId)) {
            return "This book is already in your wishlist.";
        }

        boolean added =
                wishlistRepository.addToWishlist(
                        userId,
                        bookId
                );

        if (added) {
            return null;
        }

        return "Unable to add book to wishlist.";
    }

    public List<Book> getUserWishlist(Long userId) {

        return wishlistRepository.findBooksByUserId(userId);
    }

    public boolean removeBookFromWishlist(
            Long userId,
            Long bookId) {

        if (userId == null || bookId == null) {
            return false;
        }

        return wishlistRepository.removeFromWishlist(
                userId,
                bookId
        );
    }

    public int getWishlistCount(Long userId) {

        if (userId == null) {
            return 0;
        }

        return wishlistRepository.countByUserId(userId);
    }

    // -------- NEW METHOD --------

    public boolean isInWishlist(
            Long userId,
            Long bookId) {

        if (userId == null || bookId == null) {
            return false;
        }

        return wishlistRepository.exists(
                userId,
                bookId
        );
    }

    public boolean toggleWishlist(
            Long userId,
            Long bookId) {

        if (isInWishlist(userId, bookId)) {

            return wishlistRepository.removeFromWishlist(
                    userId,
                    bookId
            );

        }

        return wishlistRepository.addToWishlist(
                userId,
                bookId
        );
    }
}
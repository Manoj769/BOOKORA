package com.bookora.service;

import com.bookora.model.Bookmark;
import com.bookora.repository.BookmarkRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class BookmarkService {

    private final BookmarkRepository bookmarkRepository;

    public BookmarkService(BookmarkRepository bookmarkRepository) {
        this.bookmarkRepository = bookmarkRepository;
    }

    public void saveBookmark(Bookmark bookmark) {

        bookmarkRepository.save(bookmark);

    }

    public List<Bookmark> getBookmarks(Long userId) {

        return bookmarkRepository.findByUserId(userId);

    }

    public Optional<Bookmark> getBookmark(
            Long userId,
            Long bookId) {

        return bookmarkRepository.findByUserAndBook(
                userId,
                bookId
        );

    }

    public void deleteBookmark(Long id) {

        bookmarkRepository.delete(id);

    }

}
package com.bookora.service;

import com.bookora.model.Book;
import com.bookora.repository.BookRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class BookService {

    private final BookRepository bookRepository;

    public BookService(BookRepository bookRepository) {
        this.bookRepository = bookRepository;
    }

    public List<Book> getAllBooks() {
        return bookRepository.findAll();
    }

    public Optional<Book> getBookById(Long id) {
        return bookRepository.findById(id);
    }

    public List<Book> searchBooks(String keyword, String genre) {

        boolean keywordEmpty =
                keyword == null || keyword.trim().isEmpty();

        boolean genreEmpty =
                genre == null
                || genre.trim().isEmpty()
                || genre.equalsIgnoreCase("All Genres");

        if (keywordEmpty && genreEmpty) {
            return bookRepository.findAll();
        }

        if (!keywordEmpty && !genreEmpty) {
            return bookRepository
                    .searchBooksByKeywordAndGenre(
                            keyword,
                            genre
                    );
        }

        if (!keywordEmpty) {
            return bookRepository.searchBooks(keyword);
        }

        return bookRepository.findByGenre(genre);
    }

    public List<Book> getBooksByGenre(String genre) {

        if (genre == null || genre.trim().isEmpty()) {
            return bookRepository.findAll();
        }

        return bookRepository.findByGenre(genre);
    }

    public List<Book> getTopRatedBooks(int limit) {

        int safeLimit = Math.max(1, Math.min(limit, 20));

        return bookRepository.findTopRatedBooks(safeLimit);
    }
}
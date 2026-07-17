package com.bookora.service;

import com.bookora.model.Book;
import com.bookora.repository.BookRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class RecommendationService {

    private final BookRepository bookRepository;

    public RecommendationService(
            BookRepository bookRepository) {

        this.bookRepository = bookRepository;
    }

    public List<Book> getRecommendations(
            String preferredGenre) {

        if (preferredGenre == null
                || preferredGenre.trim().isEmpty()
                || preferredGenre.equalsIgnoreCase(
                        "All Genres")) {

            return bookRepository.findTopRatedBooks(8);
        }

        List<Book> genreRecommendations =
                bookRepository
                        .findRecommendationsByGenre(
                                preferredGenre,
                                8
                        );

        if (genreRecommendations.isEmpty()) {
            return bookRepository.findTopRatedBooks(8);
        }

        return genreRecommendations;
    }

    public List<Book> getTopPicks() {
        return bookRepository.findTopRatedBooks(8);
    }

    public List<Book> getTrendingBooks() {
        return bookRepository.findTopRatedBooks(12);
    }

    public List<Book> getGenreBooks(String genre) {
        return bookRepository.findByGenre(genre);
    }
}
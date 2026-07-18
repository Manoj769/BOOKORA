package com.bookora.service;

import com.bookora.model.Review;
import com.bookora.repository.ReviewRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class ReviewService {

    private final ReviewRepository reviewRepository;

    public ReviewService(ReviewRepository reviewRepository) {
        this.reviewRepository = reviewRepository;
    }

    public void saveReview(Review review) {

        Optional<Review> existing =
                reviewRepository.findUserReview(
                        review.getUserId(),
                        review.getBookId()
                );

        if (existing.isPresent()) {

            review.setId(existing.get().getId());

            reviewRepository.update(review);

        } else {

            reviewRepository.save(review);

        }
    }

    public void deleteReview(Long reviewId) {

        reviewRepository.delete(reviewId);

    }

    public Optional<Review> getUserReview(
            Long userId,
            Long bookId) {

        return reviewRepository.findUserReview(
                userId,
                bookId
        );
    }

    public List<Review> getBookReviews(
            Long bookId) {

        return reviewRepository.findBookReviews(
                bookId
        );
    }

    public double getAverageRating(
            Long bookId) {

        return reviewRepository.getAverageRating(
                bookId
        );
    }

    public int getTotalReviews(
            Long bookId) {

        return reviewRepository.getTotalReviews(
                bookId
        );
    }

public boolean hasUserReviewed(Long userId, Long bookId) {

    return reviewRepository.hasUserReviewed(userId, bookId);

}


public List<Review> getRecentReviews(int limit) {

    return reviewRepository.getRecentReviews(limit);

}

}
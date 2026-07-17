package com.bookora.controller;

import com.bookora.service.RecommendationService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class RecommendationController {

    private final RecommendationService recommendationService;

    public RecommendationController(
            RecommendationService recommendationService) {

        this.recommendationService = recommendationService;
    }

    @GetMapping("/recommendations")
    public String recommendations(
            @RequestParam(required = false) String genre,
            Model model) {

        model.addAttribute(
                "recommendedBooks",
                recommendationService
                        .getRecommendations(genre)
        );

        model.addAttribute(
                "topPicks",
                recommendationService.getTopPicks()
        );

        model.addAttribute(
                "trendingBooks",
                recommendationService.getTrendingBooks()
        );

        model.addAttribute("selectedGenre", genre);

        return "recommendations";
    }
}
package com.bookora.controller;

import com.bookora.model.User;
import com.bookora.service.CartService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/cart")
public class CartController {

    private final CartService cartService;

    public CartController(CartService cartService) {
        this.cartService = cartService;
    }

    @PostMapping("/add/{bookId}")
    public String addToCart(
            @PathVariable Long bookId,
            HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            return "redirect:/login";
        }

        cartService.addToCart(user.getId(), bookId);

        return "redirect:/cart";
    }

    @GetMapping
    public String viewCart(
            HttpSession session,
            Model model) {

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            return "redirect:/login";
        }

        model.addAttribute(
                "cartItems",
                cartService.getCartItems(user.getId())
        );

        model.addAttribute(
                "cartTotal",
                cartService.getCartTotal(user.getId())
        );

        model.addAttribute(
                "cartCount",
                cartService.getCartCount(user.getId())
        );

        return "cart";
    }

    @PostMapping("/increase/{cartId}")
    public String increaseQuantity(
            @PathVariable Long cartId,
            HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            return "redirect:/login";
        }

        cartService.getCartItems(user.getId())
                .stream()
                .filter(item -> item.getId().equals(cartId))
                .findFirst()
                .ifPresent(item ->
                        cartService.updateQuantity(
                                cartId,
                                item.getQuantity() + 1
                        )
                );

        return "redirect:/cart";
    }

    @PostMapping("/decrease/{cartId}")
    public String decreaseQuantity(
            @PathVariable Long cartId,
            HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            return "redirect:/login";
        }

        cartService.getCartItems(user.getId())
                .stream()
                .filter(item -> item.getId().equals(cartId))
                .findFirst()
                .ifPresent(item ->
                        cartService.updateQuantity(
                                cartId,
                                item.getQuantity() - 1
                        )
                );

        return "redirect:/cart";
    }

    @PostMapping("/remove/{cartId}")
    public String removeItem(
            @PathVariable Long cartId,
            HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            return "redirect:/login";
        }

        cartService.removeItem(cartId);

        return "redirect:/cart";
    }

    @PostMapping("/clear")
    public String clearCart(HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            return "redirect:/login";
        }

        cartService.clearCart(user.getId());

        return "redirect:/cart";
    }
}
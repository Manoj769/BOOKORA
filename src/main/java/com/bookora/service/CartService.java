package com.bookora.service;

import com.bookora.model.CartItem;
import com.bookora.repository.CartRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class CartService {

    private final CartRepository cartRepository;

    public CartService(CartRepository cartRepository) {
        this.cartRepository = cartRepository;
    }

    public void addToCart(Long userId, Long bookId) {
        cartRepository.addToCart(userId, bookId);
    }

    public List<CartItem> getCartItems(Long userId) {
        return cartRepository.getCartItems(userId);
    }

    public Optional<CartItem> findByUserAndBook(Long userId, Long bookId) {
        return cartRepository.findByUserAndBook(userId, bookId);
    }

    public void updateQuantity(Long cartId, int quantity) {

        if (quantity <= 0) {
            cartRepository.removeItem(cartId);
        } else {
            cartRepository.updateQuantity(cartId, quantity);
        }
    }

    public void removeItem(Long cartId) {
        cartRepository.removeItem(cartId);
    }

    public int getCartCount(Long userId) {
        return cartRepository.getCartCount(userId);
    }

    public void clearCart(Long userId) {
        cartRepository.clearCart(userId);
    }

    public double getCartTotal(Long userId) {

        List<CartItem> items = cartRepository.getCartItems(userId);

        return items.stream()
                .mapToDouble(CartItem::getTotalPrice)
                .sum();
    }
}
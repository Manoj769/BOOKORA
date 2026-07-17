package com.bookora.model;

import java.sql.Timestamp;

public class Wishlist {

    private Long id;
    private Long userId;
    private Long bookId;
    private Timestamp createdAt;

    public Wishlist() {
    }

    public Wishlist(Long id, Long userId,
                    Long bookId, Timestamp createdAt) {
        this.id = id;
        this.userId = userId;
        this.bookId = bookId;
        this.createdAt = createdAt;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getUserId() {
        return userId;
    }

    public void setUserId(Long userId) {
        this.userId = userId;
    }

    public Long getBookId() {
        return bookId;
    }

    public void setBookId(Long bookId) {
        this.bookId = bookId;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
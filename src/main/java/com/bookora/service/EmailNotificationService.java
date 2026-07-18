package com.bookora.service;

import com.bookora.model.EmailNotification;
import com.bookora.repository.EmailNotificationRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class EmailNotificationService {

    private final EmailNotificationRepository repository;

    public EmailNotificationService(
            EmailNotificationRepository repository) {

        this.repository = repository;
    }

    public void saveNotification(
            EmailNotification notification) {

        repository.save(notification);

    }

    public Optional<EmailNotification> getNotification(
            Long userId) {

        return repository.findByUserId(userId);

    }

    public List<EmailNotification> getEnabledUsers() {

        return repository.findEnabledUsers();

    }

    public void deleteNotification(
            Long userId) {

        repository.delete(userId);

    }

}
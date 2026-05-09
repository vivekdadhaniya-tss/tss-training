package com.tss.dynamicDI.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.Map;

@Service
@RequiredArgsConstructor
public class NotificationProcessor {

    private final Map<String, NotificationService> notificationServices;
    private final NotificationService defaultNotificationService;

    public void send(String type, String message, String recipient) {
        NotificationService notificationService = notificationServices.get(type);
        if (notificationService == null) {
            defaultNotificationService.sendNotification(message, recipient);
            return;
        }
        notificationService.sendNotification(message, recipient);
    }
}

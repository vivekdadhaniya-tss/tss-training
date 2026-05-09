package com.tss.dynamicDI.service;

import org.springframework.context.annotation.Primary;
import org.springframework.stereotype.Service;

@Service("whatsapp")
@Primary
public class WhatsAppNotificationService implements NotificationService {
    @Override
    public void sendNotification(String message, String recipient) {
        System.out.println("Sending WhatsApp to " + recipient + ": " + message);
    }
}

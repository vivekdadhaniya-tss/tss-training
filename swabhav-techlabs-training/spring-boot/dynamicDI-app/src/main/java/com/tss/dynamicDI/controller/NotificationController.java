package com.tss.dynamicDI.controller;

import com.tss.dynamicDI.service.NotificationProcessor;
import com.tss.dynamicDI.service.NotificationService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequiredArgsConstructor
@RequestMapping("app")
public class NotificationController {

    private final NotificationProcessor notificationProcessor;

    @PostMapping("/notify")
    public void sendNotification(@RequestParam String message, @RequestParam String recipient, @RequestParam(required = false) String type) {
        notificationProcessor.send(type, message, recipient);
    }


}

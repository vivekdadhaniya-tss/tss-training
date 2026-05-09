package com.tss.ordermanagementsystem.exception;

import org.springframework.http.HttpStatus;

public class BusinessException extends ApplicationException {
    public BusinessException(String message) {
        super("BUSINESS_ERROR", message, HttpStatus.UNPROCESSABLE_CONTENT);
    }
}

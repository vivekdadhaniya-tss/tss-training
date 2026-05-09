package com.tss.ordermanagementsystem.exception;

import org.springframework.http.HttpStatus;

public class DuplicateResourceException extends ApplicationException {
    public DuplicateResourceException(String message) {
        super("DUPLICATE_RESOURCE", message, HttpStatus.CONFLICT);
    }
}

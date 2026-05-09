package com.tss.ordermanagementsystem.exception;

import jakarta.servlet.http.HttpServletRequest;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

import java.time.Instant;
import java.util.stream.Collectors;

@ControllerAdvice
public class GlobalExceptionHandler {

    // 1.) Handle custom ApplicationExceptions
    @ExceptionHandler(ApplicationException.class)
    public ResponseEntity<ErrorResponse> handleException(ApplicationException e,
                                                         HttpServletRequest request) {
        ErrorResponse errorResponse = ErrorResponse.builder()
                .status(e.getStatus().value())
                .message(e.getMessage())
                .path(request.getRequestURI())
                .timestamp(Instant.now())
                .errorCode(e.getErrorCode())
                .build();

        return ResponseEntity
                .status(e.getStatus())
                .body(errorResponse);
    }

    // 2.) Handle validation exceptions
    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<ErrorResponse> handleValidationException(
            MethodArgumentNotValidException e,
            HttpServletRequest request) {

        String message = e.getBindingResult()
                .getFieldErrors()
                .stream()
                .map(error -> error.getField() + ": " + error.getDefaultMessage())
                .collect(Collectors.joining(", "));

        ErrorResponse errorResponse = ErrorResponse.builder()
                .status(e.getStatusCode().value())
                .message(message)
                .path(request.getRequestURI())
                .timestamp(Instant.now())
                .errorCode("VALIDATION_ERROR")
                .build();

        return ResponseEntity
                .status(HttpStatus.BAD_REQUEST)
                .body(errorResponse);
    }

    // 3.) Handle all other unexpected exceptions
    public ResponseEntity<ErrorResponse> handleGlobalException(Exception e,
                                                               HttpServletRequest request) {

        ErrorResponse errorResponse = ErrorResponse.builder()
                .status(HttpStatus.INTERNAL_SERVER_ERROR.value())
                .message(e.getMessage())
                .path(request.getRequestURI())
                .timestamp(Instant.now())
                .errorCode("SERVER_ERROR")
                .build();

        return ResponseEntity
                .status(HttpStatus.INTERNAL_SERVER_ERROR)
                .body(errorResponse);
    }


}

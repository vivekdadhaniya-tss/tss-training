package com.tss.ordermanagementsystem.exception;

import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.Instant;

@Data
@Builder
public class ErrorResponse {
    private int status;
    private String message;
    private String path;
    private Instant timestamp;
    private String errorCode;
}

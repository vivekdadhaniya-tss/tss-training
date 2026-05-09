package com.tss.ordermanagementsystem.dto.response;

import com.tss.ordermanagementsystem.dto.CustomerSummaryDto;
import lombok.Data;

import java.time.LocalDateTime;
import java.util.List;

@Data
public class OrderResponseDto {

    private Long id;
    private LocalDateTime orderDate;
    private Double totalAmount;

    private CustomerSummaryDto customer;
    private List<ProductResponseDto> products;
}
package com.tss.ordermanagementsystem.dto.response;

import lombok.Data;

@Data
public class CustomerResponseDto {

    private Long id;
    private String name;
    private String email;

    // Optional: summary only (not full orders)
    private int totalOrders;
}

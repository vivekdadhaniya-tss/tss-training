package com.tss.ordermanagementsystem.service;


import com.tss.ordermanagementsystem.dto.request.CustomerRequestDto;
import com.tss.ordermanagementsystem.dto.response.CustomerResponseDto;
import com.tss.ordermanagementsystem.dto.response.OrderResponseDto;

import java.util.List;

public interface CustomerService {

    // Create a new customer
    CustomerResponseDto create(CustomerRequestDto dto);

    // Get all customers
    List<CustomerResponseDto> getAll();

    // Get a single customer by ID
    CustomerResponseDto getById(Long id);

    // Update a customer
    CustomerResponseDto update(Long id, CustomerRequestDto dto);

    // Delete a customer
    void delete(Long id);

    // Get all orders of a customer
    List<OrderResponseDto> getOrdersByCustomerId(Long customerId);
}

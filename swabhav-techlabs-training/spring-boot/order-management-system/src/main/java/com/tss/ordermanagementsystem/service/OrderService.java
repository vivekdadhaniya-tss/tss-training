package com.tss.ordermanagementsystem.service;

import com.tss.ordermanagementsystem.dto.request.OrderRequestDto;
import com.tss.ordermanagementsystem.dto.response.OrderResponseDto;

import java.util.List;

public interface OrderService {

    // Place a new order
    OrderResponseDto createOrder(OrderRequestDto dto);

    // Get all orders
    List<OrderResponseDto> getAllOrders();

    // Get an order by ID
    OrderResponseDto getById(Long id);

    // Get all orders by customer ID
    List<OrderResponseDto> getOrdersByCustomerId(Long customerId);

    // Add product(s) to an existing order
    OrderResponseDto addProductsToOrder(Long orderId, List<Long> productIds);

    // Remove product(s) from an existing order
    OrderResponseDto removeProductsFromOrder(Long orderId, List<Long> productIds);

    // Cancel/Delete an order
    void deleteOrder(Long id);
}
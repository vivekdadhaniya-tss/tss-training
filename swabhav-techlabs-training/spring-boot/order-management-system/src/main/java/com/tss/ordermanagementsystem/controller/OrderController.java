package com.tss.ordermanagementsystem.controller;

import com.tss.ordermanagementsystem.dto.request.OrderRequestDto;
import com.tss.ordermanagementsystem.dto.response.OrderResponseDto;
import com.tss.ordermanagementsystem.service.OrderService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/orders")
public class OrderController {
    
    private final OrderService orderService;
    
    public OrderController(OrderService orderService) {
        this.orderService = orderService;
    }
    
    @PostMapping
    public ResponseEntity<OrderResponseDto> createOrder(@Valid @RequestBody OrderRequestDto dto) {
        OrderResponseDto response = orderService.createOrder(dto);
        return ResponseEntity.status(HttpStatus.CREATED).body(response);
    }
    
    @GetMapping
    public ResponseEntity<List<OrderResponseDto>> getAllOrders() {
        List<OrderResponseDto> orders = orderService.getAllOrders();
        return ResponseEntity.ok(orders);
    }
    
    @GetMapping("/{id}")
    public ResponseEntity<OrderResponseDto> getOrderById(@PathVariable Long id) {
        OrderResponseDto order = orderService.getById(id);
        return ResponseEntity.ok(order);
    }
    
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteOrder(@PathVariable Long id) {
        orderService.deleteOrder(id);
        return ResponseEntity.noContent().build();
    }
    
    @GetMapping("/customer/{customerId}")
    public ResponseEntity<List<OrderResponseDto>> getOrdersByCustomer(@PathVariable Long customerId) {
        List<OrderResponseDto> orders = orderService.getOrdersByCustomerId(customerId);
        return ResponseEntity.ok(orders);
    }
    
    @PostMapping("/{orderId}/products")
    public ResponseEntity<OrderResponseDto> addProductsToOrder(
            @PathVariable Long orderId,
            @RequestBody List<Long> productIds) {
        OrderResponseDto response = orderService.addProductsToOrder(orderId, productIds);
        return ResponseEntity.ok(response);
    }
    
    @DeleteMapping("/{orderId}/products")
    public ResponseEntity<OrderResponseDto> removeProductsFromOrder(
            @PathVariable Long orderId,
            @RequestBody List<Long> productIds) {
        OrderResponseDto response = orderService.removeProductsFromOrder(orderId, productIds);
        return ResponseEntity.ok(response);
    }
}


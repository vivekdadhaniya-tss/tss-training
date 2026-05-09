package com.tss.ordermanagementsystem.service;

import com.tss.ordermanagementsystem.dto.request.ProductRequestDto;
import com.tss.ordermanagementsystem.dto.response.ProductResponseDto;

import java.util.List;

public interface ProductService {

    // Create a new product
    ProductResponseDto create(ProductRequestDto dto);

    // Get all products
    List<ProductResponseDto> getAll();

    // Get a product by ID
    ProductResponseDto getById(Long id);

    // Update a product
    ProductResponseDto update(Long id, ProductRequestDto dto);

    // Delete a product
    void delete(Long id);
}

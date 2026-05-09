package com.tss.ordermanagementsystem.service.impl;

import com.tss.ordermanagementsystem.dto.request.ProductRequestDto;
import com.tss.ordermanagementsystem.dto.response.ProductResponseDto;
import com.tss.ordermanagementsystem.entity.Product;
import com.tss.ordermanagementsystem.exception.DuplicateResourceException;
import com.tss.ordermanagementsystem.exception.ResourceNotFoundException;
import com.tss.ordermanagementsystem.mapper.ProductMapper;
import com.tss.ordermanagementsystem.repository.ProductRepository;
import com.tss.ordermanagementsystem.service.ProductService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional
public class ProductServiceImpl implements ProductService {
    
    private final ProductRepository productRepository;
    private final ProductMapper productMapper;
    
    public ProductServiceImpl(ProductRepository productRepository,
                            ProductMapper productMapper) {
        this.productRepository = productRepository;
        this.productMapper = productMapper;
    }
    
    @Override
    public ProductResponseDto create(ProductRequestDto dto) {
        productRepository.findByName(dto.getName())
            .ifPresent(p -> {
                throw new DuplicateResourceException("Product already exists: " + dto.getName());
            });
        
        Product product = productMapper.requestDtoToEntity(dto);
        Product savedProduct = productRepository.save(product);
        
        return productMapper.entityToResponseDto(savedProduct);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<ProductResponseDto> getAll() {
        return productRepository.findAll()
            .stream()
            .map(productMapper::entityToResponseDto)
            .collect(Collectors.toList());
    }
    
    @Override
    @Transactional(readOnly = true)
    public ProductResponseDto getById(Long id) {
        Product product = productRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Product not found with ID: " + id));
        
        return productMapper.entityToResponseDto(product);
    }
    
    @Override
    public ProductResponseDto update(Long id, ProductRequestDto dto) {
        Product product = productRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Product not found with ID: " + id));
        
        if (!product.getName().equals(dto.getName())) {
            productRepository.findByName(dto.getName())
                .ifPresent(p -> {
                    throw new DuplicateResourceException("Product already exists: " + dto.getName());
                });
        }
        
        productMapper.updateEntityFromRequestDto(dto, product);
        Product updatedProduct = productRepository.save(product);
        
        return productMapper.entityToResponseDto(updatedProduct);
    }
    
    @Override
    public void delete(Long id) {
        Product product = productRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Product not found with ID: " + id));
        
        productRepository.delete(product);
    }
}

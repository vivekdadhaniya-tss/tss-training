package com.tss.ordermanagementsystem.service.impl;

import com.tss.ordermanagementsystem.dto.request.OrderRequestDto;
import com.tss.ordermanagementsystem.dto.response.OrderResponseDto;
import com.tss.ordermanagementsystem.entity.Customer;
import com.tss.ordermanagementsystem.entity.Order;
import com.tss.ordermanagementsystem.entity.Product;
import com.tss.ordermanagementsystem.exception.BadRequestException;
import com.tss.ordermanagementsystem.exception.ResourceNotFoundException;
import com.tss.ordermanagementsystem.mapper.OrderMapper;
import com.tss.ordermanagementsystem.repository.CustomerRepository;
import com.tss.ordermanagementsystem.repository.OrderRepository;
import com.tss.ordermanagementsystem.repository.ProductRepository;
import com.tss.ordermanagementsystem.service.OrderService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional
public class OrderServiceImpl implements OrderService {
    
    private final OrderRepository orderRepository;
    private final CustomerRepository customerRepository;
    private final ProductRepository productRepository;
    private final OrderMapper orderMapper;
    
    public OrderServiceImpl(OrderRepository orderRepository,
                          CustomerRepository customerRepository,
                          ProductRepository productRepository,
                          OrderMapper orderMapper) {
        this.orderRepository = orderRepository;
        this.customerRepository = customerRepository;
        this.productRepository = productRepository;
        this.orderMapper = orderMapper;
    }
    
    @Override
    public OrderResponseDto createOrder(OrderRequestDto dto) {
        Customer customer = customerRepository.findById(dto.getCustomerId())
            .orElseThrow(() -> new ResourceNotFoundException("Customer not found with ID: " + dto.getCustomerId()));
        
        if (dto.getProductIds() == null || dto.getProductIds().isEmpty()) {
            throw new BadRequestException("At least one product is required");
        }
        
        List<Product> products = productRepository.findAllById(dto.getProductIds());
        
        if (products.size() != dto.getProductIds().size()) {
            throw new ResourceNotFoundException("One or more products not found");
        }
        
        Double totalAmount = products.stream()
            .mapToDouble(Product::getPrice)
            .sum();
        
        Order order = new Order();
        order.setOrderDate(LocalDateTime.now());
        order.setTotalAmount(totalAmount);
        order.setCustomer(customer);
        order.setProducts(products);
        
        Order savedOrder = orderRepository.save(order);
        
        return orderMapper.entityToResponseDto(savedOrder);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<OrderResponseDto> getAllOrders() {
        return orderRepository.findAll()
            .stream()
            .map(orderMapper::entityToResponseDto)
            .collect(Collectors.toList());
    }
    
    @Override
    @Transactional(readOnly = true)
    public OrderResponseDto getById(Long id) {
        Order order = orderRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Order not found with ID: " + id));
        
        return orderMapper.entityToResponseDto(order);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<OrderResponseDto> getOrdersByCustomerId(Long customerId) {
        customerRepository.findById(customerId)
            .orElseThrow(() -> new ResourceNotFoundException("Customer not found with ID: " + customerId));
        
        return orderRepository.findByCustomerId(customerId)
            .stream()
            .map(orderMapper::entityToResponseDto)
            .collect(Collectors.toList());
    }
    
    @Override
    public OrderResponseDto addProductsToOrder(Long orderId, List<Long> productIds) {
        Order order = orderRepository.findById(orderId)
            .orElseThrow(() -> new ResourceNotFoundException("Order not found with ID: " + orderId));
        
        if (productIds == null || productIds.isEmpty()) {
            throw new BadRequestException("At least one product ID is required");
        }
        
        List<Product> productsToAdd = productRepository.findAllById(productIds);
        
        if (productsToAdd.size() != productIds.size()) {
            throw new ResourceNotFoundException("One or more products not found");
        }
        
        for (Product product : productsToAdd) {
            if (!order.getProducts().contains(product)) {
                order.getProducts().add(product);
            }
        }
        
        updateOrderTotalAmount(order);
        
        Order updatedOrder = orderRepository.save(order);
        return orderMapper.entityToResponseDto(updatedOrder);
    }
    
    @Override
    public OrderResponseDto removeProductsFromOrder(Long orderId, List<Long> productIds) {
        Order order = orderRepository.findById(orderId)
            .orElseThrow(() -> new ResourceNotFoundException("Order not found with ID: " + orderId));
        
        if (productIds == null || productIds.isEmpty()) {
            throw new BadRequestException("At least one product ID is required");
        }
        
        if (order.getProducts().size() <= productIds.size()) {
            throw new BadRequestException("Cannot remove all products from order. Order must have at least one product.");
        }
        
        List<Product> productsToRemove = productRepository.findAllById(productIds);
        order.getProducts().removeAll(productsToRemove);
        
        updateOrderTotalAmount(order);
        
        Order updatedOrder = orderRepository.save(order);
        return orderMapper.entityToResponseDto(updatedOrder);
    }
    
    @Override
    public void deleteOrder(Long id) {
        Order order = orderRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Order not found with ID: " + id));
        
        orderRepository.delete(order);
    }
    
    private void updateOrderTotalAmount(Order order) {
        Double totalAmount = order.getProducts().stream()
            .mapToDouble(Product::getPrice)
            .sum();
        order.setTotalAmount(totalAmount);
    }
}

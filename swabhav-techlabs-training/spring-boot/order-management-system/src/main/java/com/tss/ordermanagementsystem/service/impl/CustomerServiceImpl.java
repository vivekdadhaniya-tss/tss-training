package com.tss.ordermanagementsystem.service.impl;

import com.tss.ordermanagementsystem.dto.request.CustomerRequestDto;
import com.tss.ordermanagementsystem.dto.response.CustomerResponseDto;
import com.tss.ordermanagementsystem.dto.response.OrderResponseDto;
import com.tss.ordermanagementsystem.entity.Customer;
import com.tss.ordermanagementsystem.exception.DuplicateResourceException;
import com.tss.ordermanagementsystem.exception.ResourceNotFoundException;
import com.tss.ordermanagementsystem.mapper.CustomerMapper;
import com.tss.ordermanagementsystem.mapper.OrderMapper;
import com.tss.ordermanagementsystem.repository.CustomerRepository;
import com.tss.ordermanagementsystem.service.CustomerService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional
public class CustomerServiceImpl implements CustomerService {
    
    private final CustomerRepository customerRepository;
    private final CustomerMapper customerMapper;
    private final OrderMapper orderMapper;
    
    public CustomerServiceImpl(CustomerRepository customerRepository, 
                             CustomerMapper customerMapper,
                             OrderMapper orderMapper) {
        this.customerRepository = customerRepository;
        this.customerMapper = customerMapper;
        this.orderMapper = orderMapper;
    }
    
    @Override
    public CustomerResponseDto create(CustomerRequestDto dto) {
        customerRepository.findByEmail(dto.getEmail())
            .ifPresent(c -> {
                throw new DuplicateResourceException("Email already exists: " + dto.getEmail());
            });
        
        Customer customer = customerMapper.requestDtoToEntity(dto);
        Customer savedCustomer = customerRepository.save(customer);
        
        return customerMapper.entityToResponseDto(savedCustomer);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<CustomerResponseDto> getAll() {
        return customerRepository.findAll()
            .stream()
            .map(customerMapper::entityToResponseDto)
            .collect(Collectors.toList());
    }
    
    @Override
    @Transactional(readOnly = true)
    public CustomerResponseDto getById(Long id) {
        Customer customer = customerRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Customer not found with ID: " + id));
        
        return customerMapper.entityToResponseDto(customer);
    }
    
    @Override
    public CustomerResponseDto update(Long id, CustomerRequestDto dto) {
        Customer customer = customerRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Customer not found with ID: " + id));
        
        if (!customer.getEmail().equals(dto.getEmail())) {
            customerRepository.findByEmail(dto.getEmail())
                .ifPresent(c -> {
                    throw new DuplicateResourceException("Email already exists: " + dto.getEmail());
                });
        }
        
        customerMapper.updateEntityFromRequestDto(dto, customer);
        Customer updatedCustomer = customerRepository.save(customer);
        
        return customerMapper.entityToResponseDto(updatedCustomer);
    }
    
    @Override
    public void delete(Long id) {
        Customer customer = customerRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Customer not found with ID: " + id));
        
        customerRepository.delete(customer);
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<OrderResponseDto> getOrdersByCustomerId(Long customerId) {
        customerRepository.findById(customerId)
            .orElseThrow(() -> new ResourceNotFoundException("Customer not found with ID: " + customerId));
        
        return customerRepository.findById(customerId)
            .map(customer -> customer.getOrders()
                .stream()
                .map(orderMapper::entityToResponseDto)
                .collect(Collectors.toList()))
            .orElseGet(List::of);
    }
}

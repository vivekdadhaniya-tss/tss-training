package com.tss.ordermanagementsystem.mapper;

import com.tss.ordermanagementsystem.dto.CustomerSummaryDto;
import com.tss.ordermanagementsystem.dto.request.CustomerRequestDto;
import com.tss.ordermanagementsystem.dto.response.CustomerResponseDto;
import com.tss.ordermanagementsystem.entity.Customer;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;

@Mapper(componentModel = "spring")
public interface CustomerMapper {
    
    // RequestDTO → Entity
    Customer requestDtoToEntity(CustomerRequestDto dto);
    
    // Entity → ResponseDTO
    @Mapping(target = "totalOrders", expression = "java(customer.getOrders().size())")
    CustomerResponseDto entityToResponseDto(Customer customer);
    
    // Entity → SummaryDTO
    CustomerSummaryDto entityToSummaryDto(Customer customer);
    
    // Update entity from RequestDTO
    void updateEntityFromRequestDto(CustomerRequestDto dto, @MappingTarget Customer customer);
}


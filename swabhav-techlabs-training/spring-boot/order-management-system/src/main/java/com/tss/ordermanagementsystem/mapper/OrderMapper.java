package com.tss.ordermanagementsystem.mapper;

import com.tss.ordermanagementsystem.dto.response.OrderResponseDto;
import com.tss.ordermanagementsystem.entity.Order;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", uses = {CustomerMapper.class, ProductMapper.class})
public interface OrderMapper {
    
    // Entity → ResponseDTO
    @Mapping(target = "customer", source = "customer")
    @Mapping(target = "products", source = "products")
    OrderResponseDto entityToResponseDto(Order order);
}


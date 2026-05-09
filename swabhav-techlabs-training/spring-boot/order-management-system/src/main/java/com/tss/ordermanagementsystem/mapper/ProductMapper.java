package com.tss.ordermanagementsystem.mapper;

import com.tss.ordermanagementsystem.dto.request.ProductRequestDto;
import com.tss.ordermanagementsystem.dto.response.ProductResponseDto;
import com.tss.ordermanagementsystem.entity.Product;
import org.mapstruct.Mapper;
import org.mapstruct.MappingTarget;

@Mapper(componentModel = "spring")
public interface ProductMapper {
    
    // RequestDTO → Entity
    Product requestDtoToEntity(ProductRequestDto dto);
    
    // Entity → ResponseDTO
    ProductResponseDto entityToResponseDto(Product product);
    
    // Update entity from RequestDTO
    void updateEntityFromRequestDto(ProductRequestDto dto, @MappingTarget Product product);
}


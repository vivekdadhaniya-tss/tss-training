package com.tss.advancedmappingapp.mapper;


import com.tss.advancedmappingapp.dto.AddressRequestDto;
import com.tss.advancedmappingapp.dto.AddressResponseDto;
import com.tss.advancedmappingapp.entity.Address;
import org.mapstruct.*;

@Mapper(componentModel = "spring")
public interface AddressMapper {

    @Mapping(target = "addressId", ignore = true)
    Address toAddress(AddressRequestDto addressRequestDto);

    AddressResponseDto toAddressResponseDto(Address address);

    @BeanMapping(nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
    @Mapping(target = "addressId", ignore = true)
    void updateAddressFromDto(AddressRequestDto dto, @MappingTarget Address entity);
}

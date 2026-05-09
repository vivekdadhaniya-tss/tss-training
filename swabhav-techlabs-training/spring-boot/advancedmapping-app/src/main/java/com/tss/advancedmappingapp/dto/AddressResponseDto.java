package com.tss.advancedmappingapp.dto;

import lombok.Data;
import lombok.RequiredArgsConstructor;

@Data
@RequiredArgsConstructor
public class AddressResponseDto {

    private Long addressId;
    private String city;
    private String state;
    private Integer pincode;
}

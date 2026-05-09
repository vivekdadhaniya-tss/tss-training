package com.tss.advancedmappingapp.dto;

import lombok.Data;
import lombok.RequiredArgsConstructor;

@Data
@RequiredArgsConstructor
public class AddressRequestDto {

    private String city;
    private String state;
    private Integer pincode;
}

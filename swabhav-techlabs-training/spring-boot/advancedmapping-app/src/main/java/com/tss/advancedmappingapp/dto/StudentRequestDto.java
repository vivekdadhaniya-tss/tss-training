package com.tss.advancedmappingapp.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;
import lombok.RequiredArgsConstructor;

@Data
@RequiredArgsConstructor
public class StudentRequestDto {

    @NotNull(message = "Roll number cannot be null")
    private Integer rollNumber;

    @NotBlank(message = "Name cannot be blank")
    private String name;

    @NotNull(message = "Address cannot be null")
    private AddressRequestDto address;
}

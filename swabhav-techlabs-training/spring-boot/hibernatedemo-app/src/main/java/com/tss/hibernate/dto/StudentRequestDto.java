package com.tss.hibernate.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Positive;
import lombok.Data;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Data
public class StudentRequestDto {

    @NotBlank(message = "Name is required")
    private String name;

    @Positive(message = "Age must be a positive integer")
    private int age;
}

package com.tss.hibernate.dto;

import lombok.Data;
import lombok.RequiredArgsConstructor;

@Data
@RequiredArgsConstructor
public class StudentResponseDto {

    private int id;
    private String name;
    private int age;
}

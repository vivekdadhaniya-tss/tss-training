package com.tss.advancedmappingapp.dto;

import lombok.Data;
import lombok.RequiredArgsConstructor;

import java.util.List;

@Data
@RequiredArgsConstructor
public class InstructorResponseDto {

    private Long instructorId;
    private String name;
    private String qualification;

    // Show course details
    private List<CourseResponseDto> courses;
}
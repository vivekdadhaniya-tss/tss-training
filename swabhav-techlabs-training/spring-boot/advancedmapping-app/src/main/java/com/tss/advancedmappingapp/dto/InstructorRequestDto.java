package com.tss.advancedmappingapp.dto;

import lombok.Data;
import lombok.RequiredArgsConstructor;

import java.util.List;

@Data
@RequiredArgsConstructor
public class InstructorRequestDto {

    private String name;
    private String qualification;

    // Optional: create courses along with instructor
    private List<CourseRequestDto> courses;
}
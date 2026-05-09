package com.tss.advancedmappingapp.dto;

import lombok.Data;
import lombok.RequiredArgsConstructor;

@Data
@RequiredArgsConstructor
public class CourseRequestDto {

    private String courseName;
    private Integer duration;
    private Double fees;

    // Only pass instructorId (not full object)
    private Long instructorId;
}

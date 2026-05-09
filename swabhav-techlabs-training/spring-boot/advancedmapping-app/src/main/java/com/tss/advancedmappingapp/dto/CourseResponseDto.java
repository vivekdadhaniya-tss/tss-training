package com.tss.advancedmappingapp.dto;

import lombok.Data;
import lombok.RequiredArgsConstructor;

@Data
@RequiredArgsConstructor
public class CourseResponseDto {

    private Long courseId;
    private String courseName;
    private Integer duration;
    private Double fees;

    // Minimal instructor info (avoid full nesting)
    private Long instructorId;
    private String instructorName;
}

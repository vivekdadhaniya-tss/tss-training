package com.tss.advancedmappingapp.service;

import com.tss.advancedmappingapp.dto.CourseResponseDto;
import com.tss.advancedmappingapp.dto.InstructorRequestDto;
import com.tss.advancedmappingapp.dto.InstructorResponseDto;

import java.util.List;

public interface InstructorService {

    InstructorResponseDto createInstructor(InstructorRequestDto request);

    InstructorResponseDto getInstructorById(Long id);

    List<InstructorResponseDto> getAllInstructors();

    List<CourseResponseDto> getCoursesByInstructor(Long instructorId);

    List<InstructorResponseDto> getInstructorByLetter(String letter);
}

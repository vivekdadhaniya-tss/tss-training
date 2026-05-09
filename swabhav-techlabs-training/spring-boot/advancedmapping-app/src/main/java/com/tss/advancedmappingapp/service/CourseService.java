package com.tss.advancedmappingapp.service;

import com.tss.advancedmappingapp.dto.CourseRequestDto;
import com.tss.advancedmappingapp.dto.CourseResponseDto;
import com.tss.advancedmappingapp.dto.InstructorResponseDto;
import com.tss.advancedmappingapp.dto.StudentResponseDto;

import java.util.List;

public interface CourseService {

    CourseResponseDto createCourse(CourseRequestDto request);

    List<CourseResponseDto> getAllCourses();

    CourseResponseDto getCourseById(Long courseId);

    CourseResponseDto updateCourse(Long courseId, CourseRequestDto request);

    CourseResponseDto assignInstructorToCourse(Long courseId, Long instructorId);

    InstructorResponseDto getInstructorByCourse(Long courseId);

    long countByInstructorId(Long instructorId);

    List<StudentResponseDto> getStudentsByCourse(Long courseId);
}

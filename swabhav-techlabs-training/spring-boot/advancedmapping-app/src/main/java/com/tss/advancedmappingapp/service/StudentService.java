package com.tss.advancedmappingapp.service;

import com.tss.advancedmappingapp.dto.AddressRequestDto;
import com.tss.advancedmappingapp.dto.CourseResponseDto;
import com.tss.advancedmappingapp.dto.StudentRequestDto;
import com.tss.advancedmappingapp.dto.StudentResponseDto;

import java.util.List;

public interface StudentService {

    StudentResponseDto addStudent(StudentRequestDto request);

    List<StudentResponseDto> getAllStudents();

    StudentResponseDto updateStudentAddress(Integer rollNumber, AddressRequestDto request);

    StudentResponseDto getStudentByRollNumber(Integer rollNumber);

    StudentResponseDto assignCourseToStudent(Integer rollNumber, Long courseId);

    List<CourseResponseDto> getCoursesByStudent(Integer rollNumber);

    StudentResponseDto updateStudentCourse(Integer rollNumber, Long oldCourseId, Long newCourseId);
}

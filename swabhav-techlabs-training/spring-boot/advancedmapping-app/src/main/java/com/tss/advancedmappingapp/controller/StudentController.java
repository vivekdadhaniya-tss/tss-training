package com.tss.advancedmappingapp.controller;

import com.tss.advancedmappingapp.dto.AddressRequestDto;
import com.tss.advancedmappingapp.dto.AddressResponseDto;
import com.tss.advancedmappingapp.dto.CourseResponseDto;
import com.tss.advancedmappingapp.dto.StudentRequestDto;
import com.tss.advancedmappingapp.dto.StudentResponseDto;
import com.tss.advancedmappingapp.service.StudentService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/studentapp")
@RequiredArgsConstructor
public class StudentController {

    private final StudentService studentService;

    @PostMapping("/students")
    public ResponseEntity<StudentResponseDto> addStudent(@RequestBody StudentRequestDto request) {
        return ResponseEntity.ok(studentService.addStudent(request));
    }

    @GetMapping("/students")
    public ResponseEntity<List<StudentResponseDto>> readAllStudents() {
        return ResponseEntity.ok(studentService.getAllStudents());
    }

    @PatchMapping("/students/{rollNumber}/address")
    public ResponseEntity<StudentResponseDto> updateAddress(
            @PathVariable Integer rollNumber,
            @RequestBody AddressRequestDto addressDto) {

        return ResponseEntity.ok(studentService.updateStudentAddress(rollNumber, addressDto));
    }

    @GetMapping("/students/{rollNumber}")
    public StudentResponseDto getStudentByRollNumber(@PathVariable Integer rollNumber) {
        return studentService.getStudentByRollNumber(rollNumber);
    }

    @GetMapping("/students/address/{rollNumber}")
    public AddressResponseDto getStudentAddressByRollNumber(@PathVariable Integer rollNumber) {
        StudentResponseDto student = studentService.getStudentByRollNumber(rollNumber);
        return student.getAddress();
    }

    @PostMapping("/students/{rollNumber}/courses/{courseId}")
    public ResponseEntity<StudentResponseDto> assignCourseToStudent(
            @PathVariable Integer rollNumber,
            @PathVariable Long courseId) {
        StudentResponseDto response = studentService.assignCourseToStudent(rollNumber, courseId);
        return ResponseEntity.status(HttpStatus.CREATED).body(response);
    }

    @GetMapping("/students/{rollNumber}/courses")
    public ResponseEntity<List<CourseResponseDto>> getCoursesByStudent(@PathVariable Integer rollNumber) {
        return ResponseEntity.ok(studentService.getCoursesByStudent(rollNumber));
    }

    @PutMapping("/students/{rollNumber}/courses/{oldCourseId}/{newCourseId}")
    public ResponseEntity<StudentResponseDto> updateStudentCourse(
            @PathVariable Integer rollNumber,
            @PathVariable Long oldCourseId,
            @PathVariable Long newCourseId) {
        StudentResponseDto response = studentService.updateStudentCourse(rollNumber, oldCourseId, newCourseId);
        return ResponseEntity.ok(response);
    }
}

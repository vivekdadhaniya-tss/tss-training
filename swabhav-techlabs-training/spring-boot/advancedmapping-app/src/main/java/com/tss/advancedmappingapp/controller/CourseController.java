package com.tss.advancedmappingapp.controller;

import com.tss.advancedmappingapp.dto.CourseRequestDto;
import com.tss.advancedmappingapp.dto.CourseResponseDto;
import com.tss.advancedmappingapp.dto.InstructorResponseDto;
import com.tss.advancedmappingapp.dto.StudentResponseDto;
import com.tss.advancedmappingapp.service.CourseService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/studentapp")
@RequiredArgsConstructor
public class CourseController {

    private final CourseService courseService;

    @PostMapping("/courses")
    public ResponseEntity<CourseResponseDto> createCourse(@RequestBody CourseRequestDto request) {
        CourseResponseDto response = courseService.createCourse(request);
        return ResponseEntity.status(HttpStatus.CREATED).body(response);
    }

    @GetMapping("/courses")
    public ResponseEntity<List<CourseResponseDto>> getAllCourses() {
        return ResponseEntity.ok(courseService.getAllCourses());
    }

    @GetMapping("/courses/{id}")
    public CourseResponseDto getCourseById(@PathVariable Long id){
        return courseService.getCourseById(id);
    }

    @PutMapping("/courses/{courseId}")
    public ResponseEntity<CourseResponseDto> updateCourse(
            @PathVariable Long courseId,
            @RequestBody CourseRequestDto request) {
        return ResponseEntity.ok(courseService.updateCourse(courseId, request));
    }

    @PutMapping("/courses/{courseId}/instructors/{instructorId}")
    public ResponseEntity<CourseResponseDto> assignInstructorToCourse(@PathVariable Long courseId, @RequestParam Long instructorId){
        return ResponseEntity.ok(courseService.assignInstructorToCourse(courseId, instructorId));
    }

    @GetMapping("/courses/{courseId}/instructor")
    public ResponseEntity<InstructorResponseDto> getInstructorByCourse(@PathVariable Long courseId) {
        return ResponseEntity.ok(courseService.getInstructorByCourse(courseId));
    }

    @GetMapping("/courses/count/instructor/{instructorId}")
    public long countCoursesByInstructor(@PathVariable Long instructorId) {
        return courseService.countByInstructorId(instructorId);
    }

    @GetMapping("/courses/{courseId}/students")
    public ResponseEntity<List<StudentResponseDto>> getStudentsByCourse(@PathVariable Long courseId) {
        return ResponseEntity.ok(courseService.getStudentsByCourse(courseId));
    }
}

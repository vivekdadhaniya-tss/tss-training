package com.tss.advancedmappingapp.controller;

import com.tss.advancedmappingapp.dto.CourseResponseDto;
import com.tss.advancedmappingapp.dto.InstructorRequestDto;
import com.tss.advancedmappingapp.dto.InstructorResponseDto;
import com.tss.advancedmappingapp.service.InstructorService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/studentapp")
@RequiredArgsConstructor
public class InstructorController {

    private final InstructorService instructorService;

    @PostMapping("/instructors")
    public ResponseEntity<InstructorResponseDto> createInstructor(@RequestBody InstructorRequestDto request) {

        InstructorResponseDto response = instructorService.createInstructor(request);
        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(response);
    }

    @GetMapping("/instructors/id/{id}")
    public ResponseEntity<InstructorResponseDto> getInstructorById(@PathVariable Long id) {
        return ResponseEntity.ok(instructorService.getInstructorById(id));
    }

    @GetMapping("/instructors")
    public ResponseEntity<List<InstructorResponseDto>> getAllInstructors() {
        return ResponseEntity.ok(instructorService.getAllInstructors());
    }

    @GetMapping("/instructors/id/{instructorId}/courses")
    public ResponseEntity<List<CourseResponseDto>> getCoursesByInstructor(@PathVariable Long instructorId) {
        return ResponseEntity.ok(instructorService.getCoursesByInstructor(instructorId));
    }

    @GetMapping("/instructors/letter/{letter}")
    public ResponseEntity<List<InstructorResponseDto>> getInstructorStartWithLetter(@PathVariable String letter) {
        return ResponseEntity.ok(instructorService.getInstructorByLetter(letter));
    }
}

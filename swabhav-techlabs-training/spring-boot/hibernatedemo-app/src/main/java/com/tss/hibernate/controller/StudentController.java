package com.tss.hibernate.controller;

import com.tss.hibernate.dto.StudentPageResponseDto;
import com.tss.hibernate.dto.StudentRequestDto;
import com.tss.hibernate.dto.StudentResponseDto;
import com.tss.hibernate.service.StudentService;
import jakarta.validation.Valid;
import lombok.extern.slf4j.Slf4j;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/studentapp")
@Slf4j
public class StudentController {

    private final StudentService studentService;
    private static final Logger logger = LoggerFactory.getLogger(StudentController.class);

    public StudentController(StudentService studentService) {
        this.studentService = studentService;
    }

//    @GetMapping("/hello")
//    public String hello(){
//        return "Hello";
//    }

//    @GetMapping("/students")
//    public ResponseEntity<List<Student>> getAllStudents() {
//        return ResponseEntity.ok(studentService.findAll());
//    }

    @PostMapping("/students")
    public ResponseEntity<StudentResponseDto> addStudent(@Valid @RequestBody StudentRequestDto student) {
        log.info("Received request to add student: {}", student.getName());
        return new ResponseEntity<>(studentService.addStudent(student), HttpStatus.CREATED);
    }

    @DeleteMapping("/students/{id}")
    public ResponseEntity<Void> deleteStudent(@PathVariable int id) {
        studentService.deleteById(id);
        return ResponseEntity.noContent().build();
    }

    @PutMapping("/students")
    public ResponseEntity<StudentResponseDto> updateStudent(@RequestParam int id, @RequestBody StudentRequestDto student) {
        StudentResponseDto updatedStudent = studentService.updateStudent(id, student);
        return new ResponseEntity<>(updatedStudent, HttpStatus.OK);
    }

    @GetMapping("/students")
    public ResponseEntity<StudentPageResponseDto> getAllStudents(@Valid @RequestParam(required = false) String name, @RequestParam Integer pageNumber, @RequestParam Integer pageSize) {
        if(name == null) return new ResponseEntity<>(studentService.findAll(pageNumber, pageSize), HttpStatus.OK);
        return ResponseEntity.ok(studentService.findByName(name, pageNumber, pageSize));
    }
}
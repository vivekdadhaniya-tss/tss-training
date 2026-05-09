package com.tss.hibernate.service;

import com.tss.hibernate.dto.StudentPageResponseDto;
import com.tss.hibernate.dto.StudentRequestDto;
import com.tss.hibernate.dto.StudentResponseDto;
import com.tss.hibernate.entity.Student;
import com.tss.hibernate.exception.ResourceNotFound;
import com.tss.hibernate.mapper.StudentMapper;
import com.tss.hibernate.repository.StudentRepository;
import lombok.extern.slf4j.Slf4j;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.util.stream.Collectors;

@Service
@Slf4j
public class StudentServiceImpl implements StudentService {

    private final StudentRepository studentRepo;
    private final StudentMapper studentMapper;

    private static final Logger logger = LoggerFactory.getLogger(StudentServiceImpl.class);

    public StudentServiceImpl(StudentRepository studentRepo, StudentMapper studentMapper) {
        this.studentRepo = studentRepo;
        this.studentMapper = studentMapper;
    }

    @Override
    public StudentPageResponseDto findAll(Integer pageNumber, Integer pageSize) {

        Pageable  pageable = PageRequest.of(pageNumber, pageSize);
        Page<Student> students = studentRepo.findAll(pageable);

        StudentPageResponseDto studentPageResponseDto = StudentPageResponseDto.builder()
                .content(students.getContent()
                        .stream()
                        .map(studentMapper::toStudentResponseDto)
                        .collect(Collectors.toList()))
                .numberOfElements(students.getNumberOfElements())
                .totalElements(students.getTotalElements())
                .totalPages(students.getTotalPages())
                .first(students.isFirst())
                .last(students.isLast())
                .build();

        log.info("Fetching students pageNumber: {} pageSize: {}", pageNumber, pageSize);

        return studentPageResponseDto;
    }

    @Override
    public StudentResponseDto addStudent(StudentRequestDto requestDto) {
        Student student = studentMapper.toStudent(requestDto);

        log.info("Adding new student: {}", requestDto.getName());

        Student savedStudent = studentRepo.save(student);

        log.info("Student added successfully with id: {}", savedStudent.getStudentId());

        return studentMapper.toStudentResponseDto(savedStudent);
    }

    @Override
    public void deleteById(int id) {
        Student student = studentRepo.findById(id)
                .orElseThrow(() -> new ResourceNotFound("Student", id));
        log.info("Deleting student with id: {}", id);
        studentRepo.delete(student);
        log.info("Student deleted successfully with id: {}", id);
    }

    @Override
    public StudentResponseDto updateStudent(int id, StudentRequestDto request) {

        Student existingStudent = studentRepo.findById(id)
                .orElseThrow(() -> new ResourceNotFound("Student",id));

        existingStudent.setName(request.getName());
        existingStudent.setAge(request.getAge());

        log.info("Updating student with id: {}", id);

        Student updatedStudent = studentRepo.save(existingStudent);

        log.info("Student updated successfully: {}", updatedStudent.getStudentId());

        return studentMapper.toStudentResponseDto(updatedStudent);
    }

    @Override
    public StudentPageResponseDto findByName(String name, Integer pageNumber, Integer pageSize) {

        Pageable pageable = PageRequest.of(pageNumber, pageSize);
        Page<Student> students = studentRepo.findByName(name, pageable);

        if (students.isEmpty()) {
            throw new ResourceNotFound("Student", name);
        }

        StudentPageResponseDto studentPageResponseDto = StudentPageResponseDto.builder()
                .content(students.getContent().stream().map(studentMapper::toStudentResponseDto).collect(Collectors.toList()))
                .numberOfElements(students.getNumberOfElements())
                .totalElements(students.getTotalElements())
                .totalPages(students.getTotalPages())
                .first(students.isFirst())
                .last(students.isLast())
                .build();

        log.info("Searching students with name: {}", name);

        return studentPageResponseDto;

    }
}

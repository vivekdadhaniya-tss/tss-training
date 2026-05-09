package com.tss.hibernate.service;

import com.tss.hibernate.dto.StudentPageResponseDto;
import com.tss.hibernate.dto.StudentRequestDto;
import com.tss.hibernate.dto.StudentResponseDto;
import com.tss.hibernate.entity.Student;
import com.tss.hibernate.repository.StudentRepository;
import org.springframework.data.domain.Page;

import java.util.List;

public interface StudentService {

    StudentPageResponseDto findAll(Integer pageNumber, Integer pageSize);

    StudentResponseDto addStudent(StudentRequestDto request);

    void  deleteById(int id);

    StudentResponseDto updateStudent(int id, StudentRequestDto request);

    StudentPageResponseDto findByName(String name, Integer pageNumber, Integer pageSize);
}

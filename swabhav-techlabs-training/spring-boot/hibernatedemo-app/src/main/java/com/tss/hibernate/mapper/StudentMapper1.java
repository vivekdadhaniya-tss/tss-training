package com.tss.hibernate.mapper;

import com.tss.hibernate.dto.StudentRequestDto;
import com.tss.hibernate.dto.StudentResponseDto;
import com.tss.hibernate.entity.Student;

public class StudentMapper1 {

    private StudentMapper1() {}

    public static StudentResponseDto mapToResponseDto(Student student) {
        StudentResponseDto dto = new StudentResponseDto();
        dto.setId(student.getStudentId());
        dto.setName(student.getName());
        dto.setAge(student.getAge());
        return dto;
    }

    public static Student mapToEntity(StudentRequestDto dto) {
        Student student = new Student();
        student.setName(dto.getName());
        student.setAge(dto.getAge());
        return student;
    }
}

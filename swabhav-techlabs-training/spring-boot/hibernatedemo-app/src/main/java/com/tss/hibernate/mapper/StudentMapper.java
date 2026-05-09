package com.tss.hibernate.mapper;

import com.tss.hibernate.dto.StudentRequestDto;
import com.tss.hibernate.dto.StudentResponseDto;
import com.tss.hibernate.entity.Student;
import org.mapstruct.Mapper;

@Mapper(componentModel = "spring")
public interface StudentMapper {

    Student toStudent(StudentRequestDto studentRequestDto);

    StudentResponseDto toStudentResponseDto(Student student);

}

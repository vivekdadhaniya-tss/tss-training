package com.tss.advancedmappingapp.mapper;

import com.tss.advancedmappingapp.dto.InstructorRequestDto;
import com.tss.advancedmappingapp.dto.InstructorResponseDto;
import com.tss.advancedmappingapp.entity.Instructor;
import org.mapstruct.Mapper;


@Mapper(componentModel = "spring", uses = CourseMapper.class)
public interface InstructorMapper {

    Instructor toInstructor(InstructorRequestDto instructorRequestDto);

    InstructorResponseDto toInstructorResponseDto(Instructor instructor);
}
package com.tss.advancedmappingapp.mapper;

import com.tss.advancedmappingapp.dto.CourseRequestDto;
import com.tss.advancedmappingapp.dto.CourseResponseDto;
import com.tss.advancedmappingapp.entity.Course;
import org.mapstruct.*;

@Mapper(componentModel = "spring")
public interface CourseMapper {

    @Mapping(target = "instructor", ignore = true)
    @Mapping(target = "courseId", ignore = true)
    Course toCourse(CourseRequestDto courseRequestDto);

    // Entity to Response DTO
    @Mapping(source = "instructor.instructorId", target = "instructorId")
    @Mapping(source = "instructor.name", target = "instructorName")
    CourseResponseDto toCourseResponseDto(Course course);

}
package com.tss.advancedmappingapp.mapper;


import com.tss.advancedmappingapp.dto.StudentRequestDto;
import com.tss.advancedmappingapp.dto.StudentResponseDto;
import com.tss.advancedmappingapp.entity.Student;
import org.mapstruct.*;

@Mapper(componentModel = "spring", uses = AddressMapper.class)
public interface StudentMapper {

    Student toStudent(StudentRequestDto  studentRequestDto);

    StudentResponseDto toStudentResponseDto(Student student);

    @BeanMapping(nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
    @Mapping(target = "id", ignore = true)
    @Mapping(target = "address", ignore = true) // Add this to prevent MapStruct from replacing the object
    void updateStudentFromDto(StudentRequestDto dto, @MappingTarget Student entity);
}

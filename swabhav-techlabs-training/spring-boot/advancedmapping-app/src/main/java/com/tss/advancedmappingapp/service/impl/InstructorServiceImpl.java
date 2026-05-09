package com.tss.advancedmappingapp.service.impl;

import com.tss.advancedmappingapp.dto.CourseResponseDto;
import com.tss.advancedmappingapp.dto.InstructorRequestDto;
import com.tss.advancedmappingapp.dto.InstructorResponseDto;
import com.tss.advancedmappingapp.entity.Course;
import com.tss.advancedmappingapp.entity.Instructor;
import com.tss.advancedmappingapp.exception.ResourceNotFound;
import com.tss.advancedmappingapp.mapper.CourseMapper;
import com.tss.advancedmappingapp.mapper.InstructorMapper;
import com.tss.advancedmappingapp.repository.CourseRepository;
import com.tss.advancedmappingapp.repository.InstructorRepository;
import com.tss.advancedmappingapp.service.InstructorService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class InstructorServiceImpl implements InstructorService {

    private final InstructorRepository instructorRepository;
    private final InstructorMapper instructorMapper;
    private final CourseMapper courseMapper;

    @Override
    public InstructorResponseDto createInstructor(InstructorRequestDto request) {
        Instructor instructor = instructorMapper.toInstructor(request);
        Instructor savedInstructor = instructorRepository.save(instructor);
        return instructorMapper.toInstructorResponseDto(savedInstructor);
    }

    @Override
    public InstructorResponseDto getInstructorById(Long id) {
        Instructor instructor = instructorRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Instructor not found"));

        return instructorMapper.toInstructorResponseDto(instructor);
    }

    @Override
    public List<InstructorResponseDto> getAllInstructors() {
        return instructorRepository.findAll()
                .stream()
                .map(instructorMapper::toInstructorResponseDto)
                .toList();
    }

    @Override
    public List<CourseResponseDto> getCoursesByInstructor(Long instructorId) {
        Instructor instructor = instructorRepository.findByIdWithCourses(instructorId)
                .orElseThrow(() -> new ResourceNotFound("Instructor", instructorId));

        return instructor.getCourses()
                .stream()
                .map(courseMapper::toCourseResponseDto)
                .toList();
    }

    @Override
    public List<InstructorResponseDto> getInstructorByLetter(String name) {
        List<Instructor> instructors = instructorRepository.findByNameStartingWithIgnoreCase(name);
        if (instructors.isEmpty()) {
            throw new ResourceNotFound("Instructor", name);
        }
        return instructors.stream()
                .map(instructorMapper::toInstructorResponseDto)
                .toList();
    }

}

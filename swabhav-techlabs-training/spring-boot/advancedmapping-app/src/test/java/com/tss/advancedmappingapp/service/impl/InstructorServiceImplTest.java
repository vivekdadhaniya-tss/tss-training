package com.tss.advancedmappingapp.service.impl;

import com.tss.advancedmappingapp.dto.CourseResponseDto;
import com.tss.advancedmappingapp.dto.InstructorResponseDto;
import com.tss.advancedmappingapp.entity.Course;
import com.tss.advancedmappingapp.entity.Instructor;
import com.tss.advancedmappingapp.exception.ResourceNotFound;
import com.tss.advancedmappingapp.mapper.CourseMapper;
import com.tss.advancedmappingapp.mapper.InstructorMapper;
import com.tss.advancedmappingapp.repository.InstructorRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;


@ExtendWith(MockitoExtension.class)
class InstructorServiceImplTest {

    @Mock
    private InstructorRepository instructorRepository;

    @Mock
    private CourseMapper courseMapper;

    @Mock
    private InstructorMapper instructorMapper;

    @InjectMocks
    private InstructorServiceImpl instructorService;


    private Instructor createdInstructor() {
        Instructor instructor =  new Instructor();
        instructor.setName("Swapnil");

        Course course1 = new Course();
        course1.setCourseName("Java");
        course1.setInstructor( instructor);

        Course course2 = new Course();
        course2.setCourseName("AML");
        course2.setInstructor(instructor);

        instructor.setCourses(new ArrayList<>(List.of(course1, course2)));

        return instructor;
    }

    @Test
    void createInstructor() {
    }

    @Test
    void getInstructorById() {
    }

    @Test
    void getAllInstructors() {
    }

    @Test
    void getCoursesByInstructorSuccess() {

        // Arrange
        Instructor instructor = createdInstructor();
        instructor.setInstructorId(1L);

        CourseResponseDto responseDto1 = new CourseResponseDto();
        responseDto1.setCourseName("Java");

        CourseResponseDto responseDto2 = new CourseResponseDto();
        responseDto2.setCourseName("AML");

        when(instructorRepository.findByIdWithCourses(instructor.getInstructorId()))
                .thenReturn(Optional.of(instructor));

        when(courseMapper.toCourseResponseDto(instructor.getCourses().get(0)))
                .thenReturn(responseDto1);
        when(courseMapper.toCourseResponseDto(instructor.getCourses().get(1)))
                .thenReturn(responseDto2);

        // Act
        List<CourseResponseDto> result = instructorService.getCoursesByInstructor(instructor.getInstructorId());

        // Assert
        assertNotNull(result);
        assertEquals(2, result.size());
        assertEquals("Java", result.get(0).getCourseName());
        assertEquals("AML", result.get(1).getCourseName());

    }

    @Test
    void getCoursesByInstructorFailure() {

        // Arrange
        Long instructorId = 1L;

        when(instructorRepository.findByIdWithCourses(instructorId))
                .thenReturn(Optional.empty());

        // Action + Assert
        assertThrows(ResourceNotFound.class, ()->
                instructorService.getCoursesByInstructor(instructorId));

        verify(instructorRepository, times(1))
                .findByIdWithCourses(instructorId);

        verify(courseMapper, never()).toCourseResponseDto(any());

    }

    @Test
    void getInstructorByLetter() {

        // Arrange
        Instructor instructor = createdInstructor();
        instructor.setInstructorId(1L);

        InstructorResponseDto dto = new InstructorResponseDto();
        dto.setInstructorId(1L);
        dto.setName("Swapnil");

        when(instructorRepository.findByNameStartingWithIgnoreCase("s"))
                .thenReturn(List.of(instructor));

        when(instructorMapper.toInstructorResponseDto(instructor))
                .thenReturn(dto);

        // Act
        List<InstructorResponseDto> result = instructorService.getInstructorByLetter("s");

        // Assert
        assertNotNull(result);
        assertFalse(result.isEmpty());
        assertEquals(1, result.size());
        assertEquals("Swapnil", result.get(0).getName());
        assertEquals(1L, result.get(0).getInstructorId());


        verify(instructorRepository, times(1))
                .findByNameStartingWithIgnoreCase("s");

        verify(instructorMapper, times(1))
                .toInstructorResponseDto(instructor);
    }
}
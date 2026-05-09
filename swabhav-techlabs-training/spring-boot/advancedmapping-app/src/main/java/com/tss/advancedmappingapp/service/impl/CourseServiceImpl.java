package com.tss.advancedmappingapp.service.impl;

import com.tss.advancedmappingapp.dto.CourseRequestDto;
import com.tss.advancedmappingapp.dto.CourseResponseDto;
import com.tss.advancedmappingapp.dto.InstructorResponseDto;
import com.tss.advancedmappingapp.dto.StudentResponseDto;
import com.tss.advancedmappingapp.entity.Course;
import com.tss.advancedmappingapp.entity.Instructor;
import com.tss.advancedmappingapp.entity.Student;
import com.tss.advancedmappingapp.exception.ResourceNotFound;
import com.tss.advancedmappingapp.mapper.CourseMapper;
import com.tss.advancedmappingapp.mapper.InstructorMapper;
import com.tss.advancedmappingapp.mapper.StudentMapper;
import com.tss.advancedmappingapp.repository.CourseRepository;
import com.tss.advancedmappingapp.repository.InstructorRepository;
import com.tss.advancedmappingapp.service.CourseService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class CourseServiceImpl implements CourseService {

    private final CourseRepository courseRepository;
    private final InstructorRepository instructorRepository;
    private final CourseMapper courseMapper;
    private final InstructorMapper instructorMapper;
    private final StudentMapper studentMapper;

    @Override
    public CourseResponseDto createCourse(CourseRequestDto request) {
        Course course = courseMapper.toCourse(request);
        Instructor instructor = instructorRepository.findById(request.getInstructorId())
                .orElseThrow(() -> new ResourceNotFound("Instructor", request.getInstructorId()));

        course.setInstructor(instructor);

        Course savedCourse = courseRepository.save(course);

        return courseMapper.toCourseResponseDto(savedCourse);
    }

    @Override
    public List<CourseResponseDto> getAllCourses() {
        return courseRepository.findAll()
                .stream()
                .map(courseMapper::toCourseResponseDto)
                .toList();
    }

    @Override
    public CourseResponseDto getCourseById(Long courseId) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("Course not found"));
        return courseMapper.toCourseResponseDto(course);
    }

    @Override
    public CourseResponseDto updateCourse(Long courseId, CourseRequestDto request) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new ResourceNotFound("Course", courseId));

        course.setCourseName(request.getCourseName());
        course.setDuration(request.getDuration());
        course.setFees(request.getFees());

        Course updatedCourse = courseRepository.save(course);

        return courseMapper.toCourseResponseDto(updatedCourse);
    }

    @Override
    public CourseResponseDto assignInstructorToCourse(Long courseId, Long instructorId) {

        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new ResourceNotFound("Course", courseId));

        Instructor instructor = instructorRepository.findById(instructorId)
                .orElseThrow(() -> new ResourceNotFound("Instructor", instructorId));

        Instructor oldInstructor = course.getInstructor();
        if (oldInstructor != null) {
            oldInstructor.getCourses().remove(course);
        }
        course.setInstructor(instructor);
        instructor.getCourses().add(course);

        courseRepository.save(course);

        return courseMapper.toCourseResponseDto(course);
    }

    @Override
    public InstructorResponseDto getInstructorByCourse(Long courseId) {
        Instructor instructor = courseRepository.findById(courseId)
                .orElseThrow(() -> new RuntimeException("Course not found: " + courseId))
                .getInstructor();
        return instructorMapper.toInstructorResponseDto(instructor);
    }

    @Override
    public long countByInstructorId(Long instructorId) {
        return courseRepository.countByInstructorId(instructorId);
    }

    @Override
    public List<StudentResponseDto> getStudentsByCourse(Long courseId) {

        Course course = courseRepository.findByIdWithStudents(courseId)
                .orElseThrow(() -> new ResourceNotFound("Course", courseId));

        List<Student> students = course.getStudents();
        if (students == null || students.isEmpty()) {
            return List.of();
        }

        return students.stream()
                .map(studentMapper::toStudentResponseDto)
                .collect(Collectors.toList());
    }
}

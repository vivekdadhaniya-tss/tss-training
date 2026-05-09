package com.tss.advancedmappingapp.service.impl;

import com.tss.advancedmappingapp.dto.AddressRequestDto;
import com.tss.advancedmappingapp.dto.CourseResponseDto;
import com.tss.advancedmappingapp.dto.StudentRequestDto;
import com.tss.advancedmappingapp.dto.StudentResponseDto;
import com.tss.advancedmappingapp.entity.Course;
import com.tss.advancedmappingapp.entity.Student;
import com.tss.advancedmappingapp.exception.ResourceNotFound;
import com.tss.advancedmappingapp.mapper.AddressMapper;
import com.tss.advancedmappingapp.mapper.CourseMapper;
import com.tss.advancedmappingapp.mapper.StudentMapper;
import com.tss.advancedmappingapp.repository.CourseRepository;
import com.tss.advancedmappingapp.repository.StudentRepository;
import com.tss.advancedmappingapp.service.StudentService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class StudentServiceImpl implements StudentService {

    private final StudentRepository studentRepository;
    private final CourseRepository courseRepository;
    private final StudentMapper studentMapper;
    private final AddressMapper addressMapper;
    private final CourseMapper courseMapper;

    @Override
    public StudentResponseDto addStudent(StudentRequestDto request) {

        Student student = studentMapper.toStudent(request);
        Student savedStudent = studentRepository.save(student);

        return studentMapper.toStudentResponseDto(savedStudent);
    }

    @Override
    public List<StudentResponseDto> getAllStudents() {

        return studentRepository.findAll()
                .stream()
                .map(studentMapper::toStudentResponseDto)
                .collect(Collectors.toList());
    }

    @Override
    public StudentResponseDto updateStudentAddress(Integer rollNumber, AddressRequestDto addressDto) {

        // 1. Fetch student
        Student student = studentRepository.findByRollNumber(rollNumber)
                .orElseThrow(() -> new RuntimeException("Student not found"));

        // 2. Update address
        if (student.getAddress() != null) {
            // update existing address (keeps same ID)
            addressMapper.updateAddressFromDto(addressDto, student.getAddress());
        } else {
            // create new address
            student.setAddress(addressMapper.toAddress(addressDto));
        }

        // 3. Save student (owning side)
        Student updatedStudent = studentRepository.save(student);

        return studentMapper.toStudentResponseDto(updatedStudent);
    }

    @Override
    public StudentResponseDto getStudentByRollNumber(Integer rollNumber) {

        Student student = studentRepository.findByRollNumber(rollNumber)
                .orElseThrow(() -> new RuntimeException("Student not found with roll number: " + rollNumber));

        return studentMapper.toStudentResponseDto(student);
    }

    @Override
    public StudentResponseDto assignCourseToStudent(Integer rollNumber, Long courseId) {

        Student student = studentRepository.findByRollNumberWithCourses(rollNumber)
                .orElseThrow(() -> new ResourceNotFound("Student with rollNumber", rollNumber));

        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new ResourceNotFound("Course", courseId));

        if (student.getCourses() == null) {
            student.setCourses(new ArrayList<>());
        }

        if (!student.getCourses().contains(course)) {
            student.getCourses().add(course);
            course.getStudents().add(student);
        }

        Student updatedStudent = studentRepository.save(student);
        return studentMapper.toStudentResponseDto(updatedStudent);
    }

    @Override
    public List<CourseResponseDto> getCoursesByStudent(Integer rollNumber) {

        Student student = studentRepository.findByRollNumberWithCourses(rollNumber)
                .orElseThrow(() -> new ResourceNotFound("Student with rollNumber", rollNumber));

        List<Course> courses = student.getCourses();
        if (courses == null || courses.isEmpty()) {
            return List.of();
        }

        return courses.stream()
                .map(courseMapper::toCourseResponseDto)
                .collect(Collectors.toList());
    }

    @Override
    public StudentResponseDto updateStudentCourse(Integer rollNumber, Long oldCourseId, Long newCourseId) {
        
        Student student = studentRepository.findByRollNumberWithCourses(rollNumber)
                .orElseThrow(() -> new ResourceNotFound("Student with rollNumber", rollNumber));

        Course oldCourse = courseRepository.findById(oldCourseId)
                .orElseThrow(() -> new ResourceNotFound("Course", oldCourseId));

        Course newCourse = courseRepository.findById(newCourseId)
                .orElseThrow(() -> new ResourceNotFound("Course", newCourseId));

        List<Course> studentCourses = student.getCourses();
        if (studentCourses != null && studentCourses.contains(oldCourse)) {

            studentCourses.remove(oldCourse);
            oldCourse.getStudents().remove(student);

            studentCourses.add(newCourse);
            newCourse.getStudents().add(student);
        }

        Student updatedStudent = studentRepository.save(student);

        return studentMapper.toStudentResponseDto(updatedStudent);
    }
}

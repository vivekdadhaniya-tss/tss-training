package com.tss.advancedmappingapp.repository;

import com.tss.advancedmappingapp.entity.Course;
import com.tss.advancedmappingapp.entity.Instructor;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.data.jpa.test.autoconfigure.DataJpaTest;

import java.util.List;
import java.util.Optional;

import static org.hamcrest.MatcherAssert.assertThat;
import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
class InstructorRepositoryTest {

    @Autowired
    private InstructorRepository instructorRepository;

    @Test
    void findByIdWithCourses() {

        Instructor instructor = new Instructor();
//        instructor.setInstructorId(1L);

        Course course1 = new Course();
        course1.setCourseName("Java");
        course1.setInstructor(instructor);

        Course course2 = new Course();
        course2.setCourseName("AML");
        course2.setInstructor(instructor);

        instructor.setCourses(List.of(course1, course2));

        Instructor saved = instructorRepository.save(instructor);

        Optional<Instructor> result = instructorRepository.findByIdWithCourses(1L);

        assertTrue(result.isPresent());
        assertEquals(2,  result.get().getCourses().size());
        assertEquals("Java", result.get().getCourses().get(0).getCourseName());
        assertEquals("AML", result.get().getCourses().get(1).getCourseName());
    }
}
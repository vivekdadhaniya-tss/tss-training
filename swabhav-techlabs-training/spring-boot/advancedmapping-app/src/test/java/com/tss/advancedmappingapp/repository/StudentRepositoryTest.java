package com.tss.advancedmappingapp.repository;

import com.tss.advancedmappingapp.entity.Address;
import com.tss.advancedmappingapp.entity.Course;
import com.tss.advancedmappingapp.entity.Instructor;
import com.tss.advancedmappingapp.entity.Student;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.data.jpa.test.autoconfigure.DataJpaTest;
import org.springframework.boot.jpa.test.autoconfigure.TestEntityManager;

import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
class StudentRepositoryTest {

    @Autowired
    private StudentRepository studentRepository;
    @Autowired
    private TestEntityManager testEntityManager;

    @Test
    void findByRollNumberWithCourses() {

        Student student = new Student();
        student.setRollNumber(1);
        student.setName("Raju");

        Course course1 = new Course();
        course1.setCourseName("Java");
        course1.setDuration(12);
        course1.setFees(50000d);
        course1.setStudents(List.of(student));

        testEntityManager.persist(course1);

        Course course2 = new Course();
        course2.setCourseName("AML");
        course2.setDuration(12);
        course2.setFees(50000d);
        course2.setStudents(List.of(student));

        testEntityManager.persist(course2);

        student.setCourses(List.of(course1, course2));
        testEntityManager.persist(student);

        testEntityManager.flush();
        testEntityManager.clear();

        Optional<Student> result = studentRepository.findByRollNumberWithCourses(student.getRollNumber());

        assertTrue(result.isPresent());
        assertEquals(student.getRollNumber(), result.get().getRollNumber());
        assertEquals(student.getName(), result.get().getName());

    }
}
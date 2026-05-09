package com.tss.advancedmappingapp.repository;

import com.tss.advancedmappingapp.entity.Student;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface StudentRepository extends JpaRepository<Student, Long> {

    Optional<Student> findByRollNumber(Integer rollNumber);

    @Query("SELECT s FROM Student s LEFT JOIN FETCH s.courses WHERE s.rollNumber = :rollNumber")
    Optional<Student> findByRollNumberWithCourses(@Param("rollNumber") Integer rollNumber);
}

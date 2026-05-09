package com.tss.advancedmappingapp.repository;

import com.tss.advancedmappingapp.entity.Instructor;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface InstructorRepository extends JpaRepository<Instructor, Long> {

    @Query("SELECT i FROM Instructor i LEFT JOIN FETCH i.courses WHERE i.id = :instructorId")
    Optional<Instructor> findByIdWithCourses(@Param("instructorId") Long instructorId);

    List<Instructor> findByNameStartingWithIgnoreCase(String name);
}

package com.tss.studentapp.service;

import com.tss.studentapp.dto.StudentRequest;
import com.tss.studentapp.entity.Student;
import com.tss.studentapp.repository.StudentRepository;
import jakarta.transaction.Transactional;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.util.ArrayList;
import java.util.List;

@Service
public class StudentService {

    private final StudentRepository repository;

    public StudentService(StudentRepository repository) {
        this.repository = repository;
    }

    public Student createStudent(StudentRequest request) {
        Student student = new Student();
        mapRequestToStudent(request, student);
        return repository.save(student);
    }

    public List<Student> getAllStudents() {
        return repository.findAll();
    }

    public Student getStudentById(Long id) {
        return repository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND,
                        "Student not found with id: " + id
                ));
    }

    @Transactional
    public Student updateStudent(Long id, StudentRequest request) {
        Student student = getStudentById(id);
        mapRequestToStudent(request, student);
        return repository.save(student);
    }

    public void deleteStudent(Long id) {
        Student student = getStudentById(id);
        repository.delete(student);
    }

    private void mapRequestToStudent(StudentRequest request, Student student) {
        student.setName(request.getName());
        student.setEmail(request.getEmail());
        student.setCountry(request.getCountry());
        student.setGender(request.getGender());
        student.setHobbies(new ArrayList<>(request.getHobbies()));
    }
}
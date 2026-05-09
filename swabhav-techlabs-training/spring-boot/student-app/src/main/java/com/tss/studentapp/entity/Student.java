package com.tss.studentapp.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Entity
@Table(name = "students")
@Data
@AllArgsConstructor
@NoArgsConstructor
public class Student {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name;
    private String email;
    private String country;
    private String gender;

    @ElementCollection
    @CollectionTable(
            name = "student_hobbies",
            joinColumns = @JoinColumn(name = "student_id")
    )
    @Column(name = "hobby")
    private List<String> hobbies;
}
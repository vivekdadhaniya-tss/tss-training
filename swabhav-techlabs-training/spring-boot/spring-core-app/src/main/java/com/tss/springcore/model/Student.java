package com.tss.springcore.model;

import org.springframework.beans.factory.annotation.Value;

public class Student {

    @Value("Tony")
    private String name;

    public Student() {}

    public Student(String name) {
        this.name = name;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    @Override
    public String toString() {
        return "Student{" + "name=" + name + '}';
    }
}

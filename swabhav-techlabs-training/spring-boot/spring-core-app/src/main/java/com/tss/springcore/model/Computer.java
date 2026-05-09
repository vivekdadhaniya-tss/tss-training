package com.tss.springcore.model;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

@Component
public class Computer {

    @Value("Apple")
    private String name;

    @Autowired
    private Harddisk harddisk;

    public Computer() {
        System.out.println("Inside default constructor: Computer");
    }

    public Computer(String name, Harddisk harddisk) {
        this.name = name;
        this.harddisk = harddisk;
        System.out.println("Inside parameterized constructor: Computer");
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        System.out.println("Inside setName: Computer");
        this.name = name;
    }

    public Harddisk getHarddisk() {
        return harddisk;
    }

    public void setHarddisk(Harddisk harddisk) {
        System.out.println("Inside setHarddisk: Computer");
        this.harddisk = harddisk;
    }

    @Override
    public String toString() {
        return "Computer{" +
                "name='" + name + '\'' +
                ", harddisk=" + harddisk +
                '}';
    }
}

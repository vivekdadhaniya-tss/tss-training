package com.tss.springcore.model;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

@Component
public class Harddisk {

    @Value("256")
    private int capacity;

    public Harddisk() {
        System.out.println("Inside default constructor: Harddisk");
    }

    public Harddisk(int capacity) {
        System.out.println("Inside Parameterized constructor: Harddisk");
        this.capacity = capacity;
    }

    public int getCapacity() {
        return capacity;
    }
    public void setCapacity(int capacity) {
        System.out.println("Inside setCapacity: Harddisk");
        this.capacity = capacity;
    }

    @Override
    public String toString() {
        return "Harddisk{" +
                "capacity=" + capacity +
                '}';
    }
}

package com.tss.springcore.config;


import com.tss.springcore.model.Computer;
import com.tss.springcore.model.Harddisk;
import com.tss.springcore.model.Student;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class AppBeanConfig {

    @Bean
    public Harddisk getHarddisk() {
        return new Harddisk(256);
    }

    @Bean
    public Computer getComputer() {
        return new Computer("Apple", getHarddisk());
    }

    @Bean
    public Student getStudent() {
        return new Student();
    }
}

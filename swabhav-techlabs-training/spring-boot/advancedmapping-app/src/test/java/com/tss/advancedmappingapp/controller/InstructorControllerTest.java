package com.tss.advancedmappingapp.controller;

import com.tss.advancedmappingapp.service.InstructorService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.test.web.servlet.MockMvc;
import tools.jackson.databind.ObjectMapper;


@WebMvcTest(InstructorController.class)
class InstructorControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @MockBean
    private InstructorService instructorService;

    @Autowired
    private ObjectMapper objectMapper;

    @Test
    void createInstructor() {
    }

    @Test
    void getInstructorById() {
    }

    @Test
    void getAllInstructors() {
    }

    @Test
    void getCoursesByInstructor() {
    }

    @Test
    void getInstructorStartWithLetter() {
    }
}
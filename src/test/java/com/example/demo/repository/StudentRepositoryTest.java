package com.example.demo.repository;

import com.example.demo.entity.Student;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
class StudentRepositoryTest {

    @Autowired
    private StudentRepository studentRepository;

    @Test
    void testSaveAndFindStudent() {
        Student student = new Student("Test Student", "teststudent@example.com");
        studentRepository.save(student);

        List<Student> students = studentRepository.findAll();
        assertFalse(students.isEmpty());
        assertTrue(students.stream().anyMatch(s -> s.getEmail().equals("teststudent@example.com")));
    }
}

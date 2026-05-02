package com.example.demo.repository;

import com.example.demo.entity.Course;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
class CourseRepositoryTest {

    @Autowired
    private CourseRepository courseRepository;

    @Test
    void testSaveAndFindCourse() {
        Course course = new Course("Test Course", "Description here");
        courseRepository.save(course);

        List<Course> courses = courseRepository.findAll();
        assertFalse(courses.isEmpty());
        assertTrue(courses.stream().anyMatch(c -> c.getTitle().equals("Test Course")));
    }
}

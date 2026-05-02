package com.example.demo.service;

import com.example.demo.entity.Course;
import com.example.demo.repository.CourseRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class CourseServiceTest {

    @Mock
    private CourseRepository courseRepository;

    @InjectMocks
    private CourseService courseService;

    private Course course;

    @BeforeEach
    void setUp() {
        course = new Course("Java 101", "Intro to Java");
        course.setId(1L);
    }

    @Test
    void testSaveCourse() {
        when(courseRepository.save(any(Course.class))).thenReturn(course);
        Course savedCourse = courseService.save(course);
        assertNotNull(savedCourse);
        assertEquals("Java 101", savedCourse.getTitle());
    }

    @Test
    void testFindAllCourses() {
        when(courseRepository.findAll()).thenReturn(Arrays.asList(course));
        List<Course> courses = courseService.findAll();
        assertFalse(courses.isEmpty());
        assertEquals(1, courses.size());
    }

    @Test
    void testFindById() {
        when(courseRepository.findById(1L)).thenReturn(Optional.of(course));
        Optional<Course> foundCourse = courseService.findById(1L);
        assertTrue(foundCourse.isPresent());
        assertEquals("Java 101", foundCourse.get().getTitle());
    }

    @Test
    void testDeleteCourse() {
        doNothing().when(courseRepository).deleteById(1L);
        courseService.deleteById(1L);
        verify(courseRepository, times(1)).deleteById(1L);
    }
}

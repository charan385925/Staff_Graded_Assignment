-- 1. Create Database
CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

-- 2. Create Student Table
CREATE TABLE IF NOT EXISTS student (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- 3. Create Course Table
CREATE TABLE IF NOT EXISTS course (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    description VARCHAR(255)
);

-- 4. Create Join Table (Many-to-Many)
CREATE TABLE IF NOT EXISTS student_course (
    student_id BIGINT,
    course_id BIGINT,
    
    PRIMARY KEY (student_id, course_id),
    
    FOREIGN KEY (student_id) REFERENCES student(id)
        ON DELETE CASCADE,
        
    FOREIGN KEY (course_id) REFERENCES course(id)
        ON DELETE CASCADE
);

-- 5. Insert Students
INSERT IGNORE INTO student (id, name, email) VALUES (1, 'Alice Smith', 'alice@example.com');
INSERT IGNORE INTO student (id, name, email) VALUES (2, 'Bob Johnson', 'bob@example.com');
INSERT IGNORE INTO student (id, name, email) VALUES (3, 'Charlie Brown', 'charlie@example.com');
INSERT IGNORE INTO student (id, name, email) VALUES (4, 'David Lee', 'david@example.com');
INSERT IGNORE INTO student (id, name, email) VALUES (5, 'Emma Davis', 'emma@example.com');
INSERT IGNORE INTO student (id, name, email) VALUES (6, 'Frank Wilson', 'frank@example.com');
INSERT IGNORE INTO student (id, name, email) VALUES (7, 'Grace Taylor', 'grace@example.com');
INSERT IGNORE INTO student (id, name, email) VALUES (8, 'Henry Miller', 'henry@example.com');
INSERT IGNORE INTO student (id, name, email) VALUES (9, 'Ivy Moore', 'ivy@example.com');
INSERT IGNORE INTO student (id, name, email) VALUES (10, 'Jack White', 'jack@example.com');

-- 6. Insert Courses
INSERT IGNORE INTO course (id, title, description) VALUES (1, 'Introduction to Computer Science', 'Learn the basics of programming.');
INSERT IGNORE INTO course (id, title, description) VALUES (2, 'Data Structures', 'Learn about arrays, lists, trees, and graphs.');
INSERT IGNORE INTO course (id, title, description) VALUES (3, 'Algorithms', 'Learn how to solve problems efficiently.');
INSERT IGNORE INTO course (id, title, description) VALUES (4, 'Database Systems', 'Learn about relational databases and SQL.');
INSERT IGNORE INTO course (id, title, description) VALUES (5, 'Web Development', 'Learn HTML, CSS, and JavaScript.');
INSERT IGNORE INTO course (id, title, description) VALUES (6, 'Software Engineering', 'Learn about the software development life cycle.');
INSERT IGNORE INTO course (id, title, description) VALUES (7, 'Operating Systems', 'Learn how operating systems work.');
INSERT IGNORE INTO course (id, title, description) VALUES (8, 'Computer Networks', 'Learn about the internet and networking protocols.');
INSERT IGNORE INTO course (id, title, description) VALUES (9, 'Artificial Intelligence', 'Learn about machine learning and AI.');
INSERT IGNORE INTO course (id, title, description) VALUES (10, 'Machine Learning', 'Learn about deep learning and neural networks.');

-- 7. Insert Relationships
INSERT IGNORE INTO student_course (student_id, course_id) VALUES (1, 1);
INSERT IGNORE INTO student_course (student_id, course_id) VALUES (1, 2);
INSERT IGNORE INTO student_course (student_id, course_id) VALUES (2, 1);
INSERT IGNORE INTO student_course (student_id, course_id) VALUES (3, 3);
INSERT IGNORE INTO student_course (student_id, course_id) VALUES (4, 4);
INSERT IGNORE INTO student_course (student_id, course_id) VALUES (5, 5);
INSERT IGNORE INTO student_course (student_id, course_id) VALUES (6, 6);
INSERT IGNORE INTO student_course (student_id, course_id) VALUES (7, 7);
INSERT IGNORE INTO student_course (student_id, course_id) VALUES (8, 8);
INSERT IGNORE INTO student_course (student_id, course_id) VALUES (9, 9);
INSERT IGNORE INTO student_course (student_id, course_id) VALUES (10, 10);
-- schema.sql : Tələbələrin kurslara qeydiyyatı (MySQL 8)
-- Fayl bir neçə dəfə işlədilə bilsin deyə cədvəllər əvvəlcə silinir
-- (asılı cədvəllər birinci).

SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS course_registration
    CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE course_registration;

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    dept_id     INT          AUTO_INCREMENT PRIMARY KEY,
    dept_name   VARCHAR(60)  NOT NULL UNIQUE,
    building    VARCHAR(30)  NOT NULL
);

CREATE TABLE instructors (
    instructor_id  INT          AUTO_INCREMENT PRIMARY KEY,
    full_name      VARCHAR(80)  NOT NULL,
    email          VARCHAR(100) NOT NULL UNIQUE,
    dept_id        INT          NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE students (
    student_id  VARCHAR(10)  PRIMARY KEY,
    full_name   VARCHAR(80)  NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE student_phones (
    student_id  VARCHAR(10) NOT NULL,
    phone       VARCHAR(20) NOT NULL,
    PRIMARY KEY (student_id, phone),
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);

CREATE TABLE courses (
    course_code    VARCHAR(10)  PRIMARY KEY,
    title          VARCHAR(100) NOT NULL,
    credits        TINYINT      NOT NULL CHECK (credits BETWEEN 1 AND 6),
    dept_id        INT          NOT NULL,
    instructor_id  INT          NOT NULL,
    FOREIGN KEY (dept_id)       REFERENCES departments(dept_id),
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

CREATE TABLE enrollments (
    enrollment_id  INT          AUTO_INCREMENT PRIMARY KEY,
    student_id     VARCHAR(10)  NOT NULL,
    course_code    VARCHAR(10)  NOT NULL,
    semester       VARCHAR(20)  NOT NULL,
    grade          TINYINT      CHECK (grade BETWEEN 0 AND 100),
    CONSTRAINT uq_enrollment UNIQUE (student_id, course_code, semester),
    FOREIGN KEY (student_id)  REFERENCES students(student_id),
    FOREIGN KEY (course_code) REFERENCES courses(course_code)
);

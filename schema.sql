-- Tələbələrin kurslara qeydiyyatı: cədvəllərin yaradılması
-- DBMS: PostgreSQL
SET client_encoding = 'UTF8';

-- Asılı cədvəllər əvvəl silinir, əsas cədvəllər sonra
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    dept_id    INT          PRIMARY KEY,
    dept_name  VARCHAR(100) NOT NULL UNIQUE,
    building   VARCHAR(50)  NOT NULL
);

CREATE TABLE instructors (
    instructor_id  INT          PRIMARY KEY,
    full_name      VARCHAR(100) NOT NULL,
    dept_id        INT          NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments (dept_id)
);

CREATE TABLE students (
    student_id  VARCHAR(10)  PRIMARY KEY,
    full_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(120) NOT NULL UNIQUE
);

-- Bir tələbənin bir neçə nömrəsi ola bilər: hər nömrə ayrıca sətirdir
CREATE TABLE student_phones (
    student_id  VARCHAR(10) NOT NULL,
    phone       VARCHAR(20) NOT NULL,
    PRIMARY KEY (student_id, phone),
    FOREIGN KEY (student_id) REFERENCES students (student_id) ON DELETE CASCADE
);

-- dept_id burada da saxlanılır: kursu başqa fakültənin müəllimi apara bilər,
-- yəni müəllimin fakültəsindən kursun fakültəsini çıxarmaq olmur
CREATE TABLE courses (
    course_code    VARCHAR(10)  PRIMARY KEY,
    title          VARCHAR(120) NOT NULL,
    credits        INT          NOT NULL CHECK (credits BETWEEN 1 AND 6),
    dept_id        INT          NOT NULL,
    instructor_id  INT          NOT NULL,
    FOREIGN KEY (dept_id)       REFERENCES departments (dept_id),
    FOREIGN KEY (instructor_id) REFERENCES instructors (instructor_id)
);

-- Mürəkkəb açar eyni semestrdə eyni kursa ikinci dəfə yazılmağa imkan vermir,
-- amma kursu başqa semestrdə təkrar götürmək olur.
-- grade NULL ola bilər: qiymət hələ yazılmayıb
CREATE TABLE enrollments (
    student_id   VARCHAR(10) NOT NULL,
    course_code  VARCHAR(10) NOT NULL,
    semester     VARCHAR(20) NOT NULL,
    grade        DECIMAL(5,2) CHECK (grade BETWEEN 0 AND 100),
    PRIMARY KEY (student_id, course_code, semester),
    FOREIGN KEY (student_id)  REFERENCES students (student_id),
    FOREIGN KEY (course_code) REFERENCES courses (course_code)
);

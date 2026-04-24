CREATE DATABASE dtb_ss04;
USE dtb_ss04;

CREATE TABLE student (
	student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    birthday DATE DEFAULT (2007-01-01),
    student_email VARCHAR(150) UNIQUE
);

CREATE TABLE teacher (
	teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_name VARCHAR(100) NOT NULL,
    teacher_email VARCHAR(150) UNIQUE
);

CREATE TABLE course (
	course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    course_description TEXT,
    course_quantity INT,
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES teacher(teacher_id)
);

CREATE TABLE enrollment (
	student_id INT,
    course_id INT,
    register_day DATE,
    PRIMARY KEY (student_id, course_id),
	FOREIGN KEY (student_id) REFERENCES student(student_id),
	FOREIGN KEY (course_id) REFERENCES course(course_id)
);

CREATE TABLE score (
	student_id INT,
    course_id INT,
    midterm_score FLOAT CHECK (midterm_score BETWEEN 0 AND 10),
    final_score FLOAT CHECK (final_score BETWEEN 0 AND 10),
    PRIMARY KEY (student_id, course_id),
	FOREIGN KEY (student_id, course_id) REFERENCES enrollment(student_id, course_id)
);

INSERT INTO student
VALUES (NULL, 'Nguyễn Văn A', NULL, 'nguyenvana@gmail.com'), 
(NULL, 'Trần Thị B', NULL, 'tranthib@gmail.com'), 
(NULL, 'Hoàng Minh C', NULL, 'hoangminhc@gmail.com'), 
(NULL, 'Trương Anh D', NULL, 'truonganhd@gmail.com'),
(NULL, 'Mạc E', NULL, 'mace@gmail.com');

INSERT INTO teacher
VALUES (NULL, 'Võ Văn Đ', 'vovanđ@gmail.com'), 
(NULL, 'Lê Thị G', 'lethig@gmail.com'), 
(NULL, 'Triệu Minh H', 'trieuminhh@gmail.com'), 
(NULL, 'Lữ Anh M', 'luanhm@gmail.com'),
(NULL, 'Trịnh Vân N', 'trinhvann@gmail.com');

INSERT INTO course
VALUES (NULL, 'Toán', 'Không', 5, 1), 
(NULL, 'Lí', 'Không', 5, 2), 
(NULL, 'Hóa', 'Không', 5, 3), 
(NULL, 'Văn', 'Không', 5, 4),
(NULL, 'Anh', 'Không', 5, 5);

INSERT INTO enrollment
VALUES (1, 1, '2026-04-01'),
(2, 1, '2026-04-02'),
(3, 2, '2026-04-03'),
(4, 3, '2026-04-04'),
(5, 4, '2026-04-05');

INSERT INTO score
VALUES (1, 1, 8, 9),
(2, 1, 7, 8),
(3, 2, 6, 7),
(4, 3, 9, 9.5),
(5, 4, 5.5, 6);

UPDATE student SET student_email = 'vana_new@example.com' WHERE student_id = 1;

UPDATE course SET course_description = 'Khóa học SQL nâng cao' WHERE course_id = 1;

UPDATE score SET final_score = 9.8 WHERE student_id = 1 AND course_id = 1;

DELETE FROM enrollment WHERE student_id = 3 AND course_id = 2;

DELETE FROM score WHERE student_id = 3 AND course_id = 2;

SELECT * FROM student;

SELECT * FROM teacher;

SELECT * FROM course;

SELECT * FROM enrollment;

SELECT * FROM score;

SET SQL_SAFE_UPDATES = 0;
DELETE FROM teacher;
SET SQL_SAFE_UPDATES = 1;
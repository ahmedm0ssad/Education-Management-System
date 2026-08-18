--SELECT COLUMN_NAME
--FROM INFORMATION_SCHEMA.COLUMNS
--WHERE TABLE_NAME = 'Assasment';

-- Assuming these are your column names for the Course table
--INSERT INTO Course (Course_name, Course_ID, Instrucror)
--VALUES
--('Introduction to Computer Science', 101, 'Dr. Smith'),
--('Calculus I', 102, 'Prof. Johnson'),
--('Chemistry Fundamentals', 103, 'Dr. Brown'),
---- Add more rows as needed
--('Physics for Engineers', 104, 'Prof. White'),
--('Programming in Python', 105, 'Dr. Martinez'),
--('Linear Algebra', 106, 'Prof. Davis'),
---- Add more rows as needed
--('Data Structures and Algorithms', 107, 'Dr. Wilson'),
--('Organic Chemistry', 108, 'Prof. Taylor'),
--('Differential Equations', 109, 'Dr. Anderson'),
---- Add more rows as needed
--('Introduction to Robotics', 110, 'Prof. Miller'),
--('Digital Electronics', 111, 'Dr. Carter'),
--('Artificial Intelligence', 112, 'Prof. Perry'),
---- Add more rows as needed
--('Machine Learning', 113, 'Dr. Fisher'),
--('Introduction to Cybersecurity', 114, 'Prof. Hill'),
--('Software Engineering', 115, 'Dr. Turner'),
---- Add more rows as needed
--('Computer Networks', 116, 'Prof. Cooper'),
--('Bioinformatics', 117, 'Dr. Bennett'),
--('Environmental Science', 118, 'Prof. Coleman'),
---- Add more rows as needed
--('Introduction to Biotechnology', 119, 'Dr. Martin'),
--('Digital Signal Processing', 120, 'Prof. Fletcher'),
--('Operating Systems', 121, 'Dr. Woods'),
---- Add more rows as needed
--('Advanced Mathematics for Engineers', 122, 'Prof. Wagner'),
--('Human-Computer Interaction', 123, 'Dr. Hudson'),
--('Introduction to Nanotechnology', 124, 'Prof. Reed'),
---- Add more rows as needed
--('Renewable Energy Technologies', 125, 'Dr. Graham'),
--('Database Systems', 126, 'Prof. Harrison'),
--('Communication Skills', 127, 'Dr. Fletcher'),
---- Add more rows as needed
--('Entrepreneurship and Innovation', 128, 'Prof. Woods'),
--('Ethics in Technology', 129, 'Dr. Bennett'),
--('Project Management', 130, 'Prof. Hudson');

-- Assuming these are your column names for the Assasment table

INSERT INTO Assasment (Assasment_ID, Discription, Assignment, Test, Quiz)
VALUES

-- Add more rows as needed
(4, 'Physics Project', 'Assignment 4', 'Midterm Exam1', 'Quiz 4'),
(5, 'Programming Assignment', 'Assignment 5', 'Final Exam1', 'Quiz 5'),
(6, 'Linear Algebra Quiz', 'Assignment 6', 'Lab Exam1', 'Quiz 6'),
-- Add more rows as needed
(7, 'Data Structures Project', 'Assignment 7', 'Midterm Exam2', 'Quiz 7'),
(8, 'Organic Chemistry Test', 'Assignment 8', 'Final Exam2', 'Quiz 8'),
(9, 'Differential Equations Assignment', 'Assignment 9', 'Lab Exam2', 'Quiz 9'),
-- Add more rows as needed
(10, 'Robotics Presentation', 'Assignment 10', 'Midterm Exam3', 'Quiz 10'),
(11, 'Digital Electronics Assignment', 'Assignment 11', 'Final Exam3', 'Quiz 11'),
(12, 'Artificial Intelligence Project', 'Assignment 12', 'Lab Exam3', 'Quiz 12'),
-- Add more rows as needed
(13, 'Machine Learning Assignment', 'Assignment 13', 'Midterm Exam4', 'Quiz 13'),
(14, 'Cybersecurity Test', 'Assignment 14', 'Final Exam4', 'Quiz 14'),
(15, 'Software Engineering Project', 'Assignment 15', 'Lab Exam4', 'Quiz 15'),
-- Add more rows as needed
(16, 'Computer Networks Assignment', 'Assignment 16', 'Midterm Exam5', 'Quiz 16'),
(17, 'Bioinformatics Quiz', 'Assignment 17', 'Final Exam5', 'Quiz 17'),
(18, 'Environmental Science Assignment', 'Assignment 18', 'Lab Exam5', 'Quiz 18'),

(19, 'Biotechnology Presentation', 'Assignment 19', 'Midterm Exam6', 'Quiz 19'),
(20, 'Digital Signal Processing Project', 'Assignment 20', 'Final Exam6', 'Quiz 20')
,
(21, 'Operating Systems Assignment', 'Assignment 21', 'Lab Exam6', 'Quiz 21'),
(22, 'Mathematics for Engineers Quiz', 'Assignment 22', 'Midterm Exam10', 'Quiz 22'),
(23, 'Human-Computer Interaction Project', 'Assignment 23', 'Final Exam10', 'Quiz 23'),

(24, 'Nanotechnology Assignment', 'Assignment 24', 'Lab Exam7', 'Quiz 24'),
(25, 'Renewable Energy Test', 'Assignment 25', 'Midterm Exam7', 'Quiz 25'),
(26, 'Database Systems Project', 'Assignment 26', 'Final Exam7', 'Quiz 26'),

(27, 'Communication Skills Presentation', 'Assignment 27', 'Lab Exam8', 'Quiz 27'),
(28, 'Entrepreneurship and Innovation Assignment', 'Assignment 28', 'Midterm Exam8', 'Quiz 28'),
(29, 'Ethics in Technology Quiz', 'Assignment 29', 'Final Exam8', 'Quiz 29'),

(30, 'Project Management Project', 'Assignment 30', 'Lab Exam9', 'Quiz 30');

--SELECT CONSTRAINT_NAME, COLUMN_NAME
--FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
--WHERE TABLE_NAME = 'Assasment';

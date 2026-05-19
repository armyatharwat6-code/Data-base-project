CREATE DATABASE Student_management_project;

USE Student_management_project;

CREATE TABLE DEPARTMENT (
    Dept_ID   INT          PRIMARY KEY,
    Dept_Name VARCHAR(100) NOT NULL,
    Office    VARCHAR(50),
    Phone     VARCHAR(20)
);

--  FACULTY
CREATE TABLE FACULTY (
    FID     INT         PRIMARY KEY,
    Fname   VARCHAR(50) NOT NULL,
    Lname   VARCHAR(50) NOT NULL,
    Email   VARCHAR(100),
    Phone   VARCHAR(20),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT(Dept_ID)
);

--  STUDENT
CREATE TABLE STUDENT (
    SID         INT          PRIMARY KEY,
    Fname       VARCHAR(50)  NOT NULL,
    Minit       CHAR(1),
    Lname       VARCHAR(50)  NOT NULL,
    Bdate       DATE,
    Address     VARCHAR(200),
    Email       VARCHAR(100),
    Phone       VARCHAR(20),
    Major       VARCHAR(50),
    Dept_ID     INT,
    FID_Advisor INT,
    FOREIGN KEY (Dept_ID)     REFERENCES DEPARTMENT(Dept_ID),
    FOREIGN KEY (FID_Advisor) REFERENCES FACULTY(FID)
);

--  COURSE
CREATE TABLE COURSE (
    Course_ID   INT          PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Credits     INT,
    Dept_ID     INT,
    FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT(Dept_ID)
);

--  ENROLLS_IN  
CREATE TABLE ENROLLS_IN (
    SID       INT,
    Course_ID INT,
    PRIMARY KEY (SID, Course_ID),
    FOREIGN KEY (SID)       REFERENCES STUDENT(SID),
    FOREIGN KEY (Course_ID) REFERENCES COURSE(Course_ID)
);



--  STUDENT_ADVISOR
CREATE TABLE STUDENT_ADVISOR (
    SID        INT,
    FID        INT,
    Start_Date DATE,
    End_Date   DATE,
    Note       TEXT,
    PRIMARY KEY (SID, FID),
    FOREIGN KEY (SID) REFERENCES STUDENT(SID),
    FOREIGN KEY (FID) REFERENCES FACULTY(FID)
);

--  PAYMENT
CREATE TABLE PAYMENT (
    Payment_ID INT            PRIMARY KEY,
    Amount     DECIMAL(10,2)  NOT NULL,
    Pay_Date   DATE,
    Method     VARCHAR(50),
    SID        INT,
    FOREIGN KEY (SID) REFERENCES STUDENT(SID)
);

--  SCHOLARSHIP
CREATE TABLE SCHOLARSHIP (
    Scholarship_ID   INT            PRIMARY KEY,
    Scholarship_Name VARCHAR(100)   NOT NULL,
    Amount           DECIMAL(10,2)  NOT NULL,
    Description      VARCHAR(255),
    SID              INT,
    FOREIGN KEY (SID) REFERENCES STUDENT(SID)
);



-- DEPARTMENT
INSERT INTO DEPARTMENT VALUES
(1, 'Computer Science', 'Building A', '010111'),
(2, 'Mathematics',      'Building B', '010222'),
(3, 'Physics',          'Building A', '010333'),
(4, 'Engineering',      'Building C', '010444'),
(5, 'Arts',             'Building D', '010555')

-- FACULTY
INSERT INTO FACULTY VALUES 
(101, 'Ahmed',   'Ali',    'ahmed@univ.edu', '0111', 1),
(102, 'Sara',    'Salem',  'sara@univ.edu',  '0112', 1),
(103, 'Mohamed', 'Hassan', 'mo@univ.edu',    '0113', 2),
(104, 'Mona',    'Zaki',   'mona@univ.edu',  '0114', 4),
(105, 'Ibrahim', 'Eissa',  'ib@univ.edu',    '0115', 3)

-- STUDENT
INSERT INTO STUDENT VALUES 
 (201, 'Nasser', 'M', 'Samy',  '2004-05-10', 'Cairo',    'nasser@mail.com', '0121', 'CS',      1, 101),
 (202, 'Laila',  'A', 'Kamal', '2005-01-20', 'Giza',     'laila@mail.com',  '0122', 'Math',    2, 103),
 (203, 'Omar',   'K', 'Taha',  '2003-11-15', 'Alex',     'omar@mail.com',   '0123', 'CS',      1, 102),
 (204, 'Hoda',   'S', 'Fahmy', '2004-08-30', 'Mansoura', 'hoda@mail.com',   '0124', 'Physics', 3, 105),
 (205, 'Ziad',   'E', 'Nabil', '2005-03-12', 'Cairo',    'ziad@mail.com',   '0125', 'Eng',     4, 104)

-- COURSE
INSERT INTO COURSE VALUES
(301, 'Database Systems', 3, 1),
(302, 'Data Structures',  3, 1),
(303, 'Calculus I',       4, 2),
(304, 'Quantum Physics',  3, 3),
(305, 'Thermodynamics',   3, 4)

-- ENROLLS_IN
INSERT INTO ENROLLS_IN VALUES
(201, 301),
(201, 302),
(202, 303),
(203, 301),
(205, 305)


-- STUDENT_ADVISOR
INSERT INTO STUDENT_ADVISOR VALUES
(201, 101, '2025-09-01', '2026-06-30', 'Academic guidance'),
(202, 103, '2025-09-01', '2026-06-30', 'Research mentor'),
(203, 102, '2025-10-01', '2026-07-30', 'Initial advisor'),
(204, 105, '2025-09-15', '2026-06-15', 'Thesis advisor'),
(205, 104, '2025-09-01', '2026-06-30', 'Project supervisor')

-- PAYMENT
INSERT INTO PAYMENT VALUES
(501, 1500.00, '2026-01-10', 'Visa',          201),
(502, 2000.00, '2026-01-12', 'Cash',          202),
(503, 1500.00, '2026-01-15', 'Visa',          203),
(504, 1800.00, '2026-01-20', 'Bank Transfer', 204),
(505, 2200.00, '2026-01-25', 'Visa',          205)

-- SCHOLARSHIP
INSERT INTO SCHOLARSHIP VALUES
(1, 'Excellence Award', 5000.00,  'Top students',  201),
(2, 'Sports Grant',     3000.00,  'Athletes',      203),
(3, 'Research Fund',    4000.00,  'Lab assistants',204),
(4, 'Needs Based',      2500.00,  'Financial aid', 202),
(5, 'Full Ride',       10000.00,  'International', 205)


SELECT * FROM DEPARTMENT;
SELECT * FROM FACULTY;
SELECT * FROM STUDENT;
SELECT * FROM COURSE;
SELECT * FROM ENROLLS_IN;
SELECT * FROM STUDENT_ADVISOR;
SELECT * FROM PAYMENT;
SELECT * FROM SCHOLARSHIP;



SELECT S.SID,
       S.Fname + ' ' + S.Lname AS Student_Name,
       S.Major,
       D.Dept_Name,
       F.Fname + ' ' + F.Lname AS Advisor_Name
FROM STUDENT S, DEPARTMENT D, FACULTY F
WHERE S.Dept_ID = D.Dept_ID
AND   S.FID_Advisor = F.FID;


CREATE VIEW total_courses_per_department AS
SELECT D.Dept_Name,
       COUNT(C.Course_ID) AS Total_Courses,
       SUM(C.Credits)     AS Total_Credits
FROM DEPARTMENT D
JOIN COURSE C ON D.Dept_ID = C.Dept_ID
GROUP BY D.Dept_Name;


SELECT * FROM total_courses_per_department;
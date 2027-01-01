```sql
-- ==========================================
-- 1. Create Students Table
-- ==========================================

CREATE TABLE Students
(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE
);


-- ==========================================
-- 2. Create Courses Table
-- ==========================================

CREATE TABLE Courses
(
    CourseID INT,
    CourseName VARCHAR(100) NOT NULL,
    Description VARCHAR(200) NULL,

    PRIMARY KEY (CourseID)
);


-- ==========================================
-- 3. Create Enrollments Table
-- ==========================================

-- Method 1:
-- Defining Primary Key and Foreign Keys at Column-level.
-- This method performs the same function as Method 2,
-- but without explicitly naming the Foreign Key Constraints.

-- CREATE TABLE Enrollments
-- (
--     EnrollmentID INT PRIMARY KEY,
--     StudentID INT FOREIGN KEY REFERENCES Students(StudentID),
--     CourseID INT FOREIGN KEY REFERENCES Courses(CourseID),
--     EnrollmentDate DATE NOT NULL
-- );


-- Method 2:
-- Defining Primary Key and Foreign Keys at Table-level.
-- This method performs the same function as Method 1,
-- but allows us to explicitly name the Constraints.

CREATE TABLE Enrollments
(
    EnrollmentID INT,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE NOT NULL,

    PRIMARY KEY (EnrollmentID),

    CONSTRAINT FK_StudentID
    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),

    CONSTRAINT FK_CourseID
    FOREIGN KEY (CourseID)
    REFERENCES Courses(CourseID)
);


-- ==========================================
-- 4. Add UNIQUE Constraint to Enrollments
-- ==========================================

-- The combination of StudentID and CourseID
-- must be unique to allow a Composite Foreign Key
-- to reference these two columns.

ALTER TABLE Enrollments
ADD CONSTRAINT UQ_Enrollments_Student_Course
UNIQUE (StudentID, CourseID);


-- ==========================================
-- 5. Create Certificates Table
-- ==========================================

-- Using a Composite Foreign Key to reference
-- StudentID and CourseID together in Enrollments.

CREATE TABLE Certificates
(
    CertificateID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    IssueDate DATE NOT NULL,

    CONSTRAINT FK_Certificates_Enrollments
    FOREIGN KEY (StudentID, CourseID)
    REFERENCES Enrollments(StudentID, CourseID)
);

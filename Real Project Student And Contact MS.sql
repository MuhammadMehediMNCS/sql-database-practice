
-- Mentor - Md. Rakibul Islam.
-- Organizer - ICT BD (Israfeel Masum)


-- Project 01- Contact Management System
-- Create Database
CREATE DATABASE ContactManagementSystem;
GO

USE ContactManagementSystem;
GO

-- 1. Contact Categories Table
CREATE TABLE ContactCategories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(50) NOT NULL UNIQUE, -- Family, Frind, uncle, col, classmate, .....
    [Description] NVARCHAR(255),
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    IsActive BIT DEFAULT 1 -- 1= TRUE 0= FALSE
);

-- 2. Contact Groups Table
CREATE TABLE ContactGroups (
    GroupID INT IDENTITY(1,1) PRIMARY KEY,
    GroupName NVARCHAR(100) NOT NULL,
    Description NVARCHAR(255),
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    CreatedBy INT,
    IsActive BIT DEFAULT 1
);

-- 3. Main Contacts Table
CREATE TABLE Contacts (
    ContactID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50),
    MiddleName NVARCHAR(50),
    DisplayName NVARCHAR(150),
    CompanyName NVARCHAR(100),
    JobTitle NVARCHAR(100),
    Department NVARCHAR(100),
    CategoryID INT,
    DateOfBirth DATE,
    Gender CHAR(1) CHECK (Gender IN ('M', 'F', 'O')),
    MaritalStatus NVARCHAR(20),
    Nationality NVARCHAR(50),
    Language NVARCHAR(50),
    ProfilePicture NVARCHAR(255),
    Notes NVARCHAR(MAX),
    IsActive BIT DEFAULT 1,
    IsFavorite BIT DEFAULT 0,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    ModifiedDate DATETIME2 DEFAULT GETDATE(),
    CreatedBy INT,
    ModifiedBy INT,
    FOREIGN KEY (CategoryID) REFERENCES ContactCategories(CategoryID)
);

-- 4. Phone Numbers Table
CREATE TABLE PhoneNumbers (
    PhoneID INT IDENTITY(1,1) PRIMARY KEY,
    ContactID INT NOT NULL,
    PhoneType NVARCHAR(20) NOT NULL, -- 'Mobile', 'Home', 'Work', 'Fax', 'Other'
    PhoneNumber NVARCHAR(20) NOT NULL,
    CountryCode NVARCHAR(5),
    Extension NVARCHAR(10),
    IsPrimary BIT DEFAULT 0,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (ContactID) REFERENCES Contacts(ContactID) 
);

-- 5. Email Addresses Table
CREATE TABLE EmailAddresses (
    EmailID INT IDENTITY(1,1) PRIMARY KEY,
    ContactID INT NOT NULL,
    EmailType NVARCHAR(20) NOT NULL, -- 'Personal', 'Work', 'Other'
    EmailAddress NVARCHAR(255) NOT NULL,
    IsPrimary BIT DEFAULT 0,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (ContactID) REFERENCES Contacts(ContactID)
);

-- 6. Addresses Table
CREATE TABLE Addresses (
    AddressID INT IDENTITY(1,1) PRIMARY KEY,
    ContactID INT NOT NULL,
    AddressType NVARCHAR(20) NOT NULL, -- 'Home', 'Work', 'Billing', 'Shipping', 'Other'
    Street1 NVARCHAR(255),
    Street2 NVARCHAR(255),
    City NVARCHAR(100),
    State NVARCHAR(100),
    PostalCode NVARCHAR(20),
    Country NVARCHAR(100),
    IsPrimary BIT DEFAULT 0,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (ContactID) REFERENCES Contacts(ContactID) ON DELETE CASCADE
);

-- 7. Social Media Links Table
CREATE TABLE SocialMediaLinks (
    SocialID INT IDENTITY(1,1) PRIMARY KEY,
    ContactID INT NOT NULL,
    Platform NVARCHAR(50) NOT NULL, -- 'Facebook', 'LinkedIn', 'Twitter', 'Instagram', etc.
    ProfileURL NVARCHAR(255),
    Username NVARCHAR(100),
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (ContactID) REFERENCES Contacts(ContactID) ON DELETE CASCADE
);

-- 8. Contact Group Members (Many-to-Many relationship)
CREATE TABLE ContactGroupMembers (
    MemberID INT IDENTITY(1,1) PRIMARY KEY,
    ContactID INT NOT NULL,
    GroupID INT NOT NULL,
    AddedDate DATETIME2 DEFAULT GETDATE(),
    AddedBy INT,
    IsActive BIT DEFAULT 1,
    FOREIGN KEY (ContactID) REFERENCES Contacts(ContactID) ON DELETE CASCADE,
    FOREIGN KEY (GroupID) REFERENCES ContactGroups(GroupID) ON DELETE CASCADE,
    UNIQUE(ContactID, GroupID)
);

-- 9. Contact Interactions/Communications Log
CREATE TABLE ContactInteractions (
    InteractionID INT IDENTITY(1,1) PRIMARY KEY,
    ContactID INT NOT NULL,
    InteractionType NVARCHAR(50) NOT NULL, -- 'Call', 'Email', 'Meeting', 'SMS', 'Other'
    Subject NVARCHAR(255),
    Description NVARCHAR(MAX),
    InteractionDate DATETIME2 NOT NULL,
    Duration INT, -- in minutes
    Location NVARCHAR(255),
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    CreatedBy INT,
    FOREIGN KEY (ContactID) REFERENCES Contacts(ContactID) ON DELETE CASCADE
);

-- 10. Contact Tasks/Reminders
CREATE TABLE ContactTasks (
    TaskID INT IDENTITY(1,1) PRIMARY KEY,
    ContactID INT NOT NULL,
    TaskTitle NVARCHAR(255) NOT NULL,
    TaskDescription NVARCHAR(MAX),
    TaskType NVARCHAR(50), -- 'Call', 'Email', 'Meeting', 'Follow-up', 'Other'
    Priority NVARCHAR(20) DEFAULT 'Medium', -- 'High', 'Medium', 'Low'
    Status NVARCHAR(20) DEFAULT 'Pending', -- 'Pending', 'In Progress', 'Completed', 'Cancelled'
    DueDate DATETIME2,
    CompletedDate DATETIME2,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    CreatedBy INT,
    ModifiedDate DATETIME2 DEFAULT GETDATE(),
    ModifiedBy INT,
    FOREIGN KEY (ContactID) REFERENCES Contacts(ContactID) ON DELETE CASCADE
);

-- 11. Contact Documents/Files
CREATE TABLE ContactDocuments (
    DocumentID INT IDENTITY(1,1) PRIMARY KEY,
    ContactID INT NOT NULL,
    DocumentName NVARCHAR(255) NOT NULL,
    DocumentType NVARCHAR(50), -- 'Contract', 'Resume', 'Photo', 'Other'
    FilePath NVARCHAR(500),
    FileSize BIGINT,
    MimeType NVARCHAR(100),
    UploadedDate DATETIME2 DEFAULT GETDATE(),
    UploadedBy INT,
    IsActive BIT DEFAULT 1,
    FOREIGN KEY (ContactID) REFERENCES Contacts(ContactID) ON DELETE CASCADE
);


-- 12. Users Table (for system users)
CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(50) NOT NULL UNIQUE,
    Email NVARCHAR(255) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(255) NOT NULL,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Role NVARCHAR(50) DEFAULT 'User', -- 'Admin', 'Manager', 'User'
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    LastLoginDate DATETIME2
);

-- Create Indexes for better performance
CREATE INDEX IX_Contacts_FirstName ON Contacts(FirstName);
CREATE INDEX IX_Contacts_LastName ON Contacts(LastName);
CREATE INDEX IX_Contacts_CompanyName ON Contacts(CompanyName);
CREATE INDEX IX_Contacts_CategoryID ON Contacts(CategoryID);
CREATE INDEX IX_PhoneNumbers_ContactID ON PhoneNumbers(ContactID);
CREATE INDEX IX_EmailAddresses_ContactID ON EmailAddresses(ContactID);
CREATE INDEX IX_EmailAddresses_EmailAddress ON EmailAddresses(EmailAddress);
CREATE INDEX IX_Addresses_ContactID ON Addresses(ContactID);
CREATE INDEX IX_ContactInteractions_ContactID ON ContactInteractions(ContactID);
CREATE INDEX IX_ContactInteractions_InteractionDate ON ContactInteractions(InteractionDate);
CREATE INDEX IX_ContactTasks_ContactID ON ContactTasks(ContactID);
CREATE INDEX IX_ContactTasks_DueDate ON ContactTasks(DueDate);

-- Insert Sample Data

-- Sample Categories
INSERT INTO ContactCategories (CategoryName, Description) VALUES
('Family', 'Family members and relatives'),
('Friends', 'Personal friends'),
('Business', 'Business contacts and colleagues'),
('Clients', 'Business clients and customers'),
('Vendors', 'Suppliers and service providers'),
('Medical', 'Doctors, hospitals, medical professionals'),
('Emergency', 'Emergency contacts');

-- Sample Groups
INSERT INTO ContactGroups (GroupName, Description) VALUES
('VIP Clients', 'Most important business clients'),
('Marketing Team', 'Marketing department colleagues'),
('Family Circle', 'Close family members'),
('College Friends', 'Friends from college'),
('Local Vendors', 'Local service providers');

-- Sample Users
INSERT INTO Users (Username, Email, PasswordHash, FirstName, LastName, Role) VALUES
('admin', 'admin@company.com', 'hashed_password_here', 'System', 'Administrator', 'Admin'),
('manager1', 'manager@company.com', 'hashed_password_here', 'John', 'Manager', 'Manager'),
('user1', 'user1@company.com', 'hashed_password_here', 'Jane', 'User', 'User');

-- Sample Contacts
INSERT INTO Contacts (FirstName, LastName, CompanyName, JobTitle, CategoryID, CreatedBy) VALUES
('Rahul', 'Ahmed', 'Tech Solutions Ltd', 'Software Engineer', 3, 1),
('Fatima', 'Khan', 'Digital Marketing Inc', 'Marketing Manager', 4, 1),
('Mohammad', 'Rahman', NULL, NULL, 1, 1),
('Sadia', 'Begum', 'Healthcare Center', 'Doctor', 6, 1);

-- Sample Phone Numbers
INSERT INTO PhoneNumbers (ContactID, PhoneType, PhoneNumber, IsPrimary) VALUES
(1, 'Mobile', '+8801712345678', 1),
(1, 'Work', '+88029876543', 0),
(2, 'Mobile', '+8801987654321', 1),
(3, 'Home', '+88025551234', 1),
(4, 'Work', '+88029998877', 1);

-- Sample Email Addresses
INSERT INTO EmailAddresses (ContactID, EmailType, EmailAddress, IsPrimary) VALUES
(1, 'Work', 'rahul@techsolutions.com', 1),
(1, 'Personal', 'rahul.ahmed@gmail.com', 0),
(2, 'Work', 'fatima@digitalmarketing.com', 1),
(3, 'Personal', 'mohammad.rahman@yahoo.com', 1),
(4, 'Work', 'dr.sadia@healthcare.com', 1);
 select * 
-- Sample Addresses
INSERT INTO Addresses (ContactID, AddressType, Street1, City, State, Country, IsPrimary) VALUES
(1, 'Work', '123 Tech Park', 'Dhaka', 'Dhaka Division', 'Bangladesh', 1),
(2, 'Work', '456 Business District', 'Chittagong', 'Chittagong Division', 'Bangladesh', 1),
(3, 'Home', '789 Residential Area', 'Sylhet', 'Sylhet Division', 'Bangladesh', 1);

-- Create Views for easier data retrieval

-- Complete Contact Information View
CREATE VIEW vw_ContactDetails AS
SELECT 
    c.ContactID,
    c.FirstName,
    c.LastName,
    c.DisplayName,
    c.CompanyName,
    c.JobTitle,
    cc.CategoryName,
    c.IsActive,
    c.IsFavorite,
    c.CreatedDate
FROM Contacts c
LEFT JOIN ContactCategories cc ON c.CategoryID = cc.CategoryID;

-- Contact with Primary Phone and Email View
CREATE VIEW vw_ContactSummary AS
SELECT 
    c.ContactID,
    c.FirstName + ' ' + ISNULL(c.LastName, '') AS FullName,
    c.CompanyName,
    c.JobTitle,
    p.PhoneNumber AS PrimaryPhone,
    e.EmailAddress AS PrimaryEmail,
    cc.CategoryName
FROM Contacts c
LEFT JOIN ContactCategories cc ON c.CategoryID = cc.CategoryID
LEFT JOIN PhoneNumbers p ON c.ContactID = p.ContactID AND p.IsPrimary = 1
LEFT JOIN EmailAddresses e ON c.ContactID = e.ContactID AND e.IsPrimary = 1
WHERE c.IsActive = 1;

-- Stored Procedures

-- Procedure to get complete contact information
CREATE PROCEDURE sp_GetContactDetails
    @ContactID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Basic Contact Info
    SELECT * FROM Contacts WHERE ContactID = @ContactID;
    
    -- Phone Numbers
    SELECT * FROM PhoneNumbers WHERE ContactID = @ContactID AND IsActive = 1;
    
    -- Email Addresses
    SELECT * FROM EmailAddresses WHERE ContactID = @ContactID AND IsActive = 1;
    
    -- Addresses
    SELECT * FROM Addresses WHERE ContactID = @ContactID AND IsActive = 1;
    
    -- Social Media
    SELECT * FROM SocialMediaLinks WHERE ContactID = @ContactID AND IsActive = 1;
    
    -- Recent Interactions (Last 10)
    SELECT TOP 10 * FROM ContactInteractions 
    WHERE ContactID = @ContactID 
    ORDER BY InteractionDate DESC;  -- z-a  a-z
    
    -- Pending Tasks
    SELECT * FROM ContactTasks 
    WHERE ContactID = @ContactID AND Status = 'Pending'
    ORDER BY DueDate;
END;

-- Procedure to search contacts
CREATE PROCEDURE sp_SearchContacts
    @SearchTerm NVARCHAR(255) = '',
    @CategoryID INT = NULL,
    @GroupID INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT DISTINCT
        c.ContactID,
        c.FirstName,
        c.LastName,
        c.FirstName + ' ' + ISNULL(c.LastName, '') AS FullName,
        c.CompanyName,
        c.JobTitle,
        cc.CategoryName,
        p.PhoneNumber,
        e.EmailAddress
    FROM Contacts c
    LEFT JOIN ContactCategories cc ON c.CategoryID = cc.CategoryID
    LEFT JOIN ContactGroupMembers cgm ON c.ContactID = cgm.ContactID
    LEFT JOIN PhoneNumbers p ON c.ContactID = p.ContactID AND p.IsPrimary = 1
    LEFT JOIN EmailAddresses e ON c.ContactID = e.ContactID AND e.IsPrimary = 1
    WHERE c.IsActive = 1
        AND (@SearchTerm = '' OR 
             c.FirstName LIKE '%' + @SearchTerm + '%' OR
             c.LastName LIKE '%' + @SearchTerm + '%' OR
             c.CompanyName LIKE '%' + @SearchTerm + '%' OR
             p.PhoneNumber LIKE '%' + @SearchTerm + '%' OR
             e.EmailAddress LIKE '%' + @SearchTerm + '%')
        AND (@CategoryID IS NULL OR c.CategoryID = @CategoryID)
        AND (@GroupID IS NULL OR cgm.GroupID = @GroupID)
    ORDER BY c.FirstName, c.LastName;
END;








    --Project 02

    -- Student Management System Database for SQL Server
-- Comprehensive Educational Institution Management

-- Create Database
CREATE DATABASE StudentManagementSystem;
GO

USE StudentManagementSystem;
GO

-- 1. Academic Years Table
CREATE TABLE AcademicYears (
    YearID INT IDENTITY(1,1) PRIMARY KEY,
    YearName NVARCHAR(50) NOT NULL UNIQUE, -- '2024-2025'
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

-- 2. Faculties/Schools Table
CREATE TABLE Faculties (
    FacultyID INT IDENTITY(1,1) PRIMARY KEY,
    FacultyName NVARCHAR(100) NOT NULL,
    FacultyCode NVARCHAR(10) NOT NULL UNIQUE,
    DeanName NVARCHAR(100),
    Description NVARCHAR(500),
    EstablishedYear INT,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

-- 3. Departments Table
CREATE TABLE Departments (
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName NVARCHAR(100) NOT NULL,
    DepartmentCode NVARCHAR(10) NOT NULL UNIQUE,
    FacultyID INT NOT NULL,
    HeadOfDepartment NVARCHAR(100),
    Description NVARCHAR(500),
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (FacultyID) REFERENCES Faculties(FacultyID)
);

-- 4. Programs/Degrees Table
CREATE TABLE Programs (
    ProgramID INT IDENTITY(1,1) PRIMARY KEY,
    ProgramName NVARCHAR(100) NOT NULL,
    ProgramCode NVARCHAR(20) NOT NULL UNIQUE,
    DepartmentID INT NOT NULL,
    ProgramType NVARCHAR(50) NOT NULL, -- 'Bachelor', 'Master', 'PhD', 'Diploma'
    Duration INT NOT NULL, -- in semesters
    CreditRequired INT NOT NULL,
    Description NVARCHAR(500),
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- 5. Semesters Table
CREATE TABLE Semesters (
    SemesterID INT IDENTITY(1,1) PRIMARY KEY,
    SemesterName NVARCHAR(50) NOT NULL, -- 'Spring 2024', 'Fall 2024'
    SemesterCode NVARCHAR(20) NOT NULL,
    YearID INT NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    RegistrationStartDate DATE,
    RegistrationEndDate DATE,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (YearID) REFERENCES AcademicYears(YearID)
);

-- 6. Courses Table
CREATE TABLE Courses (
    CourseID INT IDENTITY(1,1) PRIMARY KEY,
    CourseCode NVARCHAR(20) NOT NULL UNIQUE,
    CourseName NVARCHAR(150) NOT NULL,
    DepartmentID INT NOT NULL,
    CreditHours INT NOT NULL,
    CourseType NVARCHAR(50), -- 'Core', 'Elective', 'Major', 'Minor'
    Prerequisites NVARCHAR(200),
    Description NVARCHAR(1000),
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- 7. Students Table
CREATE TABLE Students (
    StudentID INT IDENTITY(1,1) PRIMARY KEY,
    StudentNumber NVARCHAR(20) NOT NULL UNIQUE,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    MiddleName NVARCHAR(50),
    DateOfBirth DATE NOT NULL,
    Gender CHAR(1) CHECK (Gender IN ('M', 'F', 'O')),
    BloodGroup NVARCHAR(5),
    Religion NVARCHAR(50),
    Nationality NVARCHAR(50),
    NationalID NVARCHAR(20),
    PassportNumber NVARCHAR(20),
    FatherName NVARCHAR(100),
    MotherName NVARCHAR(100),
    GuardianName NVARCHAR(100),
    GuardianRelation NVARCHAR(50),
    EmergencyContact NVARCHAR(20),
    ProgramID INT NOT NULL,
    AdmissionDate DATE NOT NULL,
    AdmissionYear INT NOT NULL,
    StudentStatus NVARCHAR(20) DEFAULT 'Active', -- 'Active', 'Graduated', 'Dropped', 'Suspended'
    ProfilePicture NVARCHAR(255),
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    ModifiedDate DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (ProgramID) REFERENCES Programs(ProgramID)
);

-- 8. Student Contact Information
CREATE TABLE StudentContacts (
    ContactID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT NOT NULL,
    ContactType NVARCHAR(20) NOT NULL, -- 'Phone', 'Email', 'Address'
    ContactValue NVARCHAR(255) NOT NULL,
    IsPrimary BIT DEFAULT 0,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID) ON DELETE CASCADE
);

-- 9. Student Addresses
CREATE TABLE StudentAddresses (
    AddressID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT NOT NULL,
    AddressType NVARCHAR(20) NOT NULL, -- 'Present', 'Permanent', 'Guardian'
    Street NVARCHAR(255),
    City NVARCHAR(100),
    District NVARCHAR(100),
    PostalCode NVARCHAR(20),
    Country NVARCHAR(100),
    IsPrimary BIT DEFAULT 0,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID) ON DELETE CASCADE
);

-- 10. Teachers/Faculty Table
CREATE TABLE Teachers (
    TeacherID INT IDENTITY(1,1) PRIMARY KEY,
    TeacherCode NVARCHAR(20) NOT NULL UNIQUE,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) UNIQUE,
    Phone NVARCHAR(20),
    DepartmentID INT NOT NULL,
    Designation NVARCHAR(50), -- 'Professor', 'Associate Professor', 'Assistant Professor', 'Lecturer'
    Qualification NVARCHAR(200),
    Specialization NVARCHAR(200),
    ExperienceYears INT,
    JoiningDate DATE,
    Salary DECIMAL(10,2),
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- 11. Course Sections Table
CREATE TABLE CourseSections (
    SectionID INT IDENTITY(1,1) PRIMARY KEY,
    CourseID INT NOT NULL,
    SemesterID INT NOT NULL,
    SectionName NVARCHAR(10) NOT NULL, -- 'A', 'B', 'C'
    TeacherID INT NOT NULL,
    MaxStudents INT DEFAULT 40,
    EnrolledStudents INT DEFAULT 0,
    ClassRoom NVARCHAR(50),
    ClassTime NVARCHAR(100), -- 'Sunday 9:00-10:30, Tuesday 9:00-10:30'
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    FOREIGN KEY (SemesterID) REFERENCES Semesters(SemesterID),
    FOREIGN KEY (TeacherID) REFERENCES Teachers(TeacherID),
    UNIQUE(CourseID, SemesterID, SectionName)
);

-- 12. Student Enrollments Table
CREATE TABLE StudentEnrollments (
    EnrollmentID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT NOT NULL,
    SectionID INT NOT NULL,
    SemesterID INT NOT NULL,
    EnrollmentDate DATE DEFAULT GETDATE(),
    EnrollmentStatus NVARCHAR(20) DEFAULT 'Enrolled', -- 'Enrolled', 'Dropped', 'Completed'
    Grade NVARCHAR(5), -- 'A+', 'A', 'B+', 'B', 'C+', 'C', 'D', 'F'
    GradePoint DECIMAL(3,2), -- 4.00, 3.75, etc.
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (SectionID) REFERENCES CourseSections(SectionID),
    FOREIGN KEY (SemesterID) REFERENCES Semesters(SemesterID),
    UNIQUE(StudentID, SectionID, SemesterID)
);

-- 13. Attendance Table
CREATE TABLE Attendance (
    AttendanceID INT IDENTITY(1,1) PRIMARY KEY,
    EnrollmentID INT NOT NULL,
    AttendanceDate DATE NOT NULL,
    Status NVARCHAR(10) NOT NULL, -- 'Present', 'Absent', 'Late', 'Excused'
    ClassType NVARCHAR(20) DEFAULT 'Regular', -- 'Regular', 'Lab', 'Tutorial', 'Exam'
    Remarks NVARCHAR(255),
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    CreatedBy INT,
    FOREIGN KEY (EnrollmentID) REFERENCES StudentEnrollments(EnrollmentID),
    UNIQUE(EnrollmentID, AttendanceDate, ClassType)
);

-- 14. Exams Table
CREATE TABLE Exams (
    ExamID INT IDENTITY(1,1) PRIMARY KEY,
    SectionID INT NOT NULL,
    ExamName NVARCHAR(100) NOT NULL,
    ExamType NVARCHAR(50) NOT NULL, -- 'Midterm', 'Final', 'Quiz', 'Assignment', 'Presentation'
    ExamDate DATE,
    ExamTime TIME,
    Duration INT, -- in minutes
    TotalMarks DECIMAL(5,2) NOT NULL,
    PassingMarks DECIMAL(5,2),
    ExamRoom NVARCHAR(50),
    Instructions NVARCHAR(1000),
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (SectionID) REFERENCES CourseSections(SectionID)
);

-- 15. Student Exam Results Table
CREATE TABLE ExamResults (
    ResultID INT IDENTITY(1,1) PRIMARY KEY,
    ExamID INT NOT NULL,
    StudentID INT NOT NULL,
    ObtainedMarks DECIMAL(5,2),
    Status NVARCHAR(20), -- 'Pass', 'Fail', 'Absent', 'Pending'
    Remarks NVARCHAR(255),
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    CreatedBy INT,
    ModifiedDate DATETIME2 DEFAULT GETDATE(),
    ModifiedBy INT,
    FOREIGN KEY (ExamID) REFERENCES Exams(ExamID),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    UNIQUE(ExamID, StudentID)
);

-- 16. Fee Structure Table
CREATE TABLE FeeStructure (
    FeeID INT IDENTITY(1,1) PRIMARY KEY,
    ProgramID INT NOT NULL,
    SemesterID INT NOT NULL,
    FeeType NVARCHAR(50) NOT NULL, -- 'Tuition', 'Library', 'Lab', 'Exam', 'Development'
    Amount DECIMAL(10,2) NOT NULL,
    DueDate DATE,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    FOREIGN KEY (ProgramID) REFERENCES Programs(ProgramID),
    FOREIGN KEY (SemesterID) REFERENCES Semesters(SemesterID)
);


-- 17. Student Payments Table
CREATE TABLE StudentPayments (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT NOT NULL,
    FeeID INT NOT NULL,
    AmountPaid DECIMAL(10,2) NOT NULL,
    PaymentDate DATE DEFAULT GETDATE(),
    PaymentMethod NVARCHAR(50), -- 'Cash', 'Bank Transfer', 'Online', 'Cheque'
    TransactionID NVARCHAR(100),
    PaymentStatus NVARCHAR(20) DEFAULT 'Completed', -- 'Completed', 'Pending', 'Failed'
    Remarks NVARCHAR(255),
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    CreatedBy INT,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (FeeID) REFERENCES FeeStructure(FeeID)
);

-- 18. Library Books Table
CREATE TABLE LibraryBooks (
    BookID INT IDENTITY(1,1) PRIMARY KEY,
    BookCode NVARCHAR(20) NOT NULL UNIQUE,
    Title NVARCHAR(255) NOT NULL,
    Author NVARCHAR(255),
    Publisher NVARCHAR(100),
    ISBN NVARCHAR(20),
    Category NVARCHAR(100),
    Edition NVARCHAR(50),
    PublicationYear INT,
    TotalCopies INT DEFAULT 1,
    AvailableCopies INT DEFAULT 1,
    Location NVARCHAR(100),
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME2 DEFAULT GETDATE()
);

-- 19. Book Issue/Return Table
CREATE TABLE BookIssues (
    IssueID INT IDENTITY(1,1) PRIMARY KEY,
    BookID INT NOT NULL,
    StudentID INT NOT NULL,
    IssueDate DATE DEFAULT GETDATE(),
    DueDate DATE NOT NULL,
    ReturnDate DATE,
    Status NVARCHAR(20) DEFAULT 'Issued', -- 'Issued', 'Returned', 'Overdue', 'Lost'
    FineAmount DECIMAL(6,2) DEFAULT 0,
    Remarks NVARCHAR(255),
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    CreatedBy INT,
    FOREIGN KEY (BookID) REFERENCES LibraryBooks(BookID),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);

-- 20. System Users Table
CREATE TABLE SystemUsers (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(50) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(255) NOT NULL,
    Email NVARCHAR(100) UNIQUE,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    UserRole NVARCHAR(50) NOT NULL, -- 'Admin', 'Teacher', 'Student', 'Librarian', 'Accountant'
    ReferenceID INT, -- StudentID or TeacherID based on role
    IsActive BIT DEFAULT 1,
    LastLoginDate DATETIME2,
    CreatedDate DATETIME2 DEFAULT GETDATE(),
    ModifiedDate DATETIME2 DEFAULT GETDATE()
);

-- Create Indexes for Performance
CREATE INDEX IX_Students_StudentNumber ON Students(StudentNumber);
CREATE INDEX IX_Students_ProgramID ON Students(ProgramID);
CREATE INDEX IX_Students_AdmissionYear ON Students(AdmissionYear);
CREATE INDEX IX_StudentEnrollments_StudentID ON StudentEnrollments(StudentID);
CREATE INDEX IX_StudentEnrollments_SectionID ON StudentEnrollments(SectionID);
CREATE INDEX IX_StudentEnrollments_SemesterID ON StudentEnrollments(SemesterID);
CREATE INDEX IX_Attendance_EnrollmentID ON Attendance(EnrollmentID);
CREATE INDEX IX_Attendance_Date ON Attendance(AttendanceDate);
CREATE INDEX IX_ExamResults_ExamID ON ExamResults(ExamID);
CREATE INDEX IX_ExamResults_StudentID ON ExamResults(StudentID);
CREATE INDEX IX_StudentPayments_StudentID ON StudentPayments(StudentID);
CREATE INDEX IX_BookIssues_StudentID ON BookIssues(StudentID);
CREATE INDEX IX_BookIssues_BookID ON BookIssues(BookID);

-- Insert Sample Data

-- Academic Years
INSERT INTO AcademicYears (YearName, StartDate, EndDate) VALUES
('2024-2025', '2024-01-01', '2024-12-31'),
('2025-2026', '2025-01-01', '2025-12-31');

-- Faculties
INSERT INTO Faculties (FacultyName, FacultyCode, DeanName) VALUES
('Faculty of Science', 'SCI', 'Dr. Rahman Ahmed'),
('Faculty of Engineering', 'ENG', 'Dr. Fatima Khan'),
('Faculty of Business Administration', 'BBA', 'Dr. Mohammad Ali'),
('Faculty of Arts', 'ARTS', 'Dr. Nasir Uddin');

-- Departments
INSERT INTO Departments (DepartmentName, DepartmentCode, FacultyID) VALUES
('Computer Science', 'CSE', 2),
('Electrical Engineering', 'EEE', 2),
('Mathematics', 'MATH', 1),
('Physics', 'PHY', 1),
('Management', 'MGT', 3),
('Accounting', 'ACC', 3),
('English', 'ENG', 4),
('Bangla', 'BAN', 4);

-- Programs
INSERT INTO Programs (ProgramName, ProgramCode, DepartmentID, ProgramType, Duration, CreditRequired) VALUES
('Bachelor of Science in Computer Science', 'BSc-CSE', 1, 'Bachelor', 8, 144),
('Bachelor of Science in Electrical Engineering', 'BSc-EEE', 2, 'Bachelor', 8, 160),
('Bachelor of Business Administration', 'BBA', 5, 'Bachelor', 8, 120),
('Master of Science in Computer Science', 'MSc-CSE', 1, 'Master', 4, 36),
('Bachelor of Arts in English', 'BA-ENG', 7, 'Bachelor', 6, 120);

-- Semesters
INSERT INTO Semesters (SemesterName, SemesterCode, YearID, StartDate, EndDate) VALUES
('Spring 2024', 'SP24', 1, '2024-01-15', '2024-05-15'),
('Summer 2024', 'SU24', 1, '2024-06-01', '2024-08-31'),
('Fall 2024', 'FA24', 1, '2024-09-01', '2024-12-15'),
('Spring 2025', 'SP25', 2, '2025-01-15', '2025-05-15');

-- Courses
INSERT INTO Courses (CourseCode, CourseName, DepartmentID, CreditHours, CourseType) VALUES
('CSE101', 'Introduction to Programming', 1, 3, 'Core'),
('CSE102', 'Data Structures', 1, 3, 'Core'),
('CSE201', 'Database Management Systems', 1, 3, 'Core'),
('CSE301', 'Software Engineering', 1, 3, 'Core'),
('EEE101', 'Circuit Analysis', 2, 3, 'Core'),
('MATH101', 'Calculus I', 3, 3, 'Core'),
('MGT101', 'Principles of Management', 5, 3, 'Core'),
('ENG101', 'English Composition', 7, 3, 'Core');

-- Teachers
INSERT INTO Teachers (TeacherCode, FirstName, LastName, Email, DepartmentID, Designation) VALUES
('T001', 'Dr. Ahmed', 'Hassan', 'ahmed.hassan@university.edu', 1, 'Professor'),
('T002', 'Ms. Fatima', 'Rahman', 'fatima.rahman@university.edu', 1, 'Assistant Professor'),
('T003', 'Dr. Mohammad', 'Ali', 'mohammad.ali@university.edu', 2, 'Associate Professor'),
('T004', 'Mr. Karim', 'Khan', 'karim.khan@university.edu', 3, 'Lecturer'),
('T005', 'Dr. Sadia', 'Begum', 'sadia.begum@university.edu', 5, 'Professor');

-- Students
INSERT INTO Students (StudentNumber, FirstName, LastName, DateOfBirth, Gender, ProgramID, AdmissionDate, AdmissionYear) VALUES
('2024001', 'Rahul', 'Ahmed', '2003-05-15', 'M', 1, '2024-01-10', 2024),
('2024002', 'Sadia', 'Khan', '2003-08-22', 'F', 1, '2024-01-10', 2024),
('2024003', 'Mohammad', 'Rahman', '2003-12-03', 'M', 2, '2024-01-10', 2024),
('2024004', 'Fatima', 'Begum', '2004-02-18', 'F', 3, '2024-01-10', 2024),
('2023001', 'Nasir', 'Uddin', '2002-07-10', 'M', 1, '2023-01-10', 2023);

-- Course Sections
INSERT INTO CourseSections (CourseID, SemesterID, SectionName, TeacherID, ClassRoom, ClassTime) VALUES
(1, 1, 'A', 1, 'Room 201', 'Sunday 9:00-10:30, Tuesday 9:00-10:30'),
(1, 1, 'B', 2, 'Room 202', 'Sunday 11:00-12:30, Tuesday 11:00-12:30'),
(2, 1, 'A', 1, 'Room 203', 'Monday 9:00-10:30, Wednesday 9:00-10:30'),
(3, 1, 'A', 2, 'Room 204', 'Thursday 9:00-10:30, Saturday 9:00-10:30'),
(5, 1, 'A', 3, 'Lab 301', 'Sunday 2:00-3:30, Tuesday 2:00-3:30');

-- Student Enrollments
INSERT INTO StudentEnrollments (StudentID, SectionID, SemesterID) VALUES
(1, 1, 1), -- Rahul in CSE101 Section A
(1, 3, 1), -- Rahul in CSE102 Section A
(2, 2, 1), -- Sadia in CSE101 Section B
(2, 3, 1), -- Sadia in CSE102 Section A
(3, 5, 1), -- Mohammad in EEE101 Section A
(5, 4, 1); -- Nasir in CSE201 Section A

-- Fee Structure
INSERT INTO FeeStructure (ProgramID, SemesterID, FeeType, Amount) VALUES
(1, 1, 'Tuition', 25000.00),
(1, 1, 'Library', 2000.00),
(1, 1, 'Lab', 3000.00),
(2, 1, 'Tuition', 30000.00),
(2, 1, 'Library', 2000.00),
(3, 1, 'Tuition', 20000.00);

-- Library Books
INSERT INTO LibraryBooks (BookCode, Title, Author, Publisher, Category, TotalCopies, AvailableCopies) VALUES
('B001', 'Introduction to Algorithms', 'Thomas Cormen', 'MIT Press', 'Computer Science', 5, 5),
('B002', 'Database System Concepts', 'Abraham Silberschatz', 'McGraw-Hill', 'Computer Science', 3, 3),
('B003', 'Circuit Analysis', 'William Hayt', 'McGraw-Hill', 'Engineering', 4, 4),
('B004', 'Principles of Management', 'Stephen Robbins', 'Pearson', 'Business', 6, 6);

-- Create Views for Common Queries

-- Student Details View
CREATE VIEW vw_StudentDetails AS
SELECT 
    s.StudentID,
    s.StudentNumber,
    s.FirstName + ' ' + s.LastName AS FullName,
    s.DateOfBirth,
    s.Gender,
    p.ProgramName,
    d.DepartmentName,
    f.FacultyName,
    s.AdmissionYear,
    s.StudentStatus
FROM Students s
JOIN Programs p ON s.ProgramID = p.ProgramID
JOIN Departments d ON p.DepartmentID = d.DepartmentID
JOIN Faculties f ON d.FacultyID = f.FacultyID
WHERE s.IsActive = 1;

-- Current Enrollments View
CREATE VIEW vw_CurrentEnrollments AS
SELECT 
    s.StudentNumber,
    s.FirstName + ' ' + s.LastName AS StudentName,
    c.CourseCode,
    c.CourseName,
    cs.SectionName,
    t.FirstName + ' ' + t.LastName AS TeacherName,
    sem.SemesterName,
    se.EnrollmentStatus
FROM StudentEnrollments se
JOIN Students s ON se.StudentID = s.StudentID
JOIN CourseSections cs ON se.SectionID = cs.SectionID
JOIN Courses c ON cs.CourseID = c.CourseID
JOIN Teachers t ON cs.TeacherID = t.TeacherID
JOIN Semesters sem ON se.SemesterID = sem.SemesterID
WHERE se.IsActive = 1;

-- Create Stored Procedures

-- Get Student Complete Information
CREATE PROCEDURE sp_GetStudentInfo
    @StudentID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Basic Student Info
    SELECT * FROM vw_StudentDetails WHERE StudentID = @StudentID;
    
    -- Contact Information
    SELECT * FROM StudentContacts WHERE StudentID = @StudentID AND IsActive = 1;
    
    -- Addresses
    SELECT * FROM StudentAddresses WHERE StudentID = @StudentID AND IsActive = 1;
    
    -- Current Enrollments
    SELECT * FROM vw_CurrentEnrollments WHERE StudentNumber = (SELECT StudentNumber FROM Students WHERE StudentID = @StudentID);
    
    -- Payment History
    SELECT 
        sp.PaymentDate,
        fs.FeeType,
        fs.Amount AS TotalAmount,
        sp.AmountPaid,
        sp.PaymentMethod,
        sp.PaymentStatus
    FROM StudentPayments sp
    JOIN FeeStructure fs ON sp.FeeID = fs.FeeID
    WHERE sp.StudentID = @StudentID
    ORDER BY sp.PaymentDate DESC;
END;

-- Search Students
CREATE PROCEDURE sp_SearchStudents
    @SearchTerm NVARCHAR(100) = '',
    @ProgramID INT = NULL,
    @AdmissionYear INT = NULL,
    @Status NVARCHAR(20) = 'Active'
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        StudentID,
        StudentNumber,
        FullName,
        ProgramName,
        DepartmentName,
        AdmissionYear,
        StudentStatus
    FROM vw_StudentDetails
    WHERE (@SearchTerm = '' OR 
           FullName LIKE '%' + @SearchTerm + '%' OR
           StudentNumber LIKE '%' + @SearchTerm + '%')
        AND (@ProgramID IS NULL OR ProgramName IN (SELECT ProgramName FROM Programs WHERE ProgramID = @ProgramID))
        AND (@AdmissionYear IS NULL OR AdmissionYear = @AdmissionYear)
        AND (@Status = '' OR StudentStatus = @Status)
    ORDER BY StudentNumber;
END;

-- Calculate Student GPA
CREATE PROCEDURE sp_CalculateStudentGPA
    @StudentID INT,
    @SemesterID INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        AVG(CAST(se.GradePoint AS FLOAT)) AS GPA,
        SUM(c.CreditHours) AS TotalCredits,
        COUNT(*) AS TotalCourses
    FROM StudentEnrollments se
    JOIN CourseSections cs ON se.SectionID = cs.SectionID
    JOIN Courses c ON cs.CourseID = c.CourseID
    WHERE se.StudentID = @StudentID
        AND se.GradePoint IS NOT NULL
        AND (@SemesterID IS NULL OR se.SemesterID = @SemesterID);
END;

-- Generate Student Transcript
CREATE PROCEDURE sp_GenerateTranscript
    @StudentID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Student Basic Info
    SELECT * FROM vw_StudentDetails WHERE StudentID = @StudentID;
    
    -- Course History with Grades
    SELECT 
        sem.SemesterName,
        c.CourseCode,
        c.CourseName,
        c.CreditHours,
        se.Grade,
        se.GradePoint
    FROM StudentEnrollments se
    JOIN CourseSections cs ON se.SectionID = cs.SectionID
    JOIN Courses c ON cs.CourseID = c.CourseID
    JOIN Semesters sem ON se.SemesterID = sem.SemesterID
    WHERE se.StudentID = @StudentID
        AND se.Grade IS NOT NULL
    ORDER BY sem.StartDate, c.CourseCode;
    
    -- Overall GPA
    EXEC sp_CalculateStudentGPA @StudentID;
END;

PRINT 'Student Management System database created successfully!';
PRINT 'Database includes: Students, Teachers, Courses, Enrollments, Exams, Attendance, Payments, Library Management, and User Management.';
PRINT 'Sample data has been inserted for testing purposes.';
PRINT 'Views and stored procedures have been created for easier data management.';
PRINT 'System supports: Academic year management, Multi-faculty structure, Course enrollment, Grade management, Fee tracking, Library system.';
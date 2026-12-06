CREATE DATABASE SchoolDbFirst;
GO
USE SchoolDbFirst;
GO

CREATE TABLE Users (
    UserId        INT IDENTITY(1,1) PRIMARY KEY,
    FullName      NVARCHAR(100) NOT NULL,
    DateOfBirth   DATE          NOT NULL,
    Designation   NVARCHAR(10)  NOT NULL CONSTRAINT CK_Users_Designation CHECK (Designation IN ('Admin', 'Teacher', 'Student')),
    Email         NVARCHAR(150) NOT NULL CONSTRAINT UQ_Users_Email UNIQUE,
    PasswordHash  NVARCHAR(255) NOT NULL,
    Status        NVARCHAR(10)  NOT NULL CONSTRAINT DF_Users_Status DEFAULT 'Approved'
                                         CONSTRAINT CK_Users_Status CHECK (Status IN ('Pending', 'Approved', 'Rejected')),
    CreatedAt     DATETIME2     NOT NULL CONSTRAINT DF_Users_CreatedAt DEFAULT SYSUTCDATETIME(),
    ReviewedBy    INT           NULL     CONSTRAINT FK_Users_ReviewedBy REFERENCES Users(UserId),
    ReviewedAt    DATETIME2     NULL
);

CREATE TABLE Subjects (
    SubjectId    INT IDENTITY(1,1) PRIMARY KEY,
    SubjectName  NVARCHAR(50) NOT NULL CONSTRAINT UQ_Subjects_Name UNIQUE
);

CREATE TABLE Marks (
    MarkId     INT IDENTITY(1,1) PRIMARY KEY,
    StudentId  INT NOT NULL CONSTRAINT FK_Marks_Student   REFERENCES Users(UserId),
    SubjectId  INT NOT NULL CONSTRAINT FK_Marks_Subject   REFERENCES Subjects(SubjectId),
    Score      INT NOT NULL CONSTRAINT CK_Marks_Score     CHECK (Score BETWEEN 0 AND 100),
    EnteredBy  INT NOT NULL CONSTRAINT FK_Marks_EnteredBy REFERENCES Users(UserId),
    UpdatedAt  DATETIME2 NOT NULL CONSTRAINT DF_Marks_UpdatedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT UQ_Marks_StudentSubject UNIQUE (StudentId, SubjectId)
);

CREATE TABLE RefreshTokens (
    RefreshTokenId INT IDENTITY(1,1) PRIMARY KEY,
    UserId         INT NOT NULL CONSTRAINT FK_RefreshTokens_User REFERENCES Users(UserId) ON DELETE CASCADE,
    TokenHash      CHAR(64) NOT NULL CONSTRAINT UQ_RefreshTokens_Hash UNIQUE,
    ExpiresAt      DATETIME2 NOT NULL,
    CreatedAt      DATETIME2 NOT NULL CONSTRAINT DF_RefreshTokens_CreatedAt DEFAULT SYSUTCDATETIME(),
    RevokedAt      DATETIME2 NULL,
    ReplacedByHash CHAR(64) NULL
);

CREATE INDEX IX_RefreshTokens_UserId ON RefreshTokens(UserId);
CREATE INDEX IX_Marks_SubjectId ON Marks(SubjectId);
CREATE INDEX IX_Marks_EnteredBy ON Marks(EnteredBy);
GO

INSERT INTO Subjects (SubjectName)
VALUES ('Mathematics'), ('Physics'), ('Chemistry'), ('English'), ('Computer Science');
GO

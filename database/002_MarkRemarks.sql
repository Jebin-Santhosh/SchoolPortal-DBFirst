USE SchoolDbFirst;
GO

ALTER TABLE Marks ADD Remarks NVARCHAR(200) NULL;
GO

SELECT TOP 5 MarkId, Score, Remarks FROM Marks;
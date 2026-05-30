CREATE TABLE [dbo].[employee]
(
[Id] INT NOT NULL PRIMARY KEY identity,
[name] VARCHAR(50) NOT NULL,
[gender] VARCHAR(50) NOT NULL,
[age] INT NOT NULL,
[salary] INT NOT NULL,
)

INSERT INTO employee values('A','Male',23,24000);
INSERT INTO employee values('B','FeMale',24,24000);
INSERT INTO employee values('C','Male',22,24000);
INSERT INTO employee values('D','FeMale',26,24000);
INSERT INTO employee values('E','Male',21,24000);
INSERT INTO employee values('F','FeMale',25,24000);
INSERT INTO employee values('G','FeMale',27,24000);
INSERT INTO employee values('H','FeMale',22,24000);
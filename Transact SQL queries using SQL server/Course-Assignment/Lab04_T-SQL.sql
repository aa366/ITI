--  Adv SQLServer Lab
-- Notes:
-- ● Restore ITI and adventureworks2012 DBs to Server
SET QUOTED_IDENTIFIER ON;

USE ITI;

--------------------------------------------------------
-- Part-1: Use ITI DB
-- 1. Retrieve a number of students who have a value in their age.
SELECT COUNT(*) AS NumberOfStudents
FROM   Student
WHERE  St_Age IS NOT NULL;

-- 2. Get all instructors Names without repetition
SELECT DISTINCT Ins_Name
FROM   Instructor;

-- 3. Display student with the following Format (use isNull function) Student ID Student Full Name Department name
SELECT S.St_Id AS [Student ID],
       ISNULL(S.St_Fname, '') + ' ' + ISNULL(S.St_Lname, '') AS [Student Full Name],
       ISNULL(D.Dept_Name, 'No Department') AS [Department Name]
FROM   Student AS S
       LEFT OUTER JOIN
       Department AS D
       ON S.Dept_Id = D.Dept_Id;

-- 4. Display instructor Name and Department Name
-- Note: display all the instructors if they are attached to a department or not
SELECT I.Ins_Name,
       D.Dept_Name
FROM   Instructor AS I
       LEFT OUTER JOIN
       Department AS D
       ON I.Dept_Id = D.Dept_Id;

-- 5. Display student full name and the name of the course he is taking For only courses which have a grade
SELECT ISNULL(S.St_Fname, '') + ' ' + ISNULL(S.St_Lname, '') AS StudentName,
       C.Crs_Name
FROM   Student AS S
       INNER JOIN
       Stud_Course AS SC
       ON S.St_Id = SC.St_Id
       INNER JOIN
       Course AS C
       ON SC.Crs_Id = C.Crs_Id
WHERE  SC.Grade IS NOT NULL;

-- 6. Display number of courses for each topic name
SELECT   T.Top_Name,
         COUNT(C.Crs_Id) AS NumberOfCourses
FROM     Topic AS T
         LEFT OUTER JOIN
         Course AS C
         ON T.Top_Id = C.Top_Id
GROUP BY T.Top_Id,
         T.Top_Name;

-- 7. Display max and min sal from instructor
SELECT MAX(Salary) AS MaxSalary,
       MIN(Salary) AS MinSalary
FROM   Instructor;

-- 8. Display instructors who have salaries less than the average salary of all instructors.
SELECT *
FROM   Instructor
WHERE  Salary < (SELECT AVG(Salary)
                 FROM   Instructor);

-- 9. Display the Department name that contains the instructor who receives the minimum salary.
SELECT DISTINCT D.Dept_Name
FROM   Department AS D
       INNER JOIN
       Instructor AS I
       ON D.Dept_Id = I.Dept_Id
WHERE  I.Salary = (SELECT MIN(Salary)
                   FROM   Instructor
                   WHERE  Salary IS NOT NULL);

-- 10. Select max two salaries in the instructor table. 2q
SELECT   TOP (2) Salary
FROM     Instructor
WHERE    Salary IS NOT NULL
ORDER BY Salary DESC;

-- 11. Select instructor name and his salary but if there is no salary display instructor
-- bonus keyword. “use coalesce Function”
SELECT Ins_Name,
       COALESCE (CAST (Salary AS VARCHAR (20)), 'Instructor bonus') AS SalaryOrBonus
FROM   Instructor;

-- 12. Select Average Salary for instructors
SELECT AVG(Salary) AS AverageSalary
FROM   Instructor;

-- 13.Select Student first name and the data of his supervisor
SELECT S.St_Fname,
       Supervisor.*
FROM   Student AS S
       INNER JOIN
       Student AS Supervisor
       ON S.St_super = Supervisor.St_Id;

-- 14. Write a query to select a random student from each department. “using one of Ranking Functions”
WITH   RandomStudents
AS     (SELECT S.*,
               ROW_NUMBER() OVER (PARTITION BY S.Dept_Id ORDER BY NEWID()) AS RowNum
        FROM   Student AS S)
SELECT *
FROM   RandomStudents
WHERE  RowNum = 1;

-- 15. Write a query to select the highest two salaries in Each Department for instructors who have salaries. “using one of Ranking Functions”
WITH   RankedInstructors
AS     (SELECT I.*,
               DENSE_RANK() OVER (PARTITION BY I.Dept_Id ORDER BY I.Salary DESC) AS SalaryRank
        FROM   Instructor AS I
        WHERE  I.Salary IS NOT NULL)
SELECT *
FROM   RankedInstructors
WHERE  SalaryRank <= 2;

-------------------------------------------------------------
-- Part-2: Use AdventureWorks DB
USE AdventureWorks2012;

-- 1. Display the SalesOrderID, ShipDate of the SalesOrderHeader table (Sales schema) to show SalesOrders that occurred within the period ‘7/28/2002’ and ‘7/29/2014’
SELECT SalesOrderID,
       ShipDate
FROM   Sales.SalesOrderHeader
WHERE  ShipDate >= '20020728'
       AND ShipDate < '20140730';

-- 2. Display only Products(Production schema) with a StandardCost below $110.00 (show ProductID, Name only)
SELECT ProductID,
       Name
FROM   Production.Product
WHERE  StandardCost < 110.00;

-- 3. Display ProductID, Name if its weight is unknown
SELECT ProductID,
       Name
FROM   Production.Product
WHERE  Weight IS NULL;

-- 4. Display all Products with a Silver, Black, or Red Color
SELECT *
FROM   Production.Product
WHERE  Color IN (
    'Silver',
    'Black',
    'Red'
);

-- 5. Display any Product with a Name starting with the letter B
SELECT *
FROM   Production.Product
WHERE  Name LIKE 'B%';

-- 6. Run the following Query
-- a) UPDATE Production.ProductDescription, SET Description = 'Chromoly steel_High of defects', WHERE ProductDescriptionID = 3
UPDATE Production.ProductDescription
SET    Description = 'Chromoly steel_High of defects'
WHERE  ProductDescriptionID = 3;

-- b) Then write a query that displays any Product description with underscore value in its description.
SELECT *
FROM   Production.ProductDescription
WHERE  Description LIKE '%[_]%';

-- 7. Calculate sum of TotalDue for each OrderDate in Sales.SalesOrderHeader table for the period between '7/1/2001' and '7/31/2014'
SELECT   CAST (OrderDate AS DATE) AS OrderDate,
         SUM(TotalDue) AS TotalDue
FROM     Sales.SalesOrderHeader
WHERE    OrderDate >= '20010701'
         AND OrderDate < '20140801'
GROUP BY CAST (OrderDate AS DATE);

-- 8. Display the Employees HireDate (note no repeated values are allowed)
SELECT DISTINCT HireDate
FROM   HumanResources.Employee;

-- 9. Calculate the average of the unique ListPrices in the Product table
SELECT AVG(ListPrice) AS AverageUniqueListPrice
FROM   (SELECT DISTINCT ListPrice
        FROM   Production.Product) AS UniqueListPrices;

-- 10.Display the Product Name and its ListPrice within the values of 100 and 120 the list should have the following format "The [product- name] is only! [List price]" (the list will be sorted according to its ListPrice value)
SELECT   CONCAT('The ', Name, ' is only! ', ListPrice) AS ProductPrice
FROM     Production.Product
WHERE    ListPrice BETWEEN 100 AND 120
ORDER BY ListPrice;

-- 11.Do the following:
-- a) Transfer the rowguid ,Name, SalesPersonID, Demographics from Sales.Store table in a newly created table named [store_Archive]
SELECT rowguid,
       Name,
       SalesPersonID,
       Demographics
INTO   dbo.store_Archive
FROM   Sales.Store;

-- Note: Check your database to see the new table and how many rows in it?
SELECT COUNT(*) AS NumberOfRows
FROM   dbo.store_Archive;

-- b) Try the previous query but without transferring the data?
SELECT rowguid,
       Name,
       SalesPersonID,
       Demographics
INTO   dbo.store_Archive
FROM   Sales.Store
WHERE  1 = 0;


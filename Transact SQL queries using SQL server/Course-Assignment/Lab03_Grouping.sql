--  DQL
USE Company_SD;

-- 1. Display (Using Union Function)and depending on Female Employee.
-- a. The name and the gender of the dependence that's gender is Female
SELECT D.Dependent_name,
       D.Sex
FROM   Dependent AS D
WHERE  D.Sex = 'F'
-- b. And the male dependence that depends on Male Employee.
UNION
SELECT D.Dependent_name,
       D.Sex
FROM   Dependent AS D
       INNER JOIN
       Employee AS E
       ON D.ESSN = E.SSN
WHERE  D.Sex = 'M'
       AND E.Sex = 'M';

-- 2. For each project, list the project name and the total hours per week (for all employees) spent on that project.
SELECT   P.Pname,
         COALESCE (SUM(W.Hours), 0) AS TotalHoursPerWeek
FROM     Project AS P
         LEFT OUTER JOIN
         Works_for AS W
         ON P.Pnumber = W.Pno
GROUP BY P.Pnumber,
         P.Pname;

-- 3. Display the data of the department which has the smallest employee ID over all employees' ID.
SELECT D.*
FROM   Departments AS D
       INNER JOIN
       Employee AS E
       ON D.Dnum = E.Dno
WHERE  E.SSN = (SELECT MIN(SSN)
                FROM   Employee);

-- 4. For each department, retrieve the department name and the maximum, minimum and average salary of its employees.
SELECT   D.Dname,
         MAX(E.Salary) AS MaxSalary,
         MIN(E.Salary) AS MinSalary,
         AVG(E.Salary) AS AverageSalary
FROM     Departments AS D
         LEFT OUTER JOIN
         Employee AS E
         ON D.Dnum = E.Dno
GROUP BY D.Dnum,
         D.Dname;

-- 5. List the full name of all managers who have no dependents.
SELECT DISTINCT CONCAT(E.Fname, ' ', E.Lname) AS ManagerName
FROM   Employee AS E
       INNER JOIN
       Departments AS D
       ON E.SSN = D.MgrSSN
WHERE  NOT EXISTS (SELECT 1
                   FROM   Dependent AS Dep
                   WHERE  Dep.Essn = E.SSN);

-- 6. For each department-- if its average salary is less than the average salary of all employees-- display its number, name and number of its employees.
SELECT   D.Dnum,
         D.Dname,
         COUNT(E.SSN) AS NumberOfEmployees
FROM     Departments AS D
         INNER JOIN
         Employee AS E
         ON D.Dnum = E.Dno
GROUP BY D.Dnum,
         D.Dname
HAVING   AVG(E.Salary) < (SELECT AVG(Salary)
                          FROM   Employee);

-- 7. Retrieve a list of employee’s names and the projects names they are working on ordered by department number and within each department, ordered alphabetically by last name, first name.
SELECT   CONCAT(E.Fname, ' ', E.Lname) AS EmployeeName,
         P.Pname
FROM     Employee AS E
         INNER JOIN
         Works_for AS W
         ON E.SSN = W.ESSn
         INNER JOIN
         Project AS P
         ON W.Pno = P.Pnumber
ORDER BY E.Dno,
         E.Lname,
         E.Fname;

-- 8. Try to get the max 2 salaries using sub query
SELECT   TOP (2) Salary
FROM     (SELECT DISTINCT Salary
          FROM   Employee
          WHERE  Salary IS NOT NULL) AS Salaries
ORDER BY Salary DESC;

-- 9. name of employees that is similar to any dependent name 
SELECT E.SSN,
       CONCAT(E.Fname, ' ', E.Lname) AS EmployeeName
FROM   Employee AS E
WHERE  EXISTS (SELECT 1
               FROM   Dependent AS D
               WHERE  D.Dependent_name = E.Fname);

-- 10. Display the employee number and name if at least one of them have dependents (use exists keyword) self-study.
SELECT E.SSN,
       CONCAT(E.Fname, ' ', E.Lname) AS EmployeeName
FROM   Employee AS E
WHERE  EXISTS (SELECT 1
               FROM   Dependent AS D
               WHERE  D.ESSN = E.SSN);

-- 11. In the department table insert new department called "DEPT IT”, with id 100, employee with SSN = 112233 as a manager for this department. The start date for this manager is '1-11-2006'
INSERT  INTO Departments (
    Dname,
    Dnum,
    MgrSSN,
    [MGRStart Date]
)
VALUES                   (N'DEPT IT', 100, 112233, '20061101');

-- 12. Do what is required if you know that : Mrs.Noha Mohamed(SSN=968574) moved to be the manager of the new department (id = 100), and they give you(your SSN =102672) her position (Dept. 20 manager)
-- a. First try to update her record in the department table
UPDATE Departments
SET    MgrSSN = 968574
WHERE  Dnum = 100;

-- b. Update your record to be department 20 manager.
UPDATE Departments
SET    MgrSSN = 102672
WHERE  Dnum = 20;

-- c. Update the data of employee number=102660 to be in your teamwork (he will be supervised by you) (your SSN =102672)
UPDATE Employee
SET    Dno      = 20,
       Superssn = 102672
WHERE  SSN = 102660;

-- 13. Unfortunately the company ended the contract with Mr. Kamel Mohamed (SSN=223344) so try to delete his data from your database in case you know that you will be temporarily in his position.
-- Hint: (Check if Mr. Kamel has dependents, works as a department manager, supervises any employees or works in any projects and handle these cases).
SET XACT_ABORT ON;

BEGIN TRANSACTION;

DELETE Dependent
WHERE  Essn = 223344;

UPDATE Departments
SET    MgrSSN = 102672
WHERE  MgrSSN = 223344;

UPDATE Employee
SET    Superssn = 102672
WHERE  Superssn = 223344;

DELETE Works_for
WHERE  ESSn = 223344;

DELETE Employee
WHERE  SSN = 223344;

COMMIT TRANSACTION;

-- 14. Try to update all salaries of employees who work in Project ‘Al Rabwah’ by 30%
UPDATE E
SET    Salary = E.Salary * 1.30
FROM   Employee AS E
WHERE  EXISTS (SELECT 1
               FROM   Works_for AS W
                      INNER JOIN
                      Project AS P
                      ON W.Pno = P.Pnumber
               WHERE  W.ESSn = E.SSN
                      AND P.Pname = 'Al Rabwah');


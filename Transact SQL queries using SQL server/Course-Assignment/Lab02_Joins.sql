--  * Try to create the following Queries:
USE Company_SD;

-- 1. Display the Department id, name and id and the name of its manager.
SELECT D.Dnum,
       D.Dname,
       M.SSN AS ManagerSSN,
       CONCAT(M.Fname, ' ', M.Lname) AS ManagerName
FROM   Departments AS D
       LEFT OUTER JOIN
       Employee AS M
       ON D.MgrSSN = M.SSN;

-- 2. Display the name of the departments and the name of the projects under its control.
SELECT D.Dname,
       P.Pname
FROM   Departments AS D
       INNER JOIN
       Project AS P
       ON D.Dnum = P.Dnum;

-- 3. Display the full data about all the dependence associated with the name of the employee they depend on him/her.
SELECT D.*,
       CONCAT(E.Fname, ' ', E.Lname) AS EmployeeName
FROM   Dependent AS D
       INNER JOIN
       Employee AS E
       ON D.ESSN = E.SSN;

-- 4. Display the Id, name and location of the projects in Cairo or Alex city.
SELECT Pnumber,
       Pname,
       Plocation
FROM   Project
WHERE  Plocation IN (
    'Cairo',
    'Alex'
);

-- 5. Display the Projects full data of the projects with a name starts with "a" letter.
SELECT *
FROM   Project
WHERE  Pname LIKE 'a%';

-- 6. display all the employees in department 30 whose salary from 1000 to 2000 LE monthly
SELECT *
FROM   Employee
WHERE  Dno = 30
       AND Salary BETWEEN 1000 AND 2000;

-- 7. Retrieve the names of all employees in department 10 who works more than or equal10 hours per week on "AL Rabwah" project.
SELECT DISTINCT CONCAT(E.Fname, ' ', E.Lname) AS EmployeeName
FROM   Employee AS E
       INNER JOIN
       Works_for AS W
       ON E.SSN = W.ESSn
       INNER JOIN
       Project AS P
       ON W.Pno = P.Pnumber
WHERE  E.Dno = 10
       AND P.Pname = 'AL Rabwah'
       AND W.Hours >= 10;

-- 8. Find the names of the employees who directly supervised with Kamel Mohamed.
SELECT CONCAT(E.Fname, ' ', E.Lname) AS EmployeeName
FROM   Employee AS E
       INNER JOIN
       Employee AS S
       ON E.Superssn = S.SSN
WHERE  S.Fname = 'Kamel'
       AND S.Lname = 'Mohamed';

-- 9. Retrieve the names of all employees and the names of the projects they are working on, sorted by the project name.
SELECT   CONCAT(E.Fname, ' ', E.Lname) AS EmployeeName,
         P.Pname
FROM     Employee AS E
         INNER JOIN
         Works_for AS W
         ON E.SSN = W.ESSn
         INNER JOIN
         Project AS P
         ON W.Pno = P.Pnumber
ORDER BY P.Pname;

-- 10. For each project located in Cairo City , find the project number, the controlling department name ,the department manager last name ,address and birthdate.
SELECT P.Pnumber,
       D.Dname,
       M.Lname,
       M.Address,
       M.Bdate
FROM   Project AS P
       INNER JOIN
       Departments AS D
       ON P.Dnum = D.Dnum
       INNER JOIN
       Employee AS M
       ON D.MgrSSN = M.SSN
WHERE  P.Plocation = 'Cairo';

-- 11. Display All Data of the managers
SELECT DISTINCT E.*
FROM   Employee AS E
WHERE  EXISTS (SELECT 1
               FROM   Departments AS D
               WHERE  D.MgrSSN = E.SSN);

-- 12. Display All Employees data and the data of their dependents even if they have no dependents
SELECT E.*,
       D.ESSN AS DependentESSN,
       D.Dependent_name,
       D.Sex AS DependentSex,
       D.Bdate AS DependentBdate
FROM   Employee AS E
       LEFT OUTER JOIN
       Dependent AS D
       ON E.SSN = D.ESSN;

-- 13. Insert your personal data to the employee table as a new employee in department number 30, SSN = 102672, Superssn = 112233, salary=3000.
INSERT  INTO Employee (
    Fname,
    Lname,
    SSN,
    Salary,
    Superssn,
    Dno
)
VALUES                (N'abdelwahab', N'anwr', 102672, 3000, 112233, 30);

-- 14. Insert another employee with personal data your friend as new employee in department number 30, SSN = 102660, but don’t enter any value for salary or supervisor number to him.
INSERT  INTO Employee (
    Fname,
    Lname,
    SSN,
    Dno
)
VALUES                (N'amar', N'mohmed', 102660, 30);

-- 15. Upgrade your salary by 20 % of its last value.
UPDATE Employee
SET    Salary = Salary * 1.20
WHERE  SSN = 102672;



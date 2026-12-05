# Transact-SQL Queries Using SQL Server

This folder holds my SQL Server course material and query practice. The files are grouped by topic rather than arranged as a step-by-step project.

## What’s here

- [SQL Queries](SQL%20Queries) has examples ranging from basic `SELECT`, filtering, joins, grouping, and subqueries to stored procedures, functions, triggers, transactions, CTEs, XML, and indexing.
- [Course-Assignment](Course-Assignment) contains the first four database labs: database creation, joins, grouping, and T-SQL.
- [ITI & Company DB schema](ITI%20%26%20Company%20DB%20schema) contains diagrams for the ITI and Company databases used by some of the examples.
- [DB&&Files-Links.txt](DB%26%26Files-Links.txt) has links to database backups and SQL lab materials.

## Running the examples

The scripts are independent practice examples, not one script to run from top to bottom. Many expect an existing database or tables—for example, several query files use the ITI database, while others refer to AdventureWorks or demonstrate creating objects themselves. Check the `USE` statement and comments near the start of a script, and change the database or file paths if they do not match your SQL Server setup.

Open a `.sql` file in SQL Server Management Studio (SSMS) or another SQL Server client and run only the section you need. Some files contain alternative versions of an example (including files ending in `_Mahara`) or commands that create, alter, or remove database objects, so review the statements before executing them on a database you care about.

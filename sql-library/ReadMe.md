# Library Management System - SQL Project

This project was developed as part of the Database Fundamentals and SQL assignment from ITI Egypt. It implements a complete library management database using Microsoft SQL Server and covers the full workflow of database design, data population, and business-query analysis.

Developed by: Abdelwahab

## Project Overview

The Library Management System stores books, authors, publishers, members, and borrowing records. The database supports:

- creating the schema with proper constraints and relationships
- inserting realistic sample data
- updating records for common library operations
- querying business information such as active loans, member activity, unborrowed books, and publisher statistics

## Database Concept

The system models a small library environment where:

- publishers publish books
- books can have multiple authors
- members borrow books
- borrowing history is tracked with dates
- each member can have only one active loan at a time for the business-rule constraint included in the project

## Files Included

- [TASK 3 DATABASE & TABLE CREATION (DDL).sql](TASK%203%20DATABASE%20&%20TABLE%20CREATION%20%28DDL%29).sql) - database and table creation scripts
- [TASK 4 DATA PREPARATION & MANIPULATION (DML).sql](TASK%204%20DATA%20PREPARATION%20&%20MANIPULATION%20%28DML%29).sql) - seed data and updates
- [TASK 5 BUSINESS SQL QUERIES (SELECT & JOINs).sql](TASK%205%20BUSINESS%20SQL%20QUERIES%20%28SELECT%20&%20JOINs%29).sql) - business queries and reporting
- [library-diagram.drawio](library-diagram.drawio) - database diagram in draw.io format
- [library-diagram.drawio.png](library-diagram.drawio.png) - diagram export image
- [Mapping.pdf](Mapping.pdf) and [Mapping.xlsx](Mapping.xlsx) - mapping/reference materials
- [Database Fundamentals & SQL Assignment_ Library Management System.pdf](Database%20Fundamentals%20&%20SQL%20Assignment_%20Library%20Management%20System.pdf) - assignment documentation

## Schema Design

The project includes the following tables:

- Publisher
  - stores publisher information and address
- Publisher_Phones
  - stores one-to-many phone numbers for each publisher
- Author
  - stores author details
- Book
  - stores book metadata and availability status
- Book_Authors
  - resolves the many-to-many relationship between books and authors
- Member
  - stores member information and membership type
- Borrowing
  - stores borrowing and return transactions for books

## Important Business Rules

The SQL scripts enforce the following rules:

- a publisher can have multiple phone numbers
- each book has one publisher
- a book may have multiple authors
- a member can have only one active (unreturned) loan at a time
- return date cannot be earlier than the borrow date
- membership type must be either Premium or Regular

## Tasks Completed

### Task 3: Database & Table Creation (DDL)

This script creates the database and all required tables with primary keys, foreign keys, indexes, and checks.

### Task 4: Data Preparation & Manipulation (DML)

This script inserts seed data for publishers, authors, books, members, and borrowing records. It also includes data updates, such as:

- changing a member's address
- upgrading a member to Premium
- processing a book return
- updating a publisher phone number

### Task 5: Business SQL Queries (SELECT & JOINs)

This script contains a set of practical SQL queries for:

- listing available books
- showing premium members
- counting borrowing activity
- grouping by membership type
- joining books, authors, and publishers
- showing current and historical loans
- identifying inactive members and unborrowed books
- analyzing popular and highly active books

## How to Run

1. Open SQL Server Management Studio (SSMS) or another SQL Server client.
2. Run the script in [TASK 3 DATABASE & TABLE CREATION (DDL).sql](TASK%203%20DATABASE%20&%20TABLE%20CREATION%20%28DDL%29).sql) to create the database and schema.
3. Run the script in [TASK 4 DATA PREPARATION & MANIPULATION (DML).sql](TASK%204%20DATA%20PREPARATION%20&%20MANIPULATION%20%28DML%29).sql) to insert and update records.
4. Run the script in [TASK 5 BUSINESS SQL QUERIES (SELECT & JOINs).sql](TASK%205%20BUSINESS%20SQL%20QUERIES%20%28SELECT%20&%20JOINs%29).sql) to execute the reporting queries.

## Result

This project demonstrates a complete SQL-based database lifecycle: design, structure, data management, and business reporting using a realistic library scenario.

## Notes

All files in this repository are part of the completed ITI assignment and are ready to be reviewed or reused for learning and practice.

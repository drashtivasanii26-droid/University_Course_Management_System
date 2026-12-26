 <div align="center">

# 🎓 University Course Management System

[![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![SQL](https://img.shields.io/badge/SQL-Database-orange?style=for-the-badge&logo=databricks&logoColor=white)](https://en.wikipedia.org/wiki/SQL)
[![Status](https://img.shields.io/badge/Project-Completed-success?style=for-the-badge)](https://github.com/)

</div>

---

## 👨‍💻 Author / Developer

### **Drashti Vasani**

---

## 📑 Quick Navigation

| No. | Topic | Description |
|:---:|:---|:---|
| 01 | [👨‍💻 Author / Developer](#-author--developer) | Project Developer |
| 02 | [🎯 Project Objectives](#-project-objectives) | Main Project Goals |
| 03 | [💎 Project Highlights](#-project-highlights) | Key Features |
| 04 | [🧰 Technology Stack](#-technology-stack) | Technologies Used |
| 05 | [🗺️ Database Architecture](#️-database-architecture) | Database Relationships |
| 06 | [▶️ How to Run the Project](#️-how-to-run-the-project) | Project Execution Steps |
| 07 | [⚙️ Core SQL Operations](#️-core-sql-operations) | CRUD Operations |
| 08 | [🚀 Advanced SQL Concepts](#-advanced-sql-concepts) | Advanced SQL Queries |
| 09 | [📋 Complete Execution Output](#-complete-execution-output) | SQL Execution Results |
| 10 | [📁 Project Structure](#-project-structure) | Files and Folders |

---

## 🎯 Project Objectives

The main objective of this project is to develop a structured University Course Management System using MySQL. It helps manage university departments, students, courses, instructors, and enrollment records through relational database operations.

- 🗄️ Create and manage a relational database using MySQL.
- 🧩 Design five interconnected database tables.
- 🔐 Implement Primary Key and Foreign Key constraints.
- 🔄 Perform complete CRUD operations on all tables.
- 🔗 Retrieve related information using SQL Joins.
- 📊 Analyze records using aggregate functions.
- 🧠 Apply subqueries and advanced SQL techniques.
- 🛡️ Maintain data consistency and referential integrity.

### 💎 Project Highlights

| Feature | Description |
|---|---|
| 🏛️ Database | `University_Course_Management` |
| 📦 Tables | 5 interconnected tables |
| 🔄 CRUD Operations | Create, Read, Update & Delete |
| 🔗 Relationships | Primary Keys & Foreign Keys |
| 📊 Data Analysis | Aggregate Functions and Subqueries |
| ⚡ Advanced SQL | Joins, Window Functions and CASE |

---

## 🧰 Technology Stack

| Technology | Purpose |
|---|---|
| 🐬 MySQL | Database Management |
| 📜 SQL | Query Execution |
| 🔑 Constraints | Data Integrity |
| 🧮 SQL Functions | Data Analysis |
| 📝 Markdown | Documentation |

---

## 🗺️ Database Architecture

The system follows a relational database structure with five connected entities. Each table stores specific information and connects with related tables using Primary Keys and Foreign Keys.

**Database Tables:**

1. **Departments** – Stores department details.
2. **Students** – Stores student information.
3. **Courses** – Stores course details and department references.
4. **Instructors** – Stores instructor information and department references.
5. **Enrollments** – Maintains student and course enrollment records.

```mermaid
flowchart TD
    A[🏛️ Departments] --> B[📚 Courses]
    A --> C[👩‍🏫 Instructors]
    D[🎓 Students] --> E[📝 Enrollments]
    B --> E

    style A fill:#243B55,color:#fff
    style B fill:#34495E,color:#fff
    style C fill:#34495E,color:#fff
    style D fill:#243B55,color:#fff
    style E fill:#6C3483,color:#fff
```

---

## ▶️ How to Run the Project

Follow these steps to execute the University Course Management System.

### Step 1 — Install MySQL

Install MySQL Server 8.0 or above on your computer.

### Step 2 — Open MySQL

Open MySQL Command Line Client and log in using your MySQL password.

### Step 3 — Open the Project Folder

Locate the downloaded project folder containing the SQL file.

### Step 4 — Open the SQL File

Open `University_Course_Management_System.sql` in MySQL Workbench or any SQL editor.

### Step 5 — Execute the SQL Script

Run the complete SQL script to create the database, tables, insert records, and execute the SQL queries.

### Step 6 — Select the Database

Execute the following command:

```sql
USE University_Course_Management;
```

### Step 7 — Verify Database Tables

Run the following command to display all five tables:

```sql
SHOW TABLES;
```

### Step 8 — View Table Records

Use SELECT queries to display the records from each table.

```sql
SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;
```

### Step 9 — Check Execution Output

Refer to `Output.txt` to view the SQL commands' execution results.

**The University Course Management System is now ready to use!**

---

## ⚙️ Core SQL Operations

This project implements all four basic database operations on the five tables.

**01 — CREATE**

Create database tables and insert new records.

**02 — READ**

Retrieve and display records using SELECT statements.

**03 — UPDATE**

Modify existing student, course, department and instructor information.

**04 — DELETE**

Remove records while maintaining foreign key relationships.

---

## 🚀 Advanced SQL Concepts

The project also demonstrates advanced SQL concepts for retrieving, filtering, analyzing, and managing relational data.

- 🔗 INNER JOIN & LEFT JOIN
- 📊 GROUP BY & HAVING
- 🧮 COUNT(), AVG() & MAX()
- 🔍 Nested Subqueries
- 📅 YEAR(), CURDATE() & DATE_SUB()
- ✂️ CONCAT()
- 🪟 Window Functions
- 🏷️ CASE Statements
- 🛠️ ALTER TABLE

---

## 📋 Complete Execution Output

📄 The complete MySQL execution log is available in the `Output.txt` file.

[📄 View Complete SQL Execution Output](./Output.txt)

---

## 📁 Project Structure

```text
University_Course_Management/
│
├── University_Course_Management_System.sql
├── Output.txt
└── README.md
```

---

```text
                                         ✨ Thank You ✨
```
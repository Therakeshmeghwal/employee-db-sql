# 🗄️ Employee Database - SQL Project

A structured SQL project built on MySQL demonstrating core to advanced database concepts using a real-world employee management scenario.

---

## 📁 Project Structure

```
employee-db-sql/
│
├── README.md          → Project overview (this file)
├── schema.sql         → Database and table creation
├── data.sql           → Sample data insertion
├── queries.sql        → 15 SQL queries (Q1–Q15)
└── views.sql          → Database views
```

---

## 🗂️ Database Schema

### Tables

| Table        | Description                              |
|--------------|------------------------------------------|
| `department` | Stores department ID and name            |
| `employee`   | Employee details with salary and location|
| `project`    | Project ID and name                      |
| `workhours`  | Maps employees to projects with hours    |

### Entity Relationship

```
department ──< employee >── workhours >── project
```

---

## 📋 Sample Data

- **9 Departments** → HR, Sales, Engineering, Finance, Marketing, IT, Operations, Support, Management  
- **10 Employees** → Locations across Mumbai, Delhi, Pune, Bangalore, Chennai, Hyderabad  
- **5 Projects** → Banking App, HR Portal, E-Commerce Website, CRM System, Payroll System  

---

## 🔍 Queries Covered (Q1–Q15)

| # | Topic | Concepts Used |
|---|-------|---------------|
| Q1 | Employee locations | `SELECT` |
| Q2 | Department-wise salary update | `UPDATE`, `CASE WHEN` |
| Q3 | Employee–project mapping | `JOIN` (3 tables) |
| Q4 | Hours worked per project per employee | `JOIN`, `GROUP BY`, `SUM` |
| Q5 | Employees not on any project | `NOT IN`, Subquery |
| Q6 | Project with maximum hours | Subquery, `MAX` |
| Q7 | Department-wise salary view | `CREATE VIEW`, `JOIN` |
| Q8 | Employee-project details view | `CREATE VIEW`, `JOIN` |
| Q9 | Employees who worked > 20 hours | `WHERE` filter, `JOIN` |
| Q10 | Classify employees by job title | `CASE WHEN` |
| Q11 | Employees on multiple projects | `GROUP BY`, `HAVING`, `COUNT` |
| Q12 | Rank employees by total hours | `RANK()`, Window Function |
| Q13 | Employees above average hours | Nested Subquery, `HAVING`, `AVG` |
| Q14 | Promote Engineering employees | `UPDATE`, Conditional `WHERE` |
| Q15 | Department with highest avg salary | `AVG`, `ORDER BY`, `LIMIT` |

---

## 🛠️ Concepts Demonstrated

- ✅ DDL → `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY`
- ✅ DML → `INSERT`, `UPDATE`
- ✅ DQL → `SELECT` with filters, joins, aggregates
- ✅ Joins → `INNER JOIN` across 3 tables
- ✅ Subqueries → correlated and nested
- ✅ Aggregate Functions → `SUM`, `AVG`, `COUNT`, `MAX`
- ✅ Window Functions → `RANK() OVER()`
- ✅ Views → reusable virtual tables
- ✅ CASE WHEN → conditional logic
- ✅ GROUP BY + HAVING

---

## ▶️ How to Run

1. Make sure **MySQL** is installed on your machine
2. Open MySQL Workbench or terminal
3. Run the files **in this order**:

```sql
source schema.sql;
source data.sql;
source views.sql;
source queries.sql;
```

Or run them all together:

```sql
source schema.sql;
source data.sql;
source views.sql;
source queries.sql;
```

---

## 💡 Tools Used

- **Database**: MySQL 8.x
- **Client**: MySQL Workbench / CLI
- **Language**: SQL

---

## 👤 Author

**[Rakesh Meghwal]**  
[https://www.linkedin.com/in/rakesh-meghwal-ba843831a/]  
[https://github.com/Therakeshmeghwal]

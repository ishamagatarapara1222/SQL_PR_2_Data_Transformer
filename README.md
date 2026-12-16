# SQL_PR_2_Data_Transformer

 <div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0F172A,50:1D4ED8,100:7C3AED&height=220&section=header&text=DATA%20TRANSFORMER&fontSize=48&fontColor=ffffff&fontAlignY=38&desc=Transforming%20Raw%20Data%20Into%20Meaningful%20Insights&descAlignY=58&descSize=16&animation=fadeIn" width="100%"/>

# ⚡ DATA TRANSFORMER

### SQL-Based Data Transformation & Analysis Project

<p>
  <img src="https://img.shields.io/badge/Database-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white"/>
  <img src="https://img.shields.io/badge/Language-SQL-blue?style=for-the-badge&logo=databricks&logoColor=white"/>
  <img src="https://img.shields.io/badge/Project-Data%20Analysis-8B5CF6?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Status-Completed-22C55E?style=for-the-badge"/>
</p>

<p>
  <b>Clean • Transform • Analyze • Understand</b>
</p>

</div>

---

## 📌 About The Project

**Data Transformer** is a MySQL-based database project designed to practice and demonstrate important SQL concepts used in real-world data management and analysis.

The project focuses on retrieving, joining, transforming, cleaning, and analyzing data from multiple tables.

It uses three interconnected tables:

- **Customers** – Stores customer information.
- **Orders** – Stores customer order details.
- **Employees** – Stores employee information and salary details.

By using different SQL queries, this project demonstrates how raw database records can be transformed into meaningful and useful information.

## 🎯 Project Objectives

- Understand database creation and table relationships.
- Retrieve related information using different JOIN operations.
- Work with nested queries and subqueries.
- Extract and format date values.
- Clean and manipulate text data.
- Calculate running totals and rankings.
- Apply conditional logic using CASE statements.
- Analyze employee salaries and order discounts.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Database Management System |
| SQL | Data Querying and Transformation |
| MySQL Workbench | Writing and Executing SQL Queries |
| GitHub | Project Hosting and Version Control |

---

## 🗄️ Database Structure

**Database Name:** `data_transformer`

The project contains three main tables.

### 1. Customers Table

Stores customer-related information.

| Column | Data Type | Description |
|---|---|---|
| CustomerID | INT (PK) | Unique customer ID |
| FirstName | VARCHAR(50) | Customer first name |
| LastName | VARCHAR(50) | Customer last name |
| Email | VARCHAR(100) | Customer email |
| RegistrationDate | DATE | Registration date |

### 2. Orders Table

Stores order information and connects orders with customers.

| Column | Data Type | Description |
|---|---|---|
| OrderID | INT (PK) | Unique order ID |
| CustomerID | INT (FK) | References Customers |
| OrderDate | DATE | Date of order |
| TotalAmount | DECIMAL(10,2) | Total order amount |

### 3. Employees Table

Stores employee information.

| Column | Data Type | Description |
|---|---|---|
| EmployeeID | INT (PK) | Unique employee ID |
| FirstName | VARCHAR(50) | Employee first name |
| LastName | VARCHAR(50) | Employee last name |
| Department | VARCHAR(50) | Employee department |
| HireDate | DATE | Joining date |
| Salary | DECIMAL(10,2) | Employee salary |

### 🔗 Table Relationship

```text
       CUSTOMERS
           |
           | CustomerID
           |
           | 1
           |
           | Many
         ORDERS


       EMPLOYEES
     (Independent Table)
```

**Relationship:** One customer can place multiple orders, while each order belongs to one customer.

---

## 📚 SQL Concepts & Query Explanation

This project contains **17 SQL queries** covering different database operations.

### 🔹 1. INNER JOIN

Combines records from Customers and Orders where matching CustomerID values exist in both tables.

**Purpose:** Display customers who have placed orders along with their order details.

### 🔹 2. LEFT JOIN

Returns all customers, including customers who have not placed any orders.

**Purpose:** Identify all customers and their associated orders.

### 🔹 3. RIGHT JOIN

Returns all orders and their matching customer information.

**Purpose:** Display every order with its customer details.

### 🔹 4. FULL OUTER JOIN

Uses LEFT JOIN, RIGHT JOIN and UNION to combine matching and unmatched records from both tables.

**Purpose:** Display all customers and all orders in one result.

*Note: MySQL does not directly support FULL OUTER JOIN, so UNION is used.*

### 🔹 5. Subquery – Customers With Above-Average Orders

Finds customers who have placed orders with an amount greater than the average order amount.

**Concepts:** Nested SELECT, AVG(), IN.

### 🔹 6. Subquery – Employees With Above-Average Salary

Displays employees whose salaries are higher than the average salary of all employees.

**Concepts:** Subquery, AVG(), WHERE.

### 🔹 7. Extract Year and Month

Uses YEAR() and MONTH() to extract the year and month from OrderDate.

**Purpose:** Make date-based analysis easier.

### 🔹 8. Calculate Difference Between Dates

Uses DATEDIFF() and CURDATE() to calculate how many days have passed since each order.

### 🔹 9. Format Dates

Uses DATE_FORMAT() to convert dates into a readable format.

**Example:** `2023-07-01` → `01-Jul-2023`

### 🔹 10. CONCAT – Full Name

Combines FirstName and LastName into a single FullName column.

**Example:** John + Doe → John Doe

### 🔹 11. REPLACE – String Replacement

Uses REPLACE() to change the name John into Jonathan in the query output.

**Note:** This query does not permanently update the database.

### 🔹 12. UPPER() and LOWER()

Converts FirstName into uppercase and LastName into lowercase.

**Purpose:** Understand string formatting functions.

### 🔹 13. TRIM() – Remove Extra Spaces

Uses TRIM() to remove unnecessary spaces from the beginning and end of email addresses.

**Purpose:** Clean inconsistent text data.

### 🔹 14. Running Total

Uses the SUM() window function with OVER() to calculate a continuously increasing order total.

**Purpose:** Understand cumulative calculations.

### 🔹 15. RANK() – Order Ranking

Ranks orders based on TotalAmount in descending order.

**Purpose:** Identify the highest-value orders.

### 🔹 16. CASE – Discount Calculation

Applies different discounts according to order amounts.

| Order Amount | Discount |
|---|---|
| Above 1000 | 10% |
| Above 500 | 5% |
| 500 or below | No Discount |

The query also calculates the final amount after applying the discount.

### 🔹 17. CASE – Employee Salary Category

Categorizes employee salaries into three groups.

| Salary | Category |
|---|---|
| 60000 or above | High |
| 40000 to 59999.99 | Medium |
| Below 40000 | Low |

**Purpose:** Understand conditional classification using CASE.

---

## 📊 Key SQL Functions Covered

| SQL Function / Concept | Usage |
|---|---|
| INNER JOIN | Matching records |
| LEFT JOIN | All left-table records |
| RIGHT JOIN | All right-table records |
| UNION | Combine query results |
| Subquery | Nested SQL queries |
| AVG() | Calculate average |
| YEAR() | Extract year |
| MONTH() | Extract month |
| DATEDIFF() | Difference between dates |
| DATE_FORMAT() | Format dates |
| CONCAT() | Combine strings |
| REPLACE() | Replace text |
| UPPER() | Convert to uppercase |
| LOWER() | Convert to lowercase |
| TRIM() | Remove extra spaces |
| SUM() OVER() | Running total |
| RANK() | Rank records |
| CASE | Conditional logic |

---

## 🚀 How to Run This Project

Follow these simple steps to execute the project on your computer.

**Step 1:** Install MySQL Server and MySQL Workbench.

**Step 2:** Open MySQL Workbench and connect to your local MySQL server.

**Step 3:** Create a new SQL query tab.

**Step 4:** Copy the complete SQL code from the project file.

**Step 5:** Execute the complete script.

**Step 6:** Refresh the Schemas panel and open `data_transformer`.

**Step 7:** Execute individual SELECT queries to explore their results.

### Database Creation

```sql
CREATE DATABASE IF NOT EXISTS data_transformer;

USE data_transformer;
```

---

## 💡 What I Learned

While developing this project, I practiced:

- Creating databases and relational tables.
- Working with Primary Keys and Foreign Keys.
- Understanding different JOIN operations.
- Writing nested SQL queries.
- Using built-in SQL functions.
- Cleaning and transforming data.
- Applying conditional statements.
- Performing analytical calculations using window functions.
- Understanding how SQL helps in real-world data analysis.

---

## 🔮 Future Improvements

Some features that can be added in future versions:

- Add more sample customer and employee records.
- Create additional analytical queries.
- Generate department-wise salary reports.
- Analyze monthly sales trends.
- Create interactive dashboards using Python.
- Connect the database with a data visualization tool.

---

## 👩‍💻 Author

**Isha Magatarapara**

🎓 Computer Engineering Student

💻 Interested in SQL, Python, Artificial Intelligence, Machine Learning and Data Science.

<p>
  <a href="https://github.com/">
    <img src="https://img.shields.io/badge/GitHub-Profile-181717?style=for-the-badge&logo=github"/>
  </a>
</p>

---

<div align="center">

### ⭐ If you find this project useful, consider giving it a star!

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:7C3AED,50:1D4ED8,100:0F172A&height=120&section=footer&animation=fadeIn" width="100%"/>

**Turning Data Into Insights, One Query at a Time.** ⚡

</div>

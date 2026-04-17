# 🚀 MySQL Data Analysis & Transformation Project

## 📌 Overview

This project demonstrates advanced **SQL querying, data transformation, and analytical techniques** using MySQL on a simulated business dataset.

It goes beyond basic querying by solving **real-world business problems** such as:

* Identifying high-value customers
* Ranking sales performance
* Applying dynamic discount logic
* Analyzing time-based trends

---

## 🎯 Business Problem

Companies need to:

* Track customer purchasing behavior 📈
* Identify top-performing orders 💰
* Reward high-value customers 🎁
* Monitor employee performance 👨‍💼

This project simulates how SQL is used to **extract insights from raw transactional data**.

---

## 🧠 Key Skills Demonstrated

* 🔗 Joins (INNER, LEFT, RIGHT, FULL OUTER via UNION)
* 📊 Aggregations & Subqueries
* 🧮 Window Functions (RANK, Running Total)
* 📅 Date Manipulation & Formatting
* 🔤 String Operations
* ⚡ Conditional Logic (CASE statements)
* 📈 Analytical Thinking & Data Interpretation

---

## 🏗️ Database Structure

### 📂 Tables Used:

* **Customers** → Customer details
* **Orders** → Transaction data
* **Employees** → Employee salary data

---

## 🔄 Project Workflow

```mermaid
flowchart TD
    A[Raw Data Tables] --> B[Data Cleaning]
    B --> C[Joins & Relationships]
    C --> D[Filtering & Subqueries]
    D --> E[Transformations]
    E --> F[Advanced Analytics]
    F --> G[Business Insights]
```

---

## 📊 Key Insights Derived

* 💡 High-value customers were identified using **above-average order filtering**
* 💡 Top orders were ranked using **window functions**
* 💡 Revenue trends were analyzed using **date extraction**
* 💡 Discount strategies were simulated using **CASE logic**
* 💡 Running totals helped visualize **cumulative revenue growth**

---

## 📸 SQL Implementation & Outputs

### 🔹 INNER & LEFT JOIN (Customer-Order Mapping)

![JOIN Queries](Screenshots/q1-q2.png)

👉 Combines customer and order data to understand relationships.

---

### 🔹 RIGHT JOIN & FULL OUTER JOIN

![JOIN Advanced](Screenshots/q3-q4.png)

👉 Ensures no data loss while merging datasets.

---

### 🔹 Subquery – High Value Customers

![Subquery](Screenshots/q5.png)

👉 Identifies customers spending above average — useful for targeting.

---

### 🔹 Employee Salary Analysis + Date Extraction

![Employee + Date](Screenshots/q6-q7.png)

👉 Detects high-performing employees and extracts time-based insights.

---

### 🔹 Date Difference Analysis

![Date Diff](Screenshots/q8.png)

👉 Measures recency of orders — useful for retention analysis.

---

### 🔹 Date Formatting

![Date Format](Screenshots/q9.png)

👉 Converts raw dates into readable business formats.

---

### 🔹 String Functions (Data Cleaning)

![String Ops](Screenshots/q10-q11.png)

👉 Creates clean, usable outputs like full names.

---

### 🔹 Additional Queries

![More Queries](Screenshots/q12-q13.png)

---

### 🔹 Window Functions (Running Total & Ranking)

![Window Functions](Screenshots/q14-q15.png)

👉 Tracks cumulative revenue and ranks top orders.

---

### 🔹 CASE Statement (Discount Logic)

![CASE](Screenshots/q16.png)

👉 Simulates real-world pricing strategies.

---

### 🔹 Additional Output

![Extra](Screenshots/q17.png)

---

## 📊 Base Tables

### Customers

![Customers](Screenshots/sc1.png)

### Orders

![Orders](Screenshots/sc2.png)

### Employees

![Employees](Screenshots/sc3.png)

---

## ⚙️ How to Run

```sql
SOURCE DataTransformer.sql;
```

Or manually:

1. Open MySQL Workbench / CLI
2. Run queries step-by-step

---

## 📁 Project Structure

```
📦 SQL-Data-Analysis-Project
 ┣ 📂 Screenshots
 ┣ 📄 DataTransformer.sql
 ┗ 📄 README.md
```

---

## 🧪 Sample Business Use Cases

* Customer Segmentation
* Revenue Analysis
* Discount Strategy Optimization
* Employee Performance Analysis
* Sales Trend Monitoring

---

## 🏆 Why This Project Stands Out

* ✅ Combines **SQL + Business Thinking**
* ✅ Demonstrates **real-world analytics workflows**
* ✅ Includes **advanced SQL (window functions, subqueries)**
* ✅ Clean, structured, and recruiter-friendly
* ✅ Visual proof with query outputs

---

## 🚀 Future Improvements

* Add Power BI / Tableau dashboard 📊
* Automate reporting pipeline ⚡
* Add stored procedures & indexing 🚀
* Convert into real-time analytics project

---

## 👤 Author

**Dash**
Aspiring Data Analyst | SQL • Excel • Data Visualization

---

## ⭐ Support

If you found this project useful, consider giving it a ⭐ on GitHub!

---

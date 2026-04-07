# 🎬 DVD Rental Business Analysis (PostgreSQL)

## 📌 Project Overview

This project analyzes a DVD rental business database using PostgreSQL.

The goal is to explore business operations and uncover insights related to:

* Customer spending behavior
* Film catalog characteristics
* Staff performance
* High-value customers
* Geographic distribution of customers

---

## 🎯 Problem Statement

A DVD rental business generates large amounts of transactional and catalog data.
Analyzing this data helps answer key business questions such as:

* Who are the most valuable customers?
* Which films are most common or short in duration?
* How does staff performance vary?
* What are the patterns in pricing and ratings?

---

## 📂 Dataset Information

* **Database Name:** dvdrental
* **File:** `dvdrental.tar`
* **Type:** PostgreSQL database backup
* **Tables Used:** film, customer, payment, address, actor, film_actor, staff, and related tables

---

## 🛠 Tools Used

* PostgreSQL
* SQL
* Git
* GitHub

---

## 🧠 Key SQL Concepts Used

* `SELECT`, `WHERE`
* `DISTINCT`
* `ORDER BY`, `LIMIT`
* `COUNT`, `SUM`, `AVG`
* `GROUP BY`, `HAVING`
* `INNER JOIN`
* `ILIKE` (pattern matching)
* `CASE` statements
* Aggregate analysis

---

## ⚙️ Data Processing & Analysis Steps

1. Explored dataset structure and key attributes
2. Retrieved customer and film information using filters
3. Analyzed film catalog (length, rating, pricing)
4. Performed customer payment analysis
5. Evaluated staff performance
6. Identified high-value and loyal customers
7. Performed search-based queries (titles, names, locations)
8. Analyzed actor-film relationships
9. Built rating distribution summary

---

## 📊 Analysis Performed

### 🔹 Film Catalog Analysis

* Rental rates available
* Shortest films
* Films with specific ratings and conditions

### 🔹 Customer & Payment Analysis

* Payment transactions above a threshold
* Unique districts where customers live
* Customer spending behavior

### 🔹 Staff Performance

* Number of transactions handled by each staff member

### 🔹 Customer Value Analysis

* Top 5 customers by total spend
* Loyal customers with high transaction counts
* Customers spending above thresholds

### 🔹 Search & Targeting

* Films starting with specific letters
* Customers filtered by name and address conditions
* Emails linked to specific locations

### 🔹 Actor & Film Analysis

* Movies featuring a specific actor

### 🔹 Rating Distribution

* Count of films by rating (G, PG, PG-13, R, NC-17)

---

## 📈 Key Insights

* High-value customers can be identified using total spending and frequency.
* Staff performance varies based on number of transactions handled.
* Film catalog shows diversity in pricing, ratings, and duration.
* Customer location data can be used for regional targeting.
* Actor-film relationships can support recommendation systems.

---

## 📁 Project Structure

```text
dvd-rental-business-analysis-postgresql/
├── data/
│   └── dvdrental.tar
├── sql/
│   └── dvd_rental_business_analysis.sql
├── docs/
│   └── schema_diagram.png
└── README.md
```

---

## ▶️ How to Set Up and Run the Project

### Step 1: Install PostgreSQL

Download and install PostgreSQL from the official website.

---

### Step 2: Create Database

Open PostgreSQL and run:

```sql
CREATE DATABASE dvdrental;
```

---

### Step 3: Load the Dataset (IMPORTANT)

#### ✅ Option A: Using pgAdmin (Recommended)

1. Open **pgAdmin**
2. Right-click on `dvdrental` database
3. Click **Restore**
4. Select file:

```text
data/dvdrental.tar
```

5. Click **Restore**

---

#### ✅ Option B: Using Command Line

Run:

```bash
pg_restore -U postgres -d dvdrental path_to_dvdrental.tar
```

👉 Example:

```bash
pg_restore -U postgres -d dvdrental D:\Project\data\dvdrental.tar
```

---

### Step 4: Run SQL Queries

1. Open file:

```text
sql/dvd_rental_business_analysis.sql
```

2. Execute queries step-by-step
3. View results in PostgreSQL

---

### ⚠️ Notes

* Ensure PostgreSQL service is running
* Update file paths based on your system
* Use correct username/password

---

## 👨‍💻 Author

**Niraj Nishar**

---

## ⭐ If you like this project

Give it a star on GitHub ⭐

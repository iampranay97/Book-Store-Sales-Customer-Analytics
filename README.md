# Book Store Sales & Customer Analytics using PostgreSQL

## Project Overview

This project analyzes bookstore sales data using PostgreSQL to identify customer purchasing behavior, top-performing books, sales trends, and inventory insights.

The goal is to demonstrate SQL skills commonly used by Data Analysts, including joins, aggregations, window functions, CTEs, and customer segmentation.

---

## Dataset

The project uses three datasets:

### Customers

* customer_id
* name
* email
* phone
* city
* country

### Books

* book_id
* title
* author
* genre
* published_year
* price
* stock

### Orders

* order_id
* customer_id
* book_id
* order_date
* quantity
* total_amount

---

## Tools Used

* PostgreSQL
* GitHub

---

## SQL Concepts Demonstrated

* Joins
* Aggregate Functions
* GROUP BY
* HAVING
* ORDER BY
* Window Functions (RANK)
* CTEs
* CASE WHEN
* COALESCE
* Date Functions

----

## Key KPIs

  KPI                          Value
  
Total Revenue           -     $75,628.66

Total Books Sold        -          2,697

Total Orders            -            500

Average Order Value     -        $151.26

Unique Customers        -            307

---

## Business Questions Answered

### 1. Who are the top revenue-generating customers?
Kim Turner was the highest-spending customer, contributing $1,398.90 in revenue. Other top customers included Jonathon Strickland ($1,080.95) and Carrie Perez ($1,052.27).

### 2. Which book generates the highest sales?
"Realigned multi-tasking installation" was the best-selling book with 28 units sold, followed by "Implemented encompassing conglomeration" with 27 units sold.

### 3. Which book generates the highest revenue?
"Integrated secondary access" generated the highest revenue of $1104.69, followed by "Multi-tiered responsive parallelism" and "Switchable modular moratorium."

### 4. How does the business perform overall?
The bookstore generated $75,628.66 in total revenue from 500 orders, selling 2,697 books to 307 unique customers.

### 5. How do sales change over time?
Sales revenue fluctuated throughout the analyzed period. The highest monthly revenue was recorded in May 2023 with $5,110.81, while the lowest was in December 2024 with $865.58. Revenue generally ranged between $2,000 and $5,000 per month, indicating varying seasonal or demand-driven sales patterns.

### 6. Which customers is most valuable to the business?
The analysis identified a group of high-value customers who contributed significantly more revenue than the average customer. Kim Turner was the highest-spending customer with total spending of $1,398.90.

### 7. Which author contributes the most revenue?
Sheena Harris generated the highest revenue among all authors, contributing $1,104.69.

### 8. Which books require inventory attention?
The following books showed negative remaining stock values, indicating that orders exceeded the recorded inventory and immediate inventory review or restocking may be required:

Title                               	                Remaining_stock
Pre-emptive intangible adapter	                                -18
Expanded local infrastructure	                                  -16
Re-contextualized real-time Graphic Interface 	                -14
Balanced dynamic project                                        -14
Monitored 24/7 groupware                                        -13

---

## Project Screenshots

Screenshots are available in the Screenshots folder.

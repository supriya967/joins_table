# SQL JOINs – Explanation

## 📘 Overview

This project demonstrates how different types of SQL JOINs work in MySQL using two related tables — `customer` and `orderss`.  
A JOIN combines data from multiple tables based on a related column, usually a primary and foreign key relationship.

---

## 🔗 Types of SQL JOINs

### 🟩 INNER JOIN

- Returns **only the matching rows** from both tables.
- Rows that don’t have a match in either table are excluded.
- Useful when you want to see data that exists in **both** tables.

**Example:** Show customers who have placed orders.

---

### 🟦 LEFT JOIN

- Returns **all rows from the left table** and matching rows from the right table.
- If there’s no match, it will still show the left table data with `NULL` in right table columns.
- Useful to find records in the left table **without matches** in the right table.

**Example:** Show all customers and their orders — even customers who haven’t placed any order yet.

---

### 🟧 RIGHT JOIN

- Returns **all rows from the right table** and matching rows from the left table.
- If there’s no match, it will show `NULL` for left table columns.
- Useful to find records in the right table **without matching data** in the left table.

**Example:** Show all orders, even those without a valid customer.

---

### 🟨 FULL JOIN (Simulated)

- Combines the results of both **LEFT** and **RIGHT** joins.
- Returns **all rows** when there is a match in either left or right table.
- MySQL doesn’t support FULL JOIN directly, but it can be simulated using `UNION`.

**Example:** Show all customers and all orders — whether they match or not.

---

## 💡 Important Note

If both tables (`customer` and `orderss`) have matching `customer_id` values for all records,  
then **INNER JOIN, LEFT JOIN, and RIGHT JOIN will return the same result**,  
because every record has a match on both sides.

To see the difference:

- Add a customer who has no orders.
- Or remove an order’s matching customer (if foreign key constraints are disabled).

---

**Supriya Priyadarsani Pati**  
Explained SQL JOIN operations for better understanding of data relationships in relational databases.

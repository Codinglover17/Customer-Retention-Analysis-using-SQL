# 📊 Customer Retention Analysis using SQL

## 🧠 Project Overview

This project analyzes customer retention using SQL by identifying repeat customers and calculating retention rate.

---

## 🎯 Objective

To understand customer behavior and measure how many users return after their first purchase.

---

## ⚙️ Methodology

Customer retention is defined as:

👉 Customers who make more than one purchase

The analysis is based on order history data to track repeat behavior.

---

## 📂 Dataset Used

### 1. `sales.customers`

* `customerid`
* `firstname`
* `lastname`

### 2. `sales.orders`

* `customerid`
* `orderid`
* `orderdate`

---

## 📈 Key Metrics

### 🔹 First Purchase Date

Identifies when a customer first interacted with the product.

### 🔹 Repeat Customers

Customers who placed more than one order.

### 🔹 Retention Rate

Percentage of customers who returned to make additional purchases.

---

## 🔍 Analysis Performed

* First purchase identification using MIN(orderdate)
* Repeat customer detection using COUNT
* Retention classification using CASE
* Retention rate calculation

---

## 💡 Key Insights

* Repeat customers indicate product satisfaction
* Retention is a strong indicator of long-term business success
* Higher retention leads to increased customer lifetime value

---

## 🛠 Tools Used

* SQL Server (SSMS)

---

## 🚀 How to Run

1. Open SQL Server Management Studio (SSMS)
2. Load tables: `sales.customers`, `sales.orders`
3. Run queries from `retention_analysis.sql`

---

## 📌 Conclusion

This project demonstrates how SQL can be used to analyze customer behavior and measure retention, which is a key metric for product and business growth.

---

## ⭐ Future Improvements

* Add cohort analysis (monthly retention)
* Track retention over time
* Combine with CLV for deeper insights

---

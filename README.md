# SQL_zepto-data-analysis-project
This is e-commerce inventory dataset scraped from Zepto — one of India’s fastest-growing quick-commerce startups. This project simulates real analyst workflows, from raw data exploration to business-focused data analysis.
# Zepto Product Analysis – SQL Project

## 📌 Project Overview
Performed an end-to-end business insights and pricing analysis on Zepto product data using SQL to understand discount strategies, inventory status, revenue potential, and value-for-money products.

---

## 🛠 Tools & Technologies
- PostgreSQL
- pgAdmin
- GitHub

---

## 📂 Dataset Description
The dataset contains product-level information with the following key fields:

- `category` – Product category  
- `name` – Product name  
- `mrp` – Maximum Retail Price  
- `discountPercent` – Discount percentage  
- `discountedSellingPrice` – Price after discount  
- `availableQuantity` – Available stock  
- `outOfStock` – Stock status (TRUE/FALSE)  
- `weightInGms` – Product weight  
- `quantity` – Quantity per pack  

---

## 🔍 Work Done in This Project

### 1️⃣ Exploratory Data Analysis (EDA)
- Counted the total number of records in the dataset
- Viewed a sample of the dataset to understand structure and content
- Checked for null values across all columns
- Identified distinct product categories available in the dataset
- Compared in-stock vs out-of-stock product counts
---
### 2️⃣ Data Cleaning
- Identified and removed rows where MRP or discounted selling price was zero
- Converted mrp and discountedSellingPrice from paise to rupees for consistency and readability 
---

### 3️⃣ Business Analysis
- Found top 10 best-value products based on discount percentage
- Identified high-MRP products that are currently out of stock
- Estimated potential revenue for each product category
- Filtered expensive products (MRP > ₹500) with minimal discount
- Ranked top 5 categories offering highest average discounts
- Calculated price per gram to identify value-for-money products
- Grouped products based on weight into Low, Medium, and Bulk categories
- Measured total inventory weight per product category 
- Most expensive products by MRP  
- Average MRP per category  
- Products with high discount percentages  
- Average discount per category  
- Products with highest absolute discount value  
- Categories with low average discounts  
- Out-of-stock products  
- Stock availability checks  

All queries were written using **clean SQL**, including:
- `GROUP BY`
- `HAVING`
- Aggregate functions
- Derived columns
- Sorting and filtering logic

---
### Thank you for checking out this proejct!


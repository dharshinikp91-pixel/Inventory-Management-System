# Inventory Management Analytics System

## End-to-End Data Analytics Project

### Developed By

**Priyadharshini**

---

## Technology Stack

- MySQL
- SQL
- Python
- Pandas
- NumPy
- Power BI

---

## Project Type

End-to-End Data Analytics Project

---

## Version

1.0

---

## Date

July 2026

# Table of Contents

1. Project Overview
2. Business Problem
3. Project Objectives
4. Technology Stack
5. System Architecture
6. Database Design
7. Database Schema
8. Table Description
9. Database Relationships
10. Sample Data Generation
11. SQL Analysis
12. Python Data Analysis
13. Power BI Dashboard
14. DAX Measures
15. Business Insights
16. Challenges Faced
17. Future Enhancements
18. Conclusion

# 1. Project Overview

The Inventory Management Analytics System is an end-to-end Data Analytics project designed to simulate a real-world inventory management solution for an industrial tools company.

The project demonstrates the complete analytics workflow, starting from database design and data generation to business intelligence reporting using Power BI.

The system manages inventory, purchases, sales, customers, vendors, and products while providing meaningful business insights through SQL queries, Python analysis, and interactive dashboards.

This project was developed as a portfolio project to demonstrate practical skills in MySQL, SQL, Python, and Power BI.

# 2. Business Problem

Organizations that manage inventory handle thousands of products, vendors, and customer transactions every day.

Without an efficient analytics system, it becomes difficult to answer important business questions such as:

- Which products are selling the most?
- Which customers generate the highest revenue?
- Which vendors supply the highest purchase value?
- What is the current inventory value?
- Which products require restocking?
- How does sales performance change over time?

Manual reporting is time-consuming and may not provide timely insights.

This project addresses these challenges by building an integrated analytics solution that combines database management, SQL analysis, Python-based data processing, and Power BI dashboards.

# 3. Project Objectives

The primary objectives of this project are:

- Design a normalized relational database.
- Generate realistic inventory and sales data using Python.
- Store and manage data using MySQL.
- Perform business analysis using SQL.
- Conduct exploratory data analysis (EDA) using Python.
- Develop interactive dashboards using Power BI.
- Present business insights that support data-driven decision making.

The project demonstrates the complete lifecycle of a typical Data Analytics solution.

# 4. Technology Stack

| Technology | Purpose |
|------------|---------|
| MySQL | Database Management System |
| SQL | Data Querying and Analysis |
| Python | Data Generation & Analysis |
| Pandas | Data Cleaning & Manipulation |
| NumPy | Numerical Operations |
| Power BI | Business Intelligence Dashboard |
| CSV | Sample Data Storage |
| GitHub | Version Control & Portfolio |

# 5. System Architecture

The project follows an end-to-end analytics workflow.

```

Python Scripts
↓

CSV Files

↓

MySQL Database

↓

SQL Analysis

↓

Power BI Dashboard

↓

Business Insights

```

### Workflow Explanation

1. Python scripts generate realistic sample data.
2. Generated data is stored as CSV files.
3. CSV files are imported into MySQL.
4. SQL queries are used for analytical reporting.
5. Power BI connects directly to MySQL.
6. Interactive dashboards provide business insights.

# 6. Database Design

## Introduction

The Inventory Management Analytics System is built using a relational database in MySQL. The database is designed using normalization principles to eliminate redundancy, improve data consistency, and maintain data integrity.

The database consists of **15 related tables**, categorized into **Master Tables** and **Transaction Tables**.

The design closely follows a real-world inventory management process used in manufacturing, retail, and industrial supply companies.

---

## Master Tables

Master tables store relatively static information that is referenced by transaction tables.

| Table | Description |
|---------|-------------|
| Categories | Stores product categories |
| Brands | Stores product brands |
| UOM | Stores units of measurement |
| Vendors | Stores supplier information |
| Customers | Stores customer information |
| Items | Stores product master details |
| Inventory | Stores current stock available |

---

## Transaction Tables

Transaction tables store day-to-day business activities.

### Purchase Process

| Table | Description |
|---------|-------------|
| Purchase Orders | Purchase orders issued to vendors |
| Purchase Order Items | Products included in each purchase order |
| Purchase Bills | Bills received from vendors |
| Purchase Bills Items| Products included in each Bills |

### Sales Process

| Table | Description |
|---------|-------------|
| Sales Orders | Orders received from customers |
| Sales Order Items | Products included in each sales order |
| Sales Invoices | Final invoices generated |
| Sales Invoice Items | Products included in each invoice |

---

## Database Statistics

| Parameter | Value |
|-----------|-------|
| Database | inventory_management_analysis |
| Total Tables | 15 |
| Master Tables | 7 |
| Transaction Tables | 8 |
| Primary Keys | 14 |
| Foreign Keys | 12+ |
| Sample Products | 100 |
| Vendors | 50 |
| Customers | 100 |

The database is designed to support inventory tracking, purchase management, sales management, customer management, vendor management, and business analytics.

# 7. Database Schema

The Inventory Management database follows a normalized relational model.

The schema is organized into three major business areas:

## Product Management

Categories
↓

Items

↓

Inventory

Brands

↓

Items

UOM

↓

Items

---

## Purchase Management

Vendors

↓

Purchase Orders

↓

Purchase Order Items

↓

Purchase Bills

↓

Purchase Bills Items


---

## Sales Management

Customers

↓

Sales Orders

↓

Sales Order Items

↓

Sales Invoices

↓

Sales Invoice Items

---

The schema ensures that every business transaction can be traced from the master records to individual purchase and sales transactions.

# 8. Table Description

## Categories

Stores different product categories.

Example:

- Hand Tools
- Power Tools
- Bearings
- Safety Equipment

Primary Key:

Category_ID

---

## Brands

Stores manufacturer information.

Example:

- Bosch
- Taparia
- SKF
- Makita

Primary Key:

Brand_ID

---

## UOM

Stores units of measurement.

Example:

- Nos
- Box
- Set
- Kg

Primary Key:

UOM_ID

---

## Vendors

Stores supplier information.

Contains:

- Vendor Name
- Contact Person
- Phone
- Email
- GST Number

Primary Key:

Vendor_ID

---

## Customers

Stores customer information.

Contains:

- Customer Name
- Contact Person
- Phone
- Address
- GST Number

Primary Key:

Customer_ID

---

## Items

Stores all products.

Contains:

- Item Name
- Category
- Brand
- Buying Price
- Selling Price
- Reorder Level

Primary Key:

Item_ID

Foreign Keys:

Category_ID

Brand_ID

UOM_ID

---

## Inventory

Stores current stock quantity.

Contains:

- Current Stock
- Last Updated

Primary Key:

Inventory_ID

Foreign Key:

Item_ID

---

## Purchase Orders

Stores vendor purchase orders.

Contains:

- PO Number
- Vendor
- Order Date
- Expected Delivery Date
- Status

Primary Key:

Purchase_Order_ID

---

## Purchase Order Items

Stores products purchased in each order.

Contains:

- Item
- Quantity
- Unit Price
- Total Price

Primary Key:

Purchase_Order_Item_ID

---

## Purchase Bills

Stores bills received from vendors.

Contains:

- Bill Number
- Vendor
- Purchase Order
- Total Amount
- Payment Status

Primary Key:

Purchase_Bill_ID

---

## Purchase Bills Items

Stores products received from vendors.

Contains:

- Quantity
- Unit Price
- Total Price

Primary Key:

Purchase_bill_Item_ID

---

## Sales Orders

Stores customer orders.

Contains:

- Customer
- Order Date
- Delivery Date
- Status

Primary Key:

Sales_Order_ID

---

## Sales Order Items

Stores products sold in each order.

Contains:

- Item
- Quantity
- Unit Price
- Total Price

Primary Key:

Sales_Order_Item_ID

---

## Sales Invoices

Stores finalized customer invoices.

Contains:

- Invoice Number
- Customer
- Total Amount
- Payment Status

Primary Key:

Sales_Invoice_ID

---

## Sales Invoice Items

Stores products included in each invoice.

Contains:

- Quantity
- Unit Price
- Total Price

Primary Key:

Sales_Invoice_Item_ID

# 9. Database Relationships

The database uses Primary Keys and Foreign Keys to establish relationships between tables.

## Relationship Summary

Categories (1) ------ (M) Items

Brands (1) ------ (M) Items

UOM (1) ------ (M) Items

Items (1) ------ (1) Inventory

Vendors (1) ------ (M) Purchase Orders

Purchase Orders (1) ------ (M) Purchase Order Items

Items (1) ------ (M) Purchase Order Items

Purchase Orders (1) ------ (M) Purchase Bills

Customers (1) ------ (M) Sales Orders

Sales Orders (1) ------ (M) Sales Order Items

Items (1) ------ (M) Sales Order Items

Sales Orders (1) ------ (M) Sales Invoices

Sales Invoices (1) ------ (M) Sales Invoice Items

Items (1) ------ (M) Sales Invoice Items

These relationships maintain referential integrity and ensure that every purchase and sales transaction is linked to the correct master records.

# 10. Database Normalization

The database is designed using normalization principles.

## First Normal Form (1NF)

- Atomic values
- No repeating groups

## Second Normal Form (2NF)

- Non-key attributes depend on the entire primary key.
- Separate transaction item tables are used to avoid redundancy.

## Third Normal Form (3NF)

- Category, Brand, Vendor, Customer, and UOM details are stored in separate master tables.
- Items reference these tables using foreign keys.
- This reduces data duplication and improves consistency.

### Benefits

- Reduced data redundancy
- Improved data integrity
- Easier maintenance
- Better query performance
- Simplified reporting

# 11. SQL Analysis

## Introduction

SQL was used to retrieve, analyze, and summarize business data stored in the MySQL database.

The queries were designed to answer common business questions related to inventory, sales, purchasing, customers, vendors, and product performance.

The analysis involved the use of:

- SELECT statements
- INNER JOIN
- Aggregate Functions
- GROUP BY
- ORDER BY
- HAVING
- LIMIT
- Date Functions

---

## Business Queries Implemented

### Sales Analysis

- Total Sales
- Monthly Sales Trend
- Top 10 Customers
- Top 10 Selling Products
- Category-wise Sales
- Payment Status Summary

### Purchase Analysis

- Total Purchase Value
- Vendor Purchase Summary
- Purchase Trend
- Purchase Order Summary

### Inventory Analysis

- Current Inventory Value
- Low Stock Items
- Inventory Quantity
- Reorder Analysis

### Customer Analysis

- Customer-wise Revenue
- Top Revenue Customers

### Vendor Analysis

- Vendor-wise Purchase Value
- Vendor Performance

---

## SQL Concepts Demonstrated

The project demonstrates the practical use of:

- Primary Keys
- Foreign Keys
- Table Joins
- Aggregate Functions
- Data Filtering
- Sorting
- Grouping
- Business Reporting

The SQL queries were written to simulate real-world reports used by inventory managers and business analysts.

# 12. Python Data Generation

## Purpose

Since real business data was not available, Python scripts were developed to generate realistic sample data.

The generated data follows relational integrity, ensuring that all foreign key relationships remain valid after importing into MySQL.

---

## Files Generated

The Python scripts generated data for:

- Items
- Inventory
- Purchase Orders
- Purchase Order Items
- Purchase Bills
- Purchase Bills Items
- Sales Orders
- Sales Order Items
- Sales Invoices
- Sales Invoice Items

---

## Advantages

Python automation reduced manual data entry and made it possible to create hundreds of related records quickly and accurately.

The generated data closely resembles a real inventory management system used in industry.

---

## Libraries Used

- Pandas
- NumPy
- Random
- Datetime

---

## Output

The scripts exported the generated data into CSV files, which were later imported into MySQL for further analysis and reporting.

# 13. Python Exploratory Data Analysis (EDA)

## Objective

Python was also used to perform Exploratory Data Analysis (EDA) on the generated inventory data.

The objective of the analysis was to understand sales patterns, inventory levels, customer purchases, and vendor performance before building the Power BI dashboard.

---

## Analysis Performed

- Total Sales Analysis
- Total Purchase Analysis
- Inventory Analysis
- Customer Sales Analysis
- Vendor Purchase Analysis
- Category-wise Sales
- Monthly Sales Trend
- Low Stock Identification

---

## Data Processing

Using Pandas, the following operations were performed:

- Reading CSV files
- Merging datasets
- Grouping records
- Summarizing data
- Filtering records
- Calculating totals

---

## Benefits

EDA helped verify data consistency and identify useful business insights before visualization in Power BI.

# 14. Power BI Dashboard

## Overview

Power BI was used to transform the analytical data into an interactive business dashboard.

The dashboard enables users to monitor inventory, purchases, sales, customers, and vendors through visual reports.

Power BI was connected directly to the MySQL database to retrieve data for reporting.

---

## Dashboard Components

### KPI Cards

The dashboard includes the following Key Performance Indicators (KPIs):

- Total Sales
- Total Purchase
- Inventory Value
- Expected Profit
- Total Customers
- Total Vendors

---

### Charts

The dashboard contains the following visualizations:

- Monthly Sales Trend
- Category-wise Sales
- Top 10 Products
- Top 10 Customers
- Vendor Purchase Summary
- Payment Status Distribution
- Low Stock Items

---

### Interactive Filters

Users can filter the dashboard using:

- Category
- Brand
- Vendor
- Customer
- Invoice Date

---

## Business Benefits

The dashboard enables management to:

- Monitor business performance
- Track inventory levels
- Identify best-selling products
- Analyze customer purchasing patterns
- Evaluate vendor purchases
- Make data-driven decisions

# 15. DAX Measures

To support the Power BI dashboard, several DAX measures were created.

## Measures Created

- Total Sales
- Total Purchase
- Inventory Value
- Expected Sales Value
- Expected Profit
- Profit Percentage
- Total Customers
- Total Vendors
- Total Items
- Current Stock
- Total Quantity Sold
- Total Quantity Purchased

These measures provide real-time business metrics and update dynamically when dashboard filters are applied.

# 16. Business Insights

The completed dashboard provides valuable insights into business operations.

Examples include:

- Identification of top-performing products.
- Recognition of high-value customers.
- Vendor purchase analysis.
- Current inventory valuation.
- Monthly sales performance.
- Payment status monitoring.
- Low-stock identification for inventory replenishment.

These insights enable faster and more informed business decisions.

# 17. Challenges Faced

Several practical challenges were encountered during the project.

### Database Design

Designing a normalized database with multiple related tables.

### Data Generation

Generating realistic sample data while maintaining foreign key relationships.

### MySQL Import

Matching Python-generated CSV columns with the MySQL table structure.

### SQL Queries

Writing analytical queries using multiple table joins and aggregate functions.

### Power BI

Creating accurate relationships between tables and designing meaningful dashboards using DAX measures.

Each challenge was resolved through testing, validation, and iterative improvements.

# 18. Future Enhancements

The project can be further enhanced by implementing:

- Live MySQL data refresh in Power BI
- Sales forecasting using Machine Learning
- Inventory demand prediction
- Automatic low-stock alerts
- Supplier performance scorecards
- User authentication
- Role-based dashboards

# 19. Conclusion

The Inventory Management Analytics System demonstrates the complete lifecycle of a modern data analytics project.

The project integrates database design, SQL querying, Python automation, data analysis, and Power BI visualization into a single business solution.

Through this project, practical experience was gained in relational database design, data generation, SQL analytics, exploratory data analysis, dashboard development, and business reporting.

The project successfully demonstrates the ability to transform raw data into actionable business insights using industry-standard analytics tools.
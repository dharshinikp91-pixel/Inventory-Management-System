# 📦 Inventory Management Analytics System

## 📖 Project Overview

The **Inventory Management Analytics System** is an end-to-end Data Analytics project developed to demonstrate how business data can be managed, analyzed, and visualized using **MySQL, SQL, Python, and Power BI**.

This project simulates a real-world inventory management system used by an industrial tools company. It covers the complete business workflow from maintaining inventory records to generating business insights through interactive dashboards.

---

# 🎯 Project Objectives

- Design a normalized relational database.
- Generate realistic sample business data using Python and sql.
- Perform business analysis using SQL.
- Conduct Exploratory Data Analysis (EDA) using Python (Pandas).
- Build an interactive Power BI dashboard for business decision-making.

---

# 🛠️ Technology Stack

| Technology | Purpose |
|------------|---------|
| MySQL | Database Management |
| SQL | Data Analysis |
| Python | Data Generation & EDA |
| Pandas | Data Manipulation |
| NumPy | Numerical Operations |
| Power BI | Dashboard & Visualization |
| Excel / CSV | Sample Data Storage |

---

# 📂 Project Structure

```
Inventory Management System
│
├── Database
├── SQL
├── Data
├── Python
├── Power BI
├── Documentation
├── Images
├── README.md
└── requirements.txt
```

---

# 🗄️ Database Design

The database consists of **15 relational tables**.

## Master Tables

- Categories
- Brands
- UOM
- Vendors
- Customers
- Items
- Inventory

## Transaction Tables

### Purchase

- Purchase Orders
- Purchase Order Items
- Purchase Bills
- Purchase Bills Items

### Sales

- Sales Orders
- Sales Order Items
- Sales Invoices
- Sales Invoice Items

---

# 🔗 Database Relationships

The project uses **Primary Keys** and **Foreign Keys** to maintain referential integrity.

Examples:

- One Category → Many Items
- One Brand → Many Items
- One Vendor → Many Purchase Orders
- One Customer → Many Sales Orders
- One Item → Many Sales Transactions

---

# 🐍 Python Implementation

Python was used for:

- Generating realistic sample data
- Creating 100 inventory items
- Generating purchase transactions
- Generating sales transactions
- Inventory analysis
- Customer analysis
- Vendor analysis
- Exporting analytical reports

Libraries Used:

- Pandas
- NumPy

---

# 💻 SQL Analysis

Business queries include:

- Total Sales
- Total Purchase
- Inventory Value
- Top 10 Customers
- Top 10 Products
- Monthly Sales
- Vendor Purchase Summary
- Category-wise Sales
- Low Stock Items
- Profit Analysis

---

# 📊 Power BI Dashboard

The dashboard contains:

### KPI Cards

- Total Sales
- Total Purchase
- Inventory Value
- Expected Profit
- Total Customers
- Total Vendors

### Charts

- Monthly Sales Trend
- Category-wise Sales
- Top 10 Products
- Top 10 Customers
- Vendor Purchase Summary
- Payment Status
- Low Stock Items

### Interactive Filters

- Category
- Brand
- Vendor
- Customer
- Invoice Date

---

# 📈 Key Business Insights

The dashboard helps answer business questions such as:

- Which products generate the highest sales?
- Which customers contribute the most revenue?
- Which vendors have the highest purchase value?
- What is the current inventory value?
- Which items require replenishment?
- How is sales performance changing over time?

---

# 📷 Dashboard Preview

> Add your Power BI dashboard screenshot here.

Example:

```
Images/Dashboard.png
```

---

# 🚀 How to Run the Project

### 1. Clone the Repository

```bash
git clone <repository-url>
```

### 2. Create the Database

Run:

- 01_Create_Database.sql
- 02_Create_Tables.sql

### 3. Import CSV Files

Import all CSV files from the **Data** folder into MySQL.

### 4. Run Python Scripts

Execute the scripts inside the **Python** folder to generate sample data and perform EDA.

### 5. Open Power BI

Open:

```
Power BI/Inventory_Management_Dashboard.pbix
```

Refresh the data connection to MySQL if required.

---

# 📚 Skills Demonstrated

- Database Design
- SQL
- Data Cleaning
- Exploratory Data Analysis (EDA)
- Data Modeling
- DAX
- Dashboard Development
- Business Intelligence
- Inventory Analytics

---

# 👩‍💻 Developed By

**Priyadharshini**

Data Analyst Portfolio Project

---
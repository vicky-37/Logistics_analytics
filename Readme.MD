# 🚚 Logistics Analytics System (SQL + Power BI)

## 📌 Overview

This project simulates a real-world **logistics and supply chain analytics system** built using PostgreSQL and Power BI.
It models the complete workflow from **customer orders → shipments → deliveries → payments**, and transforms raw data into meaningful business insights.

The project focuses on combining:

* Database design
* Backend logic (procedures & triggers)
* Analytical querying
* Business intelligence visualization

---

## 🧱 Tech Stack

* **Database:** PostgreSQL
* **Development Tool:** VS Code (SQLTools)
* **Visualization:** Power BI

---

## 🗂️ Project Structure

```
logistics-sql-project/
│
├── sql/
│   ├── schema.sql          # Table definitions
│   ├── sample_data.sql     # Test data
│   ├── analytics.sql       # Analytical queries
│   ├── views.sql           # BI-ready views
│   ├── procedures.sql      # Business logic (stored procedures)
│   └── triggers.sql        # Automation & validation
│
├── powerbi/
│   └── dashboard.pbix
│
├── docs/
│   └── dashboard.png
│
└── README.md
```

---

## 🧠 Database Design

The system is designed using normalized relational tables:

* **customers** – customer information
* **orders** – purchase records
* **shipments** – logistics tracking
* **deliveries** – delivery assignment
* **delivery_agents** – agent details
* **warehouses** – storage hubs
* **payments** – transaction records

### 🔗 Relationships

* One customer → many orders
* One order → one shipment
* One shipment → one delivery
* One order → many payments

---

## ⚙️ Backend Logic (Advanced SQL)

### 🔹 Stored Procedures

Implemented procedures to simulate real backend operations:

* **update_payment_status**
  Updates payment and automatically updates order status

* **assign_delivery_agent**
  Assigns delivery agent with validation checks

👉 These procedures mimic API-level business logic in real systems.

---

### ⚡ Triggers

Automated workflows and data validation:

* **Order Status Automation**
  Automatically updates order status when shipment is marked as delivered

* **Payment Validation**
  Prevents invalid entries such as negative payment amounts

👉 Ensures consistency and integrity at the database level.

---

## 📊 Analytics & Insights

Key SQL queries include:

* Monthly revenue trends
* Top customers by spending
* Shipment delay analysis
* Warehouse performance
* Payment success rate

---

## 📦 Views (BI Integration Layer)

To simplify dashboard integration, reusable views were created:

* `monthly_revenue_view`
* `top_customers_view`
* `shipment_status_view`
* `warehouse_performance_view`
* `payment_summary_view`

👉 These act as a clean data layer for BI tools.

---

## 📈 Power BI Dashboard

The dashboard provides a structured overview of business performance:

### 🟦 KPIs

* Total Revenue
* Total Orders
* Delivered Orders
* Payment Success Rate

### 🟩 Trends

* Monthly Revenue Growth

### 🟨 Operations

* Shipment Status Distribution
* Warehouse Performance

### 🟥 Financial Insights

* Payment Status Breakdown

---

## 📸 Dashboard Preview

*(Added screenshot in `/docs/dashboard.png`)*
![dashboard](docs/dashboard.png)

---

## 🚀 How to Run

### 1. Create Database

```
CREATE DATABASE logistics_analytics;
```

### 2. Execute SQL Files (in order)

* schema.sql
* sample_data.sql
* procedures.sql
* triggers.sql
* analytics.sql
* views.sql

---

### 3. Connect Power BI

* Connect to PostgreSQL
* Import views
* Build visuals

---

## 🧠 Key Learnings

* Designing normalized relational databases
* Implementing backend logic using SQL procedures
* Automating workflows using triggers
* Writing efficient analytical queries
* Building BI dashboards from structured data

---

## 🔮 Future Improvements

* Add indexing for performance optimization
* Introduce product-level data modeling
* Implement real-time data pipelines
* Enhance dashboard with advanced DAX and drilldowns

---


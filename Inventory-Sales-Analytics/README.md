# 📊 Inventory & Sales Analytics Dashboard

## 📌 Project Overview
This project is an end-to-end data analytics case study focused on analyzing **sales performance, purchasing behavior, and inventory health**.  
The solution uses **PostgreSQL** for data storage and **Power BI** for data modeling, DAX calculations, and interactive visualizations.

The dashboard helps identify top-performing brands, seasonal sales trends, overstock risks, and inventory inefficiencies.

---

## 🎯 Business Objectives
- Analyze total sales and quantity sold across brands
- Track opening and closing inventory accurately
- Compare purchases vs sales to detect overstocking
- Identify slow-moving inventory
- Support data-driven inventory and procurement decisions

---

## 🛠 Tools & Technologies
- **Power BI** – Data modeling, DAX, dashboards
- **PostgreSQL** – Database and SQL queries
- **SQL** – Data cleaning and analysis
- **DAX** – Advanced measures for inventory snapshots

---

## 📂 Dataset Description
The project uses multiple datasets representing different business processes:

| Table | Description |
|------|------------|
| `sales_clean` | Transaction-level sales data |
| `purchases` | Purchase and procurement data |
| `beg_inventory` | Opening inventory snapshot |
| `end_inventory` | Closing inventory snapshot |

---

## 🧮 Key Metrics & DAX Logic
- **Total Sales**
- **Quantity Sold**
- **Opening Inventory**
- **Closing Inventory**
- **Total Purchases**
- **Stock Difference**

Advanced DAX techniques such as `TREATAS` were used to correctly apply sales context to inventory snapshot tables.

---

## 📊 Dashboard Features
- KPI cards for quick performance overview
- Sales by Brand analysis
- Monthly Sales Trend visualization
- Purchases vs Sales comparison
- Inventory Health table highlighting stock differences
- Interactive filtering by brand and time

---

## 📁 Repository Structure
```
Inventory-Sales-Analytics/
│
├── README.md
├── Inventory_Sales_Analysis_PowerBI.pbix
├── Inventory_Sales_Data_Analytics_Full_Content_Presentation.pptx
│
├── sql/
│   ├── create_tables.sql
│   ├── data_cleaning.sql
│   └── analysis_queries.sql
│
└── screenshots/
    ├── dashboard_overview.png
    └── inventory_health.png
```

---

## 🚀 Business Impact
- Helps identify overstocked and slow-moving products
- Improves alignment between purchasing and sales
- Supports better inventory planning and cost optimization
- Provides actionable insights for business stakeholders

---

## 👤 Author
**Harish Gouda**  
MCA Student | Aspiring Data Analyst  
Skills: Power BI, SQL, PostgreSQL, DAX, Data Visualization

---

## 📬 Contact
- LinkedIn: https://linkedin.com/in/harishgouda20
- GitHub: https://github.com/harishgg20

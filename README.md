# lnt--Northwind-Dataset--sql-powerbi-dashboard
SQL and Power BI dashboard built during my 6-month L&amp;T internship.

# Northwind Sales & Operations Analysis — SQL & Power BI

End-to-end SQL querying and interactive Power BI reporting built on the Microsoft Northwind Traders sample database (1996–1998) during my 6-month L&T internship (shared with permission).

## Headline KPIs
- **Total Sales:** $1,265,793.04 (`$1.2657930395M`)
- **Total Orders:** 830
- **Total Quantity Sold:** 51,317 (`51K`)
- **Total Customers:** 91
- **Average Order Value:** $1,525.05 (`$1.5250519K`)
- **Orders per Customer:** 9.12
- **Sales YoY %:** 1.79
- **On-Time Delivery %:** 0.96

## Dashboard Pages

### 1. Overview (Executive Sales)
Revenue, order volume, YoY trend, top products, shipping countries, and category share.
![Overview](screenshots/overview.png)

### 2. Product and Category analysis
Category sales and stock-value treemap/bar views, discontinued product split, and reorder status alerts (`Below Reorder` vs. `OK`).
![Product and Category analysis](screenshots/Product%20and%20Category%20analysis.png)

### 3. Customer Insights
Sales, quantity sold, average order value, orders per customer, and dynamic field parameter slicing across category, company, product, and employee name.
![Customer Insights](screenshots/customer%20insights.png)

### 4. Employee Performance
Monthly sales trends, total orders handled, job titles, and reporting structure across employees.
![Employee Performance](screenshots/employee%20performance.png)

### 5. Shipping & Logistics
On-time delivery rate, average delivery days by shipper (`United Package`, `Speedy Express`, `Federal Shipping`), monthly freight totals, and late-shipment tracking.
![Shipping & Logistics](screenshots/shipping%20and%20logistics.png)

### 6. Customer Detail
Drill-through breakdown of orders, quantity sold, average order value, and total sales by employee, company, and category.
![Customer Detail](screenshots/customer%20details.png)

### 7. Product Detail
Drill-through inventory and sales view showing units in stock, reorder levels, suppliers, total sales, and stock status per product.
![Product Detail](screenshots/product%20detail.png)

### 8. Read Me Page
In-report documentation covering the dataset source, data model relationships, and page guide.
![Read Me Page](screenshots/readme%20page.png)

## Files Included
- `northwind_NeCdxd.pbix` — Interactive Power BI Desktop report
- `Assi_northwind_queries_XiTwvw.sql` — SQL scripts covering filtering, aggregations, joins, subqueries, stored procedures, and user-defined functions
- `screenshots/` — PNG previews of each dashboard page

## SQL Highlights
- **Customers, Products & Orders:** Filtering, `CASE` logic, stock reorder checks, monthly/yearly trends, and discount tiers
- **Joins & Subqueries:** Multi-table joins across Orders, Customers, Employees, Suppliers, Categories, and Territories, plus `DENSE_RANK()` and self-joins
- **Stored Procedures & Functions:** Parameterized lookups, `TRY...CATCH` CRUD procedures, `OUTPUT` revenue calculations, and scalar/table-valued functions

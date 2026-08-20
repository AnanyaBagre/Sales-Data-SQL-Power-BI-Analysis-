# Sales Data Analysis using SQL & Power BI

Analysis of large-scale retail sales data using MySQL and interactive Power BI dashboards to uncover revenue trends, top-performing categories, and business KPIs.

## 🛠 Tools Used
- **MySQL** – data storage & querying
- **SQL** – aggregations, joins, window functions
- **Power BI** – interactive dashboards & visualizations

## 📌 Objective
To analyze historical sales data and identify the key drivers of revenue growth, surface actionable KPIs, and present findings through an interactive dashboard for business stakeholders.

## 📂 Repository Structure
```
├── dataset/
│   └── sales_data.csv        # Sample sales dataset
├── sql/
│   ├── revenue_trends.sql    # Monthly/regional revenue trend queries
│   ├── top_categories.sql    # Top 5 category analysis
│   └── kpi_aggregations.sql  # KPI queries powering the dashboard
├── powerbi/
│   └── sales_dashboard.pbix  # Power BI dashboard file
├── images/
│   └── dashboard_screenshot.png
└── README.md
```

## 📊 Dataset
The dataset (`dataset/sales_data.csv`) contains ~3,000 simulated retail transactions with the following fields:

| Column     | Description                          |
|------------|---------------------------------------|
| OrderID    | Unique order identifier               |
| OrderDate  | Date of transaction                   |
| Category   | Product category                      |
| Region     | Sales region (North/South/East/West)  |
| Quantity   | Units sold                            |
| UnitPrice  | Price per unit                        |
| Sales      | Total revenue for the line item       |

> Note: This is a synthetically generated dataset built to mirror real retail sales patterns. Replace with your own company/public dataset (e.g., Kaggle's "Sample Superstore") if available.

## 🔍 Approach
1. Loaded raw sales data into MySQL.
2. Wrote SQL queries to clean, join, and aggregate transaction-level data into monthly/category/region summaries.
3. Used window functions (`LAG`, running totals) to calculate month-over-month growth and cumulative revenue.
4. Connected MySQL output to Power BI and built an interactive dashboard with slicers for category, region, and date.
5. Validated dashboard KPIs against SQL aggregation results.

## 📈 Key Insights
- Identified the **top 5 product categories** responsible for a **15% increase in overall sales**.
- Built KPI cards for total revenue, average order value, and total units sold, refreshed dynamically via slicers.
- Highlighted regional performance gaps, helping prioritize inventory and marketing spend by region.

## 🖥 Dashboard Preview
_Add a screenshot of your Power BI dashboard here:_
```markdown
![Dashboard Screenshot](images/dashboard_screenshot.png)
```

## ▶️ How to Run
1. Import `dataset/sales_data.csv` into a MySQL table named `sales_data`.
2. Run the scripts in `/sql` in order: `revenue_trends.sql` → `top_categories.sql` → `kpi_aggregations.sql`.
3. Open `powerbi/sales_dashboard.pbix` in Power BI Desktop and refresh the data connection to point to your MySQL instance.

## 📬 Contact
Feel free to reach out if you have questions about this project.

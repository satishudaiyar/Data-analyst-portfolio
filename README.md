# 📊 Data Analyst Portfolio

A collection of data analysis projects built using **Python**, **SQL (MySQL)**, and **Power BI**.

---

## 👤 About Me

I am a fresher data analyst with hands-on experience in data cleaning, exploratory data analysis, SQL querying, and building interactive dashboards. This portfolio showcases projects I built to develop real-world data analysis skills.

---

## 🗂️ Projects

### 1. 🐍 Retail Sales — EDA with Python
**Folder:** `python-eda/`

**Tools:** Python, Pandas, Matplotlib, Seaborn

**What I did:**
- Loaded and explored a retail sales dataset with **12,575 rows and 11 columns**
- Checked and handled **null values** using median imputation
- Checked and confirmed **zero duplicate rows**
- Fixed data types — converted date column from object to datetime, numeric columns using `pd.to_numeric()`
- Recalculated `Total Spent = Quantity × Price Per Unit` for data integrity
- Created visualizations — revenue distribution, revenue by category, monthly trend
- Exported cleaned dataset to CSV

**Key Skills:** Data cleaning, EDA, null handling, type conversion, visualization

---

### 2. 🗄️ Food Delivery Sales — SQL Analysis
**Folder:** `sql-analysis/`

**Tools:** MySQL

**What I did:**
- Designed a relational database with **4 tables** — customers, food, restaurant, orders
- Set up **primary keys and foreign keys** to maintain data relationships
- Wrote business analysis queries:
  - Total orders, total quantity sold
  - Sales by payment method and delivery status
  - Orders by member type using `INNER JOIN`
  - Restaurants with low sales using `HAVING`
  - Monthly order trend analysis
  - Multi-table JOIN across 4 tables for Gold member orders
- Used **CTE (WITH clause)** to find food items performing above their category average

**Key Skills:** Database design, joins, aggregations, HAVING, CTEs, business analysis

---

### 3. 📊 Retail Shop Revenue — Power BI Dashboard
**Folder:** `powerbi/`

**Tools:** Power BI

**What I built:**
- Interactive dashboard with **KPI cards** — Total Customers, Total Quantity, Total Revenue
- **Revenue by Category** bar chart
- **Payment Method** donut chart
- **Monthly Revenue Trend** line chart
- **Monthly Quantity** column chart
- **Slicers** for Year, Category, and Payment Method filtering

**Key Skills:** Power BI, DAX basics, data visualization, dashboard design

---

## 🛠️ Tech Stack

| Tool | Usage |
|---|---|
| Python (Pandas) | Data cleaning & EDA |
| Matplotlib / Seaborn | Data visualization |
| MySQL | Database design & querying |
| Power BI | Interactive dashboards |
| Jupyter Notebook | Python development environment |

---

## 📁 Folder Structure

```
data-analyst-portfolio/
│
├── python-eda/
│   └── retail_sales_eda.py
│
├── sql-analysis/
│   └── food_delivery_analysis.sql
│
├── powerbi/
│   └── retail_revenue_dashboard.png
│
└── README.md
```

---

## 🚀 How to Run

**Python Project:**
```bash
pip install pandas matplotlib seaborn
python retail_sales_eda.py
```

**SQL Project:**
```bash
# Open MySQL Workbench or any MySQL client
# Run food_delivery_analysis.sql
```

---

## 📬 Contact

Feel free to connect with me on [LinkedIn](#) or reach out via email.

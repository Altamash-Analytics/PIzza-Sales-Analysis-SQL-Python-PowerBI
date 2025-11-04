# 🍕 Pizza Sales Analysis

## 📋 Project Overview
The **Pizza Sales Analysis** project is designed to analyze transactional data from a pizza store to uncover key insights, trends, and KPIs.  
This analysis supports business decision-making related to **sales, marketing, and operations**.

The project was implemented in **Google Colab** using Python (Pandas, Matplotlib, and Seaborn) for data cleaning, analysis, and visualization.

---

## 🎯 Business Objectives
- Identify overall revenue, total pizzas sold, and number of orders.
- Determine sales distribution by **category, size, and type**.
- Analyze **daily, hourly, and monthly** sales trends.
- Highlight **top 5 best-selling** and **bottom 5 least-selling pizzas**.
- Understand customer behavior through **Average Order Value (AOV)** and **Average Pizza per Order**.
- Present insights through clear and actionable visualizations.

---

## 🧾 Dataset Description
**File:** `pizza_sales.csv`

| Column | Description |
|---------|--------------|
| `pizza_id` | Unique identifier for each pizza |
| `order_id` | Unique identifier for each order |
| `pizza_name_id` | Pizza code or reference ID |
| `pizza_name` | Name of the pizza sold |
| `pizza_category` | Pizza type (Classic, Veggie, Supreme, Chicken) |
| `pizza_size` | Pizza size (S, M, L, XL) |
| `quantity` | Number of pizzas sold per order |
| `order_date` | Date of the order |
| `order_time` | Time of the order |
| `unit_price` | Price per pizza |
| `total_price` | Total sale amount per transaction |
| `pizza_ingredients` | Ingredients used in the pizza |

---

## 📊 Key Performance Indicators (KPIs)
| KPI | Formula | Description |
|------|----------|-------------|
| **Total Revenue** | `SUM(total_price)` | Total income generated |
| **Total Pizzas Sold** | `SUM(quantity)` | Total quantity sold |
| **Total Orders** | `COUNT(DISTINCT order_id)` | Number of unique orders |
| **Average Order Value (AOV)** | `Total Revenue ÷ Total Orders` | Avg spend per order |
| **Average Pizza per Order** | `Total Pizzas Sold ÷ Total Orders` | Order quantity efficiency |

---

## 🧠 Analysis & Visualizations
### 1. **Daily Sales Trend**
Bar/line chart showing total revenue by day of the week — helps identify **busiest days** and optimize staffing.

### 2. **Hourly Trend**
Visualizes sales by hour — useful for **peak hour analysis** and resource planning.

### 3. **Monthly Trend**
Line chart depicting total revenue per month — helps identify **seasonality** and growth/decline patterns.

### 4. **Sales by Category**
Bar chart showing revenue contribution from each pizza category — identifies **top-performing pizza types**.

### 5. **Sales by Pizza Size**
Donut/bar chart comparing revenue share by size — highlights **most popular pizza sizes** (e.g., L contributes highest revenue).

### 6. **Top 5 Best-Selling Pizzas**
Horizontal bar chart of pizzas with the **highest total revenue or quantity sold** — useful for **marketing and promotions**.

### 7. **Bottom 5 Least-Selling Pizzas**
Horizontal bar chart showing least-selling pizzas — helps decide **menu optimization** or discontinuation.

### 8. **Ingredient Analysis**
Analyzes most frequently used ingredients across pizzas to assist **inventory and procurement**.

---

## 💡 Business Questions Answered
- What is the total revenue generated?
- How many pizzas were sold in total?
- Which category and size perform best?
- Which pizzas are top and bottom performers?
- What are the sales trends by day, month, and hour?
- What are the key KPIs (AOV, pizzas per order, etc.)?

---

## 🧰 Tools & Technologies Used
- **Google Colab /**
- **Python** (Pandas, Matplotlib, Seaborn,plotly)
- **Power BI (optional visualization integration)**

---

## 📈 Key Insights
- 🍕 **Large pizzas** generated the highest revenue share (~42%).
- 📆 **Fridays and weekends** recorded peak orders.
- 📈 **Classic pizzas** dominated total sales volume.
- 🕓 Peak order times were **1–2 PM** and **7–9 PM**.
- 📉 A few pizzas had consistent month-over-month decline — potential candidates for menu revision.

---


## 📊 Recommendations
- Focus marketing on **high-performing pizza categories**.
- Optimize menu by **removing low-selling pizzas**.
- Plan **staffing & inventory** based on peak sales hours.
- Regularly monitor KPIs in Power BI for **data-driven decisions**.

---

## 👨‍💻 Author
**Altamash Sahbaz Sheikh**  
_Data Analyst | Python | Power BI | SQL | Excel_  
📍 India  

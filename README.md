# Superstore Sales Analytics — End-to-End Data Project

## Problem Statement

Retail businesses deal with a frustrating paradox — they generate millions in revenue but still bleed money quietly through bad discounting, underperforming product lines, and operational gaps that nobody is tracking closely enough.

This project tries to answer a few honest questions:

- Where exactly is this business losing money, and what's driving it?
- Are the discounts we're offering actually helping sales, or are they just destroying margins?
- Which regions, categories, and customer segments are pulling their weight — and which aren't?
- What does the delivery pipeline look like, and is it healthy enough to scale?

The goal wasn't just to build a dashboard. It was to go through a full analytics pipeline — the kind you'd actually run in a real business setting — and come out the other end with recommendations a manager could act on.

---

## About the Dataset

The dataset used is the **Superstore Sales Dataset**, a widely used retail dataset covering **4 years of transactional data from 2014 to 2017**.

| Detail | Info |
|---|---|
| Records | ~5000 orders |
| Time Period | January 2014 – December 2017 |
| Geography | United States (4 Regions: West, East, Central, South) |
| Categories | Technology, Furniture, Office Supplies |
| Source | Stored and managed in Excel |

**Key fields in the dataset:**

- `Order ID`, `Order Date`, `Ship Date`, `Ship Mode`
- `Customer Name`, `Segment` (Consumer, Corporate, Home Office)
- `Region`, `State`, `City`
- `Category`, `Sub-Category`, `Product Name`
- `Sales`, `Quantity`, `Discount`, `Profit`

The raw data was stored in **Excel** as the primary data layer before being processed downstream.

---

## Tools Used

I structured this as a proper multi-tool pipeline rather than doing everything in one place. Each tool was chosen for a specific job.

| Tool | Role in the Pipeline |
|---|---|
| **Excel** | Raw data storage and initial structuring |
| **SQL** | Data cleaning, processing, and feature engineering |
| **Python (Pandas, NumPy)** | Exploratory Data Analysis and insight extraction |
| **Power BI** | Interactive dashboard and data storytelling |
| **DAX** | Calculated KPIs and custom measures in Power BI |
| **Power Query** | ETL — transforming and loading data into Power BI |

**How the pipeline flows:**

```
Excel (raw data)
    ↓
SQL (clean + feature engineer)
    ↓
Python / Pandas (EDA + insights)
    ↓
Power BI / DAX / Power Query (dashboard)
```

**Feature engineering done in SQL:**
- `delivery_days` — calculated from Order Date to Ship Date
- `loss_flag` — tagged every transaction where profit was negative
- `discount_buckets` — grouped discounts into ranges (0–20%, 20–40%, 40%+) for pattern analysis
- Removed nulls, fixed data types, filtered out anomalous records

---

## About the Visuals

The dashboard is split across **3 pages**, each focused on a different layer of the business.

### Page 1 — Sales Overview

The first page gives you the headline numbers and the big picture trends.

- **KPI Cards** — Total Sales (2.30M), Total Profit (286.40K), Profit Margin (12.47%), Total Orders (5,009)
- **Total Sales by Month** (line chart) — shows clear seasonality with a Q4 spike every year
- **Total Profit by Month** (line chart) — profit doesn't always follow sales, especially in August
- **Sales and Profit by Category** (clustered bar) — compares revenue vs profit across Technology, Furniture, and Office Supplies
- **Sales by Region** (horizontal bar) — West leads, South lags significantly
- **Slicers** — Region, Category, Segment, and Order Date range for full interactivity

### Page 2 — Products & Customers

This page zooms into who is buying and what is selling.

- **Sales by Products** (horizontal bar) — Top 10 products by revenue; Canon imageCLASS leads by a wide margin
- **Sales by Segment** (pie chart) — Consumer (50.56%), Corporate (30.74%), Home Office (18.7%)
- **Sales by Customer** (bar chart) — Top customers ranked; Sean Miller leads at ~$25K
- **Slicers** — Category, Sub-Category, Segment

### Page 3 — Loss Analysis

This is the most important page. It goes after the losses directly.

- **KPI Cards** — Total Loss (-156.13K), Loss Percentage (6.80%), Invalid Deliveries (1,708)
- **Loss Making Sub-Categories** (bar) — Tables (-18K), Bookcases (-3K), Supplies (-1K)
- **Sum of Profit by Discount** (scatter plot) — clearly shows profit turning negative beyond the 0.4 discount mark
- **Product-Level Loss Table** — detailed view of top loss-making products with their discount rates and profit figures
- **Delivery Time Distribution** (histogram) — most deliveries land in 0–20 days, but a long tail stretches all the way to 200 days

---

## Insights

Here's what the data actually said once it was cleaned up and analysed properly.

**1. Discounts above 40% are destroying margin**
The scatter plot on Page 3 makes this undeniable. Every time a discount crosses the 0.4 mark, profit goes negative — across almost every category. This isn't a one-off; it's a pattern.

**2. Tables is a structural loss-maker at -$18K**
This isn't a small rounding issue. Tables is consistently unprofitable and likely has a pricing or procurement problem baked in. Bookcases (-3K) and Supplies (-1K) are also in the red but at a smaller scale.

**3. 1,708 invalid deliveries is a hidden operational crisis**
That's roughly 34% of total orders flagged. Before thinking about scaling order volume, this pipeline needs to be fixed. Invalid deliveries hurt customer retention and inflate operational costs.

**4. The South region is badly underleveraged**
West and East are generating 600K–800K in sales. South is significantly behind. Either the market opportunity isn't being pursued, or the region is simply under-resourced compared to others.

**5. Consumer segment concentration is a risk**
50.56% of all revenue comes from one segment. If Consumer buying behaviour shifts — due to economic conditions, competition, or seasonality — the whole business feels it disproportionately.

**6. Q4 seasonality is strong and predictable**
Sales spike clearly every October–December across all years in the dataset. This is reliable enough to plan around with inventory and promotions.

**7. Profit dips in August despite decent sales**
August consistently shows a profit dip even when sales are reasonable. This suggests heavy discounting or fulfilment cost spikes in that month that aren't reflected in revenue figures alone.

---

## Recommendations

These aren't just observations — they're things a business could actually act on.

**1. Cap discounts at 30–35%**
Beyond that threshold, you're paying customers to buy from you. A discount policy reform — not a budget change — could recover a meaningful chunk of the 6.80% loss rate.

**2. Audit the Tables sub-category immediately**
Either reprice Tables to reflect true cost, renegotiate with suppliers, or consider exiting the sub-category entirely. -$18K in losses from one sub-category is not sustainable.

**3. Fix the delivery validation pipeline before scaling**
1,708 invalid deliveries is too high to ignore. Identify where in the fulfilment process orders are going wrong and fix it before marketing drives more order volume into a broken system.

**4. Invest in the South region**
The demand pattern suggests the South is under-represented, not just underperforming. Targeted sales resources or regional campaigns could unlock meaningful revenue growth.

**5. Diversify beyond the Consumer segment**
Corporate (30.74%) and Home Office (18.7%) are underleveraged. A focused B2B outreach strategy — even a basic one — could rebalance the revenue mix and reduce concentration risk.

**6. Build an inventory plan around Q4**
The seasonality signal is clear and consistent across all 4 years. Planning stock and staffing around Q4 peaks is low-hanging fruit that could directly improve margins during the highest-revenue period.

**7. Investigate August cost structures**
The profit dip in August while sales stay decent suggests either discount-heavy promotions or elevated fulfilment costs. Worth a targeted deep-dive into August-specific order data.

---

## Project Structure

```
├── data/
│   └── superstore_raw.xlsx           # Raw dataset
├── sql/
│   └── cleaning_and_features.sql     # Cleaning + feature engineering queries
├── python/
│   └── eda_insights.ipynb            # EDA notebook (Pandas, NumPy)
├── powerbi/
│   └── superstore_dashboard.pbix     # Power BI dashboard file
└── README.md
```

---

## About Me

- 🔗 LinkedIn: [shubham-jindal123](https://www.linkedin.com/in/shubham-jindal123)
- 💻 GitHub: [shubhamjindal250](https://github.com/shubhamjindal250)

Feel free to connect if you have feedback or just want to talk data.

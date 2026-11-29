
## 📌 Project Overview

Netflix Content Analytics is an end-to-end SQL
project designed to analyze content distribution,
estimated financial performance, and viewership
patterns using MySQL.

The project transforms raw datasets into meaningful
business insights through data cleaning, relational
database design, and advanced SQL queries.

## 🎯 Project Objectives

- Analyze movie and TV show distribution.
- Identify content release trends.
- Analyze countries, genres, actors and ratings.
- Evaluate estimated revenue and profitability.
- Identify high-ROI and loss-making content.
- Analyze viewership and watch-time patterns.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Database management |
| MySQL Workbench | SQL development |
| Microsoft PowerPoint | Project presentation |
| GitHub | Project documentation |

## 📂 Repository Structure

    Netflix-SQL-Analytics/
    ├── Dataset/
    ├── Images/
    ├── Presentation/
    ├── SQL/
    └── README.md

## 📊 Dataset Overview

| Dataset | Records |
|---|---:|
| Netflix Content | 8,807 |
| Netflix Content Costs | 8,807 |
| Netflix Viewership | 8,807 |

[Explore Datasets](Dataset/)

## 🗄️ Database Design

The database consists of three interconnected tables:

- netflix
- netflix_content_costs
- netflix_viewership

All three tables are connected using show_id.

### Entity Relationship Diagram

![ER Diagram](Images/ER_Diagram.png)

## 🧹 Data Cleaning & Preparation

- Handled missing and blank values.
- Identified potential duplicate records.
- Corrected incorrect data types.
- Standardized date formats.
- Corrected misplaced duration values.
- Validated financial data.
- Established primary and foreign keys.
- Created an analytical SQL view.

## 🔄 Project Workflow

    Data Collection
          ↓
    Data Exploration
          ↓
    Data Cleaning
          ↓
    Database Design
          ↓
    SQL Analysis
          ↓
    Business Insights
          ↓
    Dashboard & Presentation

## 💻 SQL Concepts Used

- Aggregate Functions
- GROUP BY and HAVING
- CASE WHEN
- String Functions
- Date Functions
- Joins and Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- ROW_NUMBER and DENSE_RANK
- SQL Views
- Primary and Foreign Keys

## 📋 Business Analysis

The project covers 20 analytical questions:

- 17 mandatory SQL questions
- 3 additional business insights

[View Complete SQL Queries and Solutions](SQL/)

## 📈 Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Content | 8,807 |
| Movies | 6,131 |
| TV Shows | 2,676 |
| Estimated Investment | $884,747M |
| Estimated Revenue | $2,018,014M |
| Estimated Profit | $1,133,267M |
| Estimated Profit Margin | 56.16% |
| Estimated ROI | 128.09% |
| Average Watch Time | 69.61 Minutes |

## 📊 Netflix Analytics Dashboard

![Netflix Dashboard](Images/Netflix_Dashboard.png)

## 🔍 Key Business Insights

### Insight 1: Highest Return on Investment

Inborn Pair recorded the highest estimated ROI
of 9,933.33%.

![ROI Analysis](Images/Insight_1_ROI.png)

### Insight 2: Loss-Making Content

- 603 titles generated estimated losses.
- 6.85% of total content was loss-making.
- 93.15% of content was non-loss-making.
- Black Summer recorded the highest estimated
  loss of $43 million.

![Loss Analysis](Images/Insight_2_Loss_Making.png)

### Insight 3: Movie vs TV Show Profitability

| Metric | Movies | TV Shows |
|---|---:|---:|
| Total Content | 6,131 | 2,676 |
| Total Profit ($M) | 784,996 | 348,271 |
| Average Profit ($M) | 128.04 | 130.15 |

Movies generated higher total estimated profit,
while TV shows generated slightly higher average
estimated profit per title.

![Profitability](Images/Insight_3_Profitability.png)

## 💡 Business Recommendations

- Evaluate content investment using ROI.
- Monitor financially underperforming titles.
- Optimize production and marketing budgets.
- Consider profitability alongside audience engagement.
- Validate unusually high estimated returns.

## 🚀 How to Run the Project

1. Download or clone this repository.
2. Open MySQL Workbench.
3. Create the database and tables.
4. Import the three CSV datasets.
5. Execute the data cleaning queries.
6. Establish table relationships.
7. Create the analytical view.
8. Execute the business analysis queries.

Update local CSV file paths before running
the import statements.

## 📑 Project Presentation

[View Project Presentation](Presentation/)

## 📝 Conclusion

This project demonstrates practical SQL skills,
relational database design, data cleaning,
analytical thinking and business intelligence.

## ⚠️ Disclaimer

This project is created for educational purposes.
Financial and viewership figures are based on
the provided dataset and are not verified
official Netflix financial reports.

The dashboard is a static visualization of
SQL analysis results.

---

<div align="center">

### 👩‍💻 Presented By

## Rutika Waykole

**SQL | Data Analytics | Business Intelligence**

⭐ Star this repository if you find it useful.

</div>

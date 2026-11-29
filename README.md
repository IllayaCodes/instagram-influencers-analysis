# The Follower Count Myth: Why Instagram's Biggest Accounts Aren't the Most Engaging

**200 accounts. 15.48 billion followers. 731.62 billion likes. One question: who actually earns engagement?**
Ranks 1-24 average just 0.89% engagement. Ranks 100-149 average about 2.9%, more than three times higher.
An end-to-end analysis of the 200 most-followed Instagram accounts using **Excel, MySQL, Python and Tableau**.

[![Tableau Public](https://img.shields.io/badge/Tableau%20Public-Live%20Dashboards-1F77B4?logo=tableau&logoColor=white)](https://public.tableau.com/app/profile/sushree.arpita.jena/viz/instagram_influencers/Dashboard1-Overview)
![Excel](https://img.shields.io/badge/Excel-Data%20Cleaning-217346?logo=microsoftexcel&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-Analysis-4479A1?logo=mysql&logoColor=white)
![Python](https://img.shields.io/badge/Python-pandas%20%7C%20seaborn-3776AB?logo=python&logoColor=white)

### 👉 [Open the live interactive dashboards](https://public.tableau.com/app/profile/sushree.arpita.jena/viz/instagram_influencers/Dashboard1-Overview)

![Dashboard 1 - Overview](images/dashboard1_overview.png)

---

## Key findings

| # | Finding | Number |
| --- | --- | --- |
| 1 | Scale of the dataset | **200 influencers, 15.48B followers, 731.62B total likes** |
| 2 | Average 60-day engagement rate | **2.04%** |
| 3 | Bigger accounts do not get proportionally more likes | Followers explain only about **12%** of the variation in average likes (correlation 0.35) |
| 4 | Influence score does not predict engagement | Correlation **-0.07** |
| 5 | Engagement is lowest at the very top | Ranks 1-24 average **0.89%**; ranks 100-149 average about **2.9%** |
| 6 | Smaller accounts can outperform | **12 accounts** under 60M followers have engagement above 5% |
| 7 | Accounts with rising momentum | **13 accounts** get more than 10% more likes on new posts than their average |
| 8 | Where the audience sits | The United States has the most accounts (**66**); Spain has the highest average followers (**about 148M**) |

**In one sentence:** being the biggest does not make an account the most engaging. For brands, mid-sized accounts often give more engagement per follower.

---

## Dashboards

### 1. Overview
KPI tiles, Top 10 accounts by influence score, and the engagement map.

![Dashboard 1](images/dashboard1_overview.png)

### 2. Engagement vs Reach
Followers against average likes, the top 10 accounts by new-post growth, and the distribution of likes.

![Dashboard 2](images/dashboard2_engagement_vs_reach.png)

### 3. Country Analysis
Influencers and average influence score by country, and like-to-follower bubbles.

![Dashboard 3](images/dashboard3_country_analysis.png)

### 4. Deep Dive
Heatmap by rank and country, influence score against engagement, and a boxplot by country.

![Dashboard 4](images/dashboard4_deep_dive.png)

---

## 🛠️ How the project was built

| Step | Tool | What was done |
| --- | --- | --- |
| 1. Clean | **Excel** | Converted text values such as "10.0k" to numbers, handled blanks and "NaN%", filled 62 blank countries as "Unknown", and kept a cleaning log and validation sheet |
| 2. Query | **MySQL 8** | Built a database, loaded the cleaned CSV through a staging table, and ran 6 analysis queries |
| 3. Explore | **Python** (pandas, seaborn, matplotlib) | Correlations and charts |
| 4. Visualise | **Tableau Public** | 4 interactive dashboards |

### SQL queries
| Query | Question answered |
| --- | --- |
| 1 | How are followers distributed by country? |
| 2 | Who are the top 10 by influence score? |
| 3 | What are the average, maximum and minimum engagement rates? |
| 4 | Which accounts under 60M followers have engagement above 5%? |
| 5 | Which accounts get more than 10% above their average likes on new posts? |
| 6 | Which countries have the highest average influence score? |

The script is in [`sql/influencers_sql_project.sql`](sql/influencers_sql_project.sql) and the exported results are in [`sql/results/`](sql/results).

---

## 📁 Repository structure

```
instagram-influencers-analysis/
├── README.md
├── data/        original and cleaned data
├── sql/         MySQL script and exported results (sql/results)
├── python/      chart script (pandas, seaborn) and its charts
├── tableau/     Tableau workbook
├── images/      dashboard screenshots
└── report/      full written report
```

## ▶️ Rerun the SQL
1. Open `sql/influencers_sql_project.sql` in MySQL Workbench.
2. Run it part by part. Part 2 is manual: import `data/influencers_sql.csv` into the staging table with the Table Data Import Wizard.
3. Check the sanity query: **200 rows, 62 Unknown countries, 8 NULL new-post values**.

The Tableau dashboards read the cleaned Excel file, not MySQL.

---

## ⚠️ Notes and limitations
- 62 accounts (31%) have no country and are left out of country charts.
- Averages for countries with 1 to 3 accounts are not reliable.
- Six accounts tie at influence score 91, so a Top 10 depends on the tie-break.
- The engagement rate for rkive is blank in the source. The 29.46% shown was calculated as average likes divided by followers.
- 13 accounts show exactly 10.0k posts, which looks like a ceiling in the source data.
- The data has no date column, so there is no analysis over time.

## 👩‍💻 Author
**Sushree Arpita Jena**, project completed as part of the Unified Mentor data analytics programme.

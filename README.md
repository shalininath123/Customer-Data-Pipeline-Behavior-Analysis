# 🛍️ Customer Data Pipeline and Behavior Analysis

An end-to-end data analysis project exploring customer shopping behavior for a retail company — from raw data cleaning in Python, through business-question analysis in SQL, to an interactive Power BI dashboard and stakeholder-ready reporting.

## 📌 Business Problem

A leading retail company wants to better understand its customers' shopping behavior to improve sales, customer satisfaction, and long-term loyalty. Management has noticed shifts in purchasing patterns across demographics, product categories, and sales channels, and wants to know which factors — discounts, reviews, seasons, payment preferences — drive consumer decisions and repeat purchases.

**Core question:** *How can the company leverage consumer shopping data to identify trends, improve customer engagement, and optimize marketing and product strategies?*

## 🗂️ Repository Structure

```
├── Customer_Purchase_Behavior_Raw_Data.csv              # Raw dataset (3,900 transactions, 18 columns)
├── Customer_Purchase_Behaviour_Data_cleaning.ipynb      # Python: data cleaning & feature engineering
├── Customer_Purchase_Behavior_Insites.sql               # SQL: business-question queries
├── Customer_Purchase_Behaviour_Dashboard_pbix.zip        # Power BI interactive dashboard
├── Customer_Purchase_Behavior_Report.pdf                 # Full written project report
├── Customer_Purchase_Behaviour_Presentation.pptx         # Stakeholder presentation
├── Problem_Statement.pdf                                  # Original business problem statement
└── README.md
```

## 🧰 Tools & Tech Stack

- **Python (Pandas)** — data cleaning, transformation, and feature engineering
- **PostgreSQL** — structured querying for business insights
- **Power BI** — interactive dashboard and visualization
- **Jupyter Notebook** — analysis workflow

## 🧹 Data Preparation (Python)

The raw dataset contains 3,900 rows and 18 columns covering customer demographics, purchase details, and shopping behavior. Key cleaning and feature engineering steps:

- **Missing data handling** — imputed 37 missing `Review Rating` values using the median rating per product category
- **Column standardization** — renamed columns to snake_case for readability
- **Feature engineering** — created `age_group` (binned ages) and `purchase_frequency_days`
- **Redundancy check** — confirmed `discount_applied` and `promo_code_used` were duplicative and dropped `promo_code_used`
- **Database integration** — loaded the cleaned dataset into PostgreSQL for SQL analysis

## 🔎 Key Analysis Questions (SQL)

The SQL script answers 10 core business questions, including:

1. Revenue by gender
2. High-spending customers who still used discounts
3. Top 5 products by average review rating
4. Standard vs. Express shipping — average purchase comparison
5. Subscribers vs. non-subscribers — spend and revenue
6. Top 5 products most dependent on discounts
7. Customer segmentation: New / Returning / Loyal
8. Top 3 products per category
9. Relationship between repeat purchases and subscription status
10. Revenue contribution by age group

## 📊 Dashboard (Power BI)

An interactive Power BI dashboard visualizes key metrics and trends, including:

- Average purchase amount, average review rating, and total customers
- Revenue and sales by category
- Customer split by subscription status
- Revenue by age group and shipping type
- Filters for gender, category, and shipping type

## 💡 Key Insights

- Male customers generated significantly more total revenue than female customers
- Express shipping customers spend slightly more on average than Standard shipping customers
- The majority of customers fall into the **"Loyal"** segment (10+ previous purchases)
- Products like **Hat**, **Coat**, and **Sneakers** show the highest reliance on discounts
- **Young Adult** and **Middle-aged** segments contribute the most revenue

## ✅ Business Recommendations

- **Boost subscriptions** — promote exclusive benefits to increase adoption
- **Loyalty programs** — reward repeat purchases to grow the Loyal segment
- **Rethink discount strategy** — balance sales growth against profit margins
- **Highlight top-rated products** — feature them in marketing campaigns
- **Targeted marketing** — focus on high-revenue age groups and express-shipping users

## 📄 Full Documentation

- 📘 [Project Report](./Customer_Purchase_Behavior_Report.pdf) — complete write-up of methodology and findings
- 📽️ [Presentation](./Customer_Purchase_Behaviour_Presentation.pptx) — stakeholder-facing summary
- 📋 [Problem Statement](./Problem_Statement.pdf) — original business brief

## 🚀 How to Use This Repo

1. Clone the repository
2. Open `Customer_Purchase_Behaviour_Data_cleaning.ipynb` to see the data cleaning process
3. Run the queries in `Customer_Purchase_Behavior_Insites.sql` against a PostgreSQL instance loaded with the cleaned data
4. Unzip and open `Customer_Purchase_Behaviour_Dashboard_pbix.zip` in Power BI Desktop to explore the interactive dashboard

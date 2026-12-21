# Supermarket Sales Analytics

![Python](https://img.shields.io/badge/Python-Data%20Analysis-3776AB)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-SQL-4169E1)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811)
![Neon](https://img.shields.io/badge/Neon-Cloud%20Database-00E599)
![Status](https://img.shields.io/badge/Project-Completed-success)

## Project Overview

An end-to-end Data Analytics project designed to analyze supermarket sales performance, customer purchasing behavior, product category performance, and revenue trends using Python, PostgreSQL, Neon, Power BI, and DAX.

The project transforms raw transactional data into actionable business insights through data cleaning, exploratory data analysis, SQL analysis, interactive dashboards, and business reporting.

## Dashboard Previews

### Page 1 - Executive Overview

![Executive Overview](07_Screenshots/04_PowerBI_Executive_Overview.png)

### Page 2 - Business Analysis

![Business Analysis](07_Screenshots/05_PowerBI_Business_Analysis.png)

## Business Objectives

- Analyze overall sales and revenue performance.
- Identify top-performing product categories.
- Evaluate monthly revenue trends.
- Compare city-wise sales performance.
- Understand customer purchasing behavior.
- Analyze payment method preferences.
- Evaluate customer satisfaction.
- Develop interactive business intelligence dashboards.
- Provide data-driven business recommendations.

## Tools and Technologies

| Tool         | Purpose                                  |
| ------------ | ---------------------------------------- |
| Python       | Data analysis                            |
| Pandas       | Data cleaning and transformation         |
| NumPy        | Numerical analysis                       |
| Matplotlib   | Data visualization                       |
| Seaborn      | Exploratory data visualization           |
| Google Colab | Python development                       |
| PostgreSQL   | SQL and business analysis                |
| Neon         | Cloud database management                |
| Power BI     | Interactive dashboard development        |
| DAX          | Business metrics and calculations        |
| VS Code      | Project development and organization     |
| Git          | Version control                          |
| GitHub       | Project hosting and portfolio management |

## Dataset Overview

| Attribute          | Details                     |
| ------------------ | --------------------------- |
| Dataset            | Supermarket Sales           |
| Total Records      | 1,000                       |
| Processed Columns  | 22                          |
| Analysis Period    | January - March 2019        |
| Cities             | Yangon, Mandalay, Naypyitaw |
| Product Categories | 6                           |
| Payment Methods    | 3                           |
| Customer Types     | Member, Normal              |

### Dataset Source

- Dataset: Supermarket Sales
- Processed dataset: `01_Dataset/Sales1.csv`
- Analysis period: January to March 2019
- Dataset purpose: Educational and portfolio-based data analysis.
- Original source and redistribution license: Pending verification.

[View Processed Dataset](01_Dataset/Sales1.csv)

## Project Architecture

```mermaid
flowchart TD
    A[Raw Supermarket Sales Dataset] --> B[Python Data Cleaning]
    B --> C[Exploratory Data Analysis]
    C --> D[Feature Engineering]
    D --> E[Processed Dataset]
    E --> F[Neon PostgreSQL Database]
    F --> G[SQL Business Analysis]
    E --> H[Power BI Data Modeling]
    G --> I[Business Insights]
    H --> J[DAX Calculations]
    J --> K[Interactive Dashboards]
    K --> I
    I --> L[Final Business Report]
    L --> M[Project Presentation]
    M --> N[GitHub Portfolio]
```

## Project Workflow

1. Data collection and understanding.
2. Data cleaning and preprocessing.
3. Exploratory data analysis.
4. Feature engineering.
5. PostgreSQL database integration.
6. SQL-based business analysis.
7. Power BI data modeling.
8. DAX measure development.
9. Interactive dashboard development.
10. Business insights and reporting.
11. Final project presentation.
12. GitHub version control and publication.

## Python Data Analysis

Python was used to understand, preprocess, and analyze the supermarket sales dataset.

### Analysis Activities

- Dataset structure and data type inspection.
- Data quality assessment.
- Missing value and duplicate checks.
- Column standardization.
- Date-based feature engineering.
- Descriptive statistical analysis.
- Revenue trend analysis.
- Product category analysis.
- Customer purchasing behavior analysis.
- Data visualization.

### Python Notebook

[View Python Analysis Notebook](02_Python/Sales_dashboard.ipynb)

![Python Analysis](07_Screenshots/01_Python_Colab_Notebook.png)

## PostgreSQL and Neon Database

The processed dataset was integrated into a Neon cloud PostgreSQL database for structured business analysis.

### Database Information

| Attribute         | Details            |
| ----------------- | ------------------ |
| Database Platform | Neon               |
| Database Engine   | PostgreSQL         |
| Database Schema   | public             |
| Table Name        | sales_transactions |
| Total Records     | 1,000              |

### SQL Analysis

- Overall revenue analysis.
- Monthly revenue analysis.
- Cumulative monthly revenue.
- Monthly revenue growth percentage.
- City-wise and branch-wise sales.
- Product category performance.
- Payment method analysis.
- Customer type analysis.
- Average customer ratings.
- Weekday and weekend sales analysis.

### SQL Concepts Demonstrated

- SELECT statements
- WHERE conditions
- GROUP BY
- ORDER BY
- Aggregate functions
- Common Table Expressions
- Window functions
- Conditional calculations

[View SQL Analysis](03_SQL/Sales_Analysis.sql)

### Neon Database Overview

![Neon Database](07_Screenshots/02_Neon_Database_Overview.png)

### PostgreSQL Analysis

![SQL Analysis](07_Screenshots/03_PostgreSQL_Analysis.png)

## Key Performance Indicators

| KPI                       |      Value |
| ------------------------- | ---------: |
| Total Revenue             | 322,966.75 |
| Total Transactions        |      1,000 |
| Total Quantity Sold       |      5,510 |
| Total Gross Income        |  15,379.37 |
| Average Transaction Value |     322.97 |
| Average Customer Rating   |  6.97 / 10 |
| Gross Margin              |      4.76% |

## Key Business Insights

### Revenue Performance

- January recorded the highest monthly revenue.
- February experienced a decline in revenue, followed by a recovery in March.

### Product Performance

- Food and beverages generated the highest product category revenue.

### Geographic Performance

- Naypyitaw achieved the highest city-wise revenue.

### Customer Behavior

- Members generated slightly higher revenue than normal customers.
- Female customers contributed approximately 51.98% of total revenue.

### Payment Preferences

- Cash generated the highest revenue among payment methods.

### Customer Satisfaction

- The overall average customer rating was 6.97 out of 10.

## Power BI Dashboard

The Power BI dashboard was developed to present business performance through interactive visualizations, KPI cards, and filtering capabilities.

### Page 1 - Executive Overview

- Total revenue.
- Total transactions.
- Total quantity sold.
- Total gross income.
- Average transaction value.
- Average customer rating.
- Gross margin percentage.
- Monthly revenue trend.
- Revenue by product category.
- Interactive month and city slicers.

### Page 2 - Business Analysis

- City-wise revenue analysis.
- Revenue by payment method.
- Revenue by customer type.
- Revenue by gender.
- Synchronized cross-page filtering.

[View Power BI Dashboard PDF](04_PowerBI/Supermarket_Sales_Dashboard.pdf)

## Business Recommendations

| Business Area          | Recommendation                                                   |
| ---------------------- | ---------------------------------------------------------------- |
| Revenue Growth         | Investigate the reasons behind February's revenue decline.       |
| Inventory Management   | Optimize inventory for high-performing product categories.       |
| Geographic Performance | Evaluate successful sales strategies across cities.              |
| Customer Retention     | Strengthen customer membership and retention programs.           |
| Payment Experience     | Maintain convenient payment options for customers.               |
| Customer Satisfaction  | Monitor customer ratings and identify improvement opportunities. |
| Business Monitoring    | Track revenue and customer performance regularly.                |

## Project Structure

```text
Supermarket-Sales-Analytics/
|
|-- .vscode/
|   `-- settings.json
|
|-- 01_Dataset/
|   `-- Sales1.csv
|
|-- 02_Python/
|   `-- Sales_dashboard.ipynb
|
|-- 03_SQL/
|   `-- Sales_Analysis.sql
|
|-- 04_PowerBI/
|   `-- Supermarket_Sales_Dashboard.pdf
|
|-- 05_Reports/
|   |-- Supermarket_Sales_Analytics_Report_Final.pdf
|   `-- Supermarket_Sales_Dashboard_Final.pdf
|
|-- 06_Presentation/
|   `-- Supermarket_Sales_Analytics_Presentation.pptx
|
|-- 07_Screenshots/
|   |-- 01_Python_Colab_Notebook.png
|   |-- 02_Neon_Database_Overview.png
|   |-- 03_PostgreSQL_Analysis.png
|   |-- 04_PowerBI_Executive_Overview.png
|   `-- 05_PowerBI_Business_Analysis.png
|
|-- .gitignore
|-- README.md
`-- requirements.txt
```

## Project Deliverables

| Deliverable            | File                                                                               |
| ---------------------- | ---------------------------------------------------------------------------------- |
| Processed Dataset      | [View CSV](01_Dataset/Sales1.csv)                                                  |
| Python Analysis        | [View Notebook](02_Python/Sales_dashboard.ipynb)                                   |
| PostgreSQL Analysis    | [View SQL](03_SQL/Sales_Analysis.sql)                                              |
| Power BI Dashboard     | [View Dashboard](04_PowerBI/Supermarket_Sales_Dashboard.pdf)                       |
| Final Analytics Report | [View Report](05_Reports/Supermarket_Sales_Analytics_Report_Final.pdf)             |
| Final Dashboard Report | [View Dashboard Report](05_Reports/Supermarket_Sales_Dashboard_Final.pdf)          |
| Project Presentation   | [View Presentation](06_Presentation/Supermarket_Sales_Analytics_Presentation.pptx) |

## How to Run the Project

### 1. Clone the Repository

```bash
git clone https://github.com/mohammed-sayeed313/Supermarket-Sales-Analytics.git
cd Supermarket-Sales-Analytics
```

Repository access is required while the repository remains private.

### 2. Create a Virtual Environment

For Windows:

```bash
python -m venv .venv
.venv\Scripts\activate
```

### 3. Install Python Dependencies

```bash
pip install -r requirements.txt
```

### 4. Run Python Analysis

- Open `02_Python/Sales_dashboard.ipynb` in Google Colab or a compatible Jupyter environment.
- Load the dataset from `01_Dataset/Sales1.csv`.
- Configure any required notebook paths and database credentials.
- Execute the notebook cells sequentially.
- Review the generated analysis and visualizations.

### 5. Run PostgreSQL Analysis

- Create a PostgreSQL database using Neon or a local PostgreSQL installation.
- Configure your database connection securely.
- Create the required `sales_transactions` table.
- Import the processed sales dataset.
- Execute the queries in `03_SQL/Sales_Analysis.sql`.
- Review the generated business metrics.

### 6. Explore the Power BI Dashboard

- Open the dashboard PDF available in the `04_PowerBI` folder.
- Review the Executive Overview and Business Analysis pages.
- Explore the dashboard screenshots provided in this README.

The repository currently provides PDF exports and screenshots rather than an editable Power BI PBIX file.

## Security and Configuration

- Use environment variables or Google Colab Secrets to manage database credentials.
- Configure `NEON_DATABASE_URL` with your own database connection string when required.
- Never hardcode database passwords or connection strings.
- Do not commit `.env` files, private credentials, or virtual environments.
- Review notebook outputs and screenshots before publishing.
- Use a separate database for testing and development.

## Skills Demonstrated

- Python Programming
- Data Cleaning and Preprocessing
- Exploratory Data Analysis
- Feature Engineering
- Statistical Analysis
- SQL Query Development
- PostgreSQL Database Management
- Cloud Database Integration
- Business Intelligence
- Data Modeling
- DAX Calculations
- Dashboard Development
- Data Visualization
- Business Reporting
- Data Storytelling
- Git and GitHub
- Analytical Problem Solving

## Project Limitations

- The analysis covers only three months of historical sales data.
- Findings are descriptive and do not establish causal relationships.
- Long-term sales forecasting is outside the current project scope.
- Dashboard PDF exports do not provide interactive filtering.
- Original dataset attribution and redistribution permissions require confirmation.

## Future Enhancements

- Analyze additional historical sales data.
- Develop sales forecasting models.
- Implement customer segmentation.
- Introduce automated data pipelines.
- Develop inventory optimization analysis.
- Enable scheduled dashboard refreshes.
- Extend business performance monitoring.

## Conclusion

This project demonstrates a complete end-to-end data analytics workflow, from raw data preprocessing and exploratory analysis to SQL-based business intelligence, Power BI dashboard development, and actionable business insights.

The project highlights how Python, PostgreSQL, cloud databases, and Power BI can be combined to transform transactional data into meaningful information that supports business decision-making.

## Author

**Mohammed Sayeed S**

Aspiring Data Analyst | Python | SQL | Power BI | Business Intelligence

GitHub: [mohammed-sayeed313](https://github.com/mohammed-sayeed313)

---

Developed as an end-to-end Data Analytics portfolio project.

# India Job Market Analysis | Python, SQL, Machine Learning & Power BI

## Dashboard Preview

### Page 1 - Job Market Overview
![Job Market Overview](./dashboard/dashboard_page_1.png)

### Page 2 - ML-Based Job Market Insights
![ML Insights](./dashboard/dashboard_page_2.png)

### Page 3 - Skills & Salary Analysis
![Skills and Salary](./dashboard/dashboard_page_3.png)

[View Dashboard PDF - First 3 Pages](./dashboard/dashboard_first_3_pages.pdf)




## Project Overview

This project analyzes the Indian job market using real-world job listing data collected through the Adzuna API.
The objective is to explore job-market trends, understand hiring patterns, identify in-demand skills, analyze salary distributions, and uncover insights related to job roles, locations, companies, experience levels, and job posting recency.
The project follows an end-to-end data analytics workflow, combining Python, SQL, Machine Learning, and Power BI to transform raw job listings into actionable business insights.

## Project Objectives

- Analyze job demand across different roles, locations, and companies.
- Identify in-demand skills and hiring trends.
- Explore salary distributions and experience-level requirements.
- Analyze job posting recency and market patterns.
- Apply K-Means clustering to identify job-market segments.
- Build an interactive Power BI dashboard to communicate insights.

## Tools & Technologies

- **Python:** Data extraction, cleaning, preprocessing, EDA, and feature engineering.
- **Pandas & NumPy:** Data manipulation and analysis.
- **Scikit-learn:** K-Means clustering and machine learning.
- **SQL:** Data querying and analytical exploration.
- **Power BI:** Interactive dashboards and data visualization.
- **Adzuna API:** Job listing data collection.

## Project Workflow

1. **Data Extraction:** Collected Indian job-market data using the Adzuna API.
2. **Data Cleaning:** Handled missing values, duplicates, inconsistencies, and preprocessing.
3. **Exploratory Data Analysis:** Investigated job roles, locations, companies, skills, salaries, and experience levels.
4. **SQL Analysis:** Performed structured queries to explore job-market patterns.
5. **Machine Learning:** Applied K-Means clustering to identify patterns and segments in job listings.
6. **Dashboard Development:** Built an interactive Power BI dashboard with drill-through, bookmarks, synchronized slicers, Decomposition Tree, Word Cloud, and other interactive features.

## Dataset

- **Source:** Adzuna API
- **Geographic Coverage:** India
- **Final Dataset Size:** 7,245 unique job listings

The final cleaned dataset was frozen at 7,245 records to maintain consistency across Python analysis, SQL, Machine Learning, and Power BI.

**Note:** The CSV dataset is not currently included in this repository and may be added separately.

## Project Files

| File | Description |
|---|---|
| `data_extraction.ipynb` | Adzuna API data extraction |
| `Adzuna_Job_Market.sql` | SQL-based job-market analysis |
| `India_Job_Market_Capstone_Data_Cleaning_EDA_ML_ipynb_.ipynb` | Data cleaning, EDA, feature engineering, and K-Means analysis |
| `India Job Market Dashboard.pbix` | Interactive Power BI dashboard |
| `India Job Market Dashboard.pdf` | Dashboard PDF export |
| `India_Job_Market_Capstone_Final_Report_Updated.docx` | Detailed project report |
| `India_Job_Market_Final_Dataset_7245.csv.csv` | Final dataset (not yet uploaded) |

## Google Colab Notebooks
- [Data Extraction Notebook](https://colab.research.google.com/drive/1h2anb0XH7p5Hg2PBUyU2sEUIOmJ3CzL6?usp=sharing)
- [Data Cleaning, EDA & Machine Learning Notebook](https://colab.research.google.com/drive/11V7-d8XGmRkYmhK9pV3yYTHfEBAlkkCU?usp=sharing)

## Power BI Dashboard
The interactive dashboard explores job-market trends and provides visual insights into hiring patterns, job roles, locations, skills, salaries, and other relevant metrics.

Key dashboard features include:
- Interactive filters and synchronized slicers
- Drill-through functionality
- Bookmarks
- Decomposition Tree
- Word Cloud
- Machine Learning-based insights

## Important Notes & Limitations
- The Adzuna API provides live job listings, so results may vary when the extraction process is executed again.
- The final cleaned dataset was frozen at 7,245 unique job listings to ensure consistency across all project deliverables.
- Findings are based on the available job listings and may not represent the entire Indian employment market.

## Conclusion
This capstone project demonstrates an end-to-end approach to data analytics, from API-based data extraction and preprocessing to SQL analysis, machine learning, and interactive business intelligence reporting.

It highlights how multiple data tools and techniques can be integrated to derive meaningful insights from real-world job-market data.

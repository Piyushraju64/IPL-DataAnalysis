# IPL Data Analysis | Python & MySQL

## Project Overview

Cricket has always been a data-rich sport, and the IPL is a great example of how data can reveal interesting patterns about teams, players, and match performances.

In this project, I worked with IPL match and ball-by-ball delivery data to explore different aspects of the tournament. My goal was to clean the raw data, organize it for analysis, and use SQL to answer meaningful questions about batting performances, team wins, toss decisions, and bowling statistics.

I used **Python (Pandas)** for data cleaning and **MySQL** for querying and analysis.

This project helped me get practical experience working with real-world datasets and applying SQL concepts to solve analytical problems.

## Tools & Technologies

- **Python:** Data cleaning and preprocessing
- **Pandas:** Data manipulation and handling missing values
- **MySQL:** Data storage, querying, and analysis
- **Google Colab:** Python development environment
- **MySQL Workbench:** SQL query execution
- **GitHub:** Project documentation and version control

## Dataset

The project uses IPL data containing two datasets:

1. **Matches Dataset:** Match-level information such as season, venue, teams, toss winner, match winner, and player of the match.
2. **Deliveries Dataset:** Ball-by-ball information such as batter, bowler, runs scored, extras, and wickets.

**Original Dataset:** [IPL Complete Dataset (2008–2020) – Kaggle](https://www.kaggle.com/datasets/patrickb1912/ipl-complete-dataset-20082020)

## Project Workflow

### 1. Data Cleaning Using Python

I started by exploring the raw datasets using Pandas to understand their structure, columns, missing values, and duplicate records.

The cleaning process included:

- Checking dataset dimensions and column names.
- Identifying missing values and duplicate records.
- Handling missing city values using venue information.
- Preserving legitimate missing values in no-result matches.
- Handling missing values in the method column.
- Converting date columns into the appropriate date format.
- Checking whether all delivery records were associated with valid match IDs.
- Exporting the cleaned datasets as CSV files.

I kept the original datasets unchanged and exported separate cleaned versions for SQL analysis.

### 2. SQL Analysis Using MySQL

After cleaning the datasets, I imported them into MySQL and worked on 30 SQL queries to explore IPL performance and statistics.

The queries covered the following topics:

| SQL Concepts | Analysis |
|---|---|
| SELECT & WHERE | Basic match filtering and data retrieval |
| GROUP BY & Aggregates | Team wins, player runs, and venue statistics |
| HAVING | Filtering grouped results |
| JOINS | Combining match and delivery information |
| Subqueries | Comparing player and match statistics |
| CASE WHEN | Categorizing matches and analyzing toss outcomes |
| Window Functions | Ranking players and teams, running totals |
| CTEs | Breaking down complex analytical queries |

## Key Analysis Areas

Some of the questions explored in this project include:

- How many matches were played in each IPL season?
- Which teams have won the most matches?
- Which venues have hosted the most matches?
- Who are the highest run-scoring batters?
- Which players have scored the most sixes?
- Does winning the toss translate into winning the match?
- Who are the top run scorers in each season?
- Which bowlers have taken the most wickets?
- How do team batting performances compare with their match wins?

## What I Learned

Working on this project gave me practical exposure to:

- Cleaning and validating real-world datasets using Python.
- Working with two related datasets.
- Importing cleaned CSV files into MySQL.
- Writing SQL queries using joins, subqueries, and CTEs.
- Applying aggregate and ranking window functions.
- Breaking down analytical problems into smaller SQL queries.
- Organizing a complete data analysis project on GitHub.

## Project Structure

```text
IPL-Data-Analysis/
│
├── data/
│   ├── matches_clean.csv
│   └── deliveries_clean.csv
│
├── python/
│   └── ipl_data_cleaning.ipynb
│
├── sql/
│   ├── 01_filtering.sql
│   ├── 02_group_by.sql
│   ├── 03_having.sql
│   ├── 04_joins.sql
│   ├── 05_subqueries_case_when.sql
│   ├── 06_window_functions.sql
│   └── 07_ctes.sql
│
└── README.md
```

## Conclusion

This was one of my hands-on projects to strengthen my data analytics skills. I enjoyed working through the complete process, starting from raw data and ending with SQL-based analysis.

Rather than just writing queries, I focused on understanding the data, identifying meaningful questions, and using the right SQL concepts to answer them.

I plan to continue building projects that help me improve my analytical thinking and practical problem-solving skills.

---

**Project Type:** End-to-End Data Analysis  
**Domain:** Sports Analytics – Indian Premier League (IPL)  
**Tools:** Python, Pandas, MySQL, GitHub

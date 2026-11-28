🎬 Netflix Data Analysis Using SQL

📌 Project Overview

This project focuses on analysing Netflix Movies and TV Shows using SQL. The main objective is to explore the Netflix content catalogue, identify patterns in content distribution, examine IMDb ratings, and analyse release-year trends.

The project uses a Netflix dataset containing information about movies and TV shows, including their titles, content types, release years, runtimes, and IMDb ratings.

---

📂 Dataset Description

Dataset Name: Netflix TV Shows and Movies

Dataset Columns:

Column Name| Description
"index"| Row index
"id"| Netflix title identifier
"title"| Name of the movie or TV show
"type"| Content type (Movie or Show)
"description"| Description of the title
"release_year"| Year of release
"age_certification"| Age certification of the content
"runtime"| Runtime of the title
"imdb_id"| IMDb identifier
"imdb_score"| IMDb rating
"imdb_votes"| Number of IMDb votes

---

🛠️ Tools & Technologies

- Microsoft Excel – Dataset storage and initial inspection.
- Power Query – Data cleaning and preparation.
- SQL – Querying and analysing the dataset.

---

🧹 Data Cleaning & Preparation

Data cleaning and preparation were performed using Power Query before starting the SQL analysis.

The following checks and steps were carried out:

- Checked and handled missing and blank values.
- Checked duplicate records based on titles.
- Verified column data types.
- Checked text values for extra spaces and inconsistencies.
- Reviewed release years, IMDb scores, and other important fields.
- Identified and removed 13 records with zero runtime.

---

🔍 SQL Analysis

The SQL script contains 25 listed analytical questions covering different aspects of the Netflix dataset.

1️⃣ Content Overview

- What is the total number of records in the dataset?
- How many movies and TV shows are present?
- What are the distinct titles available?
- What are the 10 oldest titles based on release year?

2️⃣ Release Year Analysis

- Find movies released after 2020.
- Find TV shows released before 2010.
- Count titles released each year, separated by content type.
- Identify the year with the highest number of titles.
- Find release years with more than 100 titles.
- Identify the release year with the highest average IMDb score.
- Find the top five release years based on average IMDb scores.

3️⃣ IMDb Rating Analysis

- Find titles with IMDb scores greater than 8.
- Identify the top 10 titles with the highest IMDb scores.
- Calculate minimum, maximum, and average IMDb scores.
- Find titles with IMDb scores greater than 7.
- Compare average IMDb scores between movies and TV shows.
- Find titles with IMDb scores higher than the overall average.
- Calculate the second-highest IMDb score.
- Categorise titles into High, Medium, and Low IMDb rating groups.

4️⃣ Content Ranking & Comparison

- Rank the top 10 movies based on IMDb scores.
- Find the top five highest-rated titles for each content type.
- Identify which content type has the highest average IMDb score.
- Calculate the average runtime of movies.
- Compare average IMDb scores and average runtime between movies and TV shows.
- Calculate the percentage distribution of movies and TV shows.

---

💡 SQL Concepts Used

This project provides practical experience with the following SQL concepts:

- "SELECT" and "DISTINCT"
- "WHERE" and "ORDER BY"
- "GROUP BY" and "HAVING"
- Aggregate Functions: "COUNT()", "AVG()", "MIN()", "MAX()"
- Subqueries
- CASE Statements
- Window Functions: "DENSE_RANK()" and "ROW_NUMBER()"
- "LIMIT"

---

📁 Project Files

- "README.md" – Project documentation.
- "netflix sql1.sql" – SQL queries used for analysis.
- "Netflix TV Shows and Movies(1).xlsx" – Original dataset.

---

🎯 Project Objective

The main objective of this project is to develop practical SQL skills by working with an entertainment dataset, answering analytical questions, and understanding patterns related to Netflix content distribution, release years, and IMDb ratings.

---

Thank you for checking out my project!

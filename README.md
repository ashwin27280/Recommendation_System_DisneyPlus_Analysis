# Disney+ Content Intelligence Dashboard – Streaming Catalog & Content Analytics

An end-to-end **Power BI content analytics project** designed to analyze the Disney+ streaming catalog and deliver actionable insights across **content performance, audience engagement, catalog composition, genre trends, production regions, and content discovery**.

The project combines **Python-based data cleaning and exploratory analysis, content-based recommendation techniques, and Power BI dashboarding** to transform raw streaming metadata into an interactive business intelligence solution.

---

## 📌 Project Overview

This project analyzes **1,251 Disney+ titles** across movies and TV shows to understand catalog growth, content quality, popularity, genre distribution, and audience engagement.

The analysis answers key questions such as:

* How is the catalog distributed between movies and shows?
* Which genres and countries contribute the most content?
* Which titles are highly popular or underrated?
* How do IMDb and TMDB scores compare?
* Which TV shows have the most seasons?
* How is content distributed by runtime?

---

## 🎯 Business Objectives

* Monitor overall catalog performance
* Compare Movies vs TV Shows
* Analyze IMDb ratings, votes, and TMDB popularity
* Identify trending and underrated content
* Evaluate genre and country-wise performance
* Analyze runtime and TV season patterns
* Support data-driven content and promotion decisions

---

## 📂 Dataset Overview

The cleaned dataset contains:

* **1,251 titles**
* **13 attributes**
* **2 content types**
* **18 genres**
* **30 production countries**
* Release years from **1938–2023**

### Key Fields

`title`, `type`, `release_year`, `runtime`, `seasons`, `imdb_score`, `imdb_votes`, `tmdb_popularity`, `tmdb_score`, `genre`, `production_country`

---

## 🧹 Data Preparation & EDA

Python and Pandas were used for:

* Data cleaning and type conversion
* Missing-value analysis
* Genre and country transformation
* Exploratory data analysis
* Feature preparation
* Exporting the cleaned dataset to CSV

---

## 🤖 Recommendation System

A **content-based recommendation system** was developed using:

* TF-IDF Vectorization
* Cosine Similarity
* Movie and TV-show descriptions

The system recommends the **10 most similar titles** based on content descriptions.

---

## 🧱 Dashboard / Project Architecture

The Power BI solution is structured into **4 analytical pages**, each designed around a specific business requirement:

1. **Home**
2. **Performance**
3. **Discovery**
4. **Catalog Insights**

Interactive filters are available across the analytical pages for:

* Year
* Type
* Genre
* Production Country

These filters allow users to move from an overall catalog view to more focused content analysis.

---

# 📊 Page-wise / Module-wise Business Explanation

## 1️⃣ Home / Landing Page

### Purpose

The Home page acts as the entry point to the dashboard and provides users with the context of the analysis before entering the detailed analytical sections.

### Key Features

* Disney+ visual branding
* Project description
* Clear navigation to analytical pages
* Simple explanation of the business purpose
* Navigation buttons for:

  * Home
  * Performance
  * Discovery
  * Catalog Insights

### Business Value

* Provides immediate context for stakeholders
* Creates a professional portfolio experience
* Improves dashboard navigation and usability
* Establishes the analytical objective before presenting detailed insights

<img width="1078" height="669" alt="Home Page 1" src="https://github.com/user-attachments/assets/2e10b4f6-3e03-40c0-918b-87a18cf579cc" />


---

## 2️⃣ Performance Page

### Business Requirement

Evaluate the overall performance and evolution of the Disney+ content catalog while understanding the relationship between content quality, audience engagement, geography, and genre.

### KPIs Displayed

* **Total Titles**
* **Movies vs Shows**
* **IMDb vs TMDB Benchmark**
* **Total IMDb Votes / Engagement**

### Key Analysis

#### 📈 Cumulative Catalog Growth

Tracks how the Disney+ catalog has expanded across release years while displaying the average IMDb score.

This helps identify periods of significant catalog expansion and changes in average content quality.

#### 🎯 Engagement vs Quality Quadrant

Compares:

* IMDb votes
* IMDb score
* Genre

This helps distinguish highly rated content from content receiving substantial audience engagement.

#### 🌍 Production Country Analysis

Analyzes the top production countries based on:

* Total titles
* Average IMDb score

This provides visibility into geographic contribution to the catalog.

#### 🎭 Genre Distribution

Highlights the most represented genres within the catalog.

### Business Value

* Helps evaluate catalog growth
* Identifies major content-producing regions
* Highlights high-engagement content categories
* Supports content portfolio and acquisition decisions
* Provides a high-level performance view for stakeholders

<img width="1075" height="663" alt="Performance Page 2" src="https://github.com/user-attachments/assets/e7b06854-eac0-4f84-bc15-72b29b6cd1ee" />


---

## 3️⃣ Discovery Page

### Business Requirement

Identify content opportunities by finding popular titles, underappreciated titles, high-performing genres, and long-running TV shows.

### Key Metrics

* **Trending Content**
* **Hidden Gems Pool**
* **Top Rated Region**
* **TMDB Popularity**

### Key Analysis

#### 🔥 Top Underrated Titles

Highlights titles with relatively high **underappreciated / underrated scores**.

Examples visible in the dashboard include:

* Freaky Friday
* The Lion King
* Newsies
* Beauty and the Beast
* The Jungle Book
* Aladdin

#### 💎 Hidden Gems Pool

Identifies titles that have the potential to receive greater attention despite relatively lower recognition.

#### 🌍 Top Rated Region

Identifies the production region with the strongest average IMDb score.

#### ⭐ Most Popular Movies by TMDB

Ranks movies based on TMDB popularity to identify titles attracting significant audience attention.

#### 📊 IMDb vs TMDB Score Alignment by Genre

Compares average IMDb scores with average TMDB scores across genres.

This helps identify genres where the two platforms show similar or different perceptions of content quality.

#### 📺 TV Shows by Season Count

Ranks TV shows according to the number of seasons, helping identify long-running franchises and series.

### Business Value

* Helps discover promotional opportunities
* Identifies potentially overlooked content
* Supports content recommendation strategies
* Highlights high-performing genres
* Identifies successful long-running TV franchises

<img width="1080" height="674" alt="Discovery Page 3" src="https://github.com/user-attachments/assets/20c11424-b0fd-4fed-9b02-e868c2a88264" />

---

## 4️⃣ Catalog Insights Page

### Business Requirement

Provide a detailed understanding of the Disney+ catalog structure, including title-level performance, runtime patterns, genre quality, and catalog segmentation.

### KPIs Displayed

* **Total Titles**
* **Movies vs Shows**
* **Average IMDb Score**
* **Average TMDB Popularity**

### Key Analysis

#### 📋 Title-Level Catalog Table

Provides detailed information including:

* Title
* Popularity
* IMDb score
* Content status

This allows users to move from high-level KPIs to individual title-level analysis.

#### ⏱️ Runtime Segmentation

Content is categorized into runtime groups such as:

* `<80 minutes`
* `80–100 minutes`
* `100–120 minutes`
* `120+ minutes`

The analysis shows how the catalog is distributed across different runtime segments.

#### 🎭 Genre vs Runtime Quality

Compares average IMDb scores across genres and runtime segments.

This provides a more granular view of how content quality varies based on both genre and runtime.

#### 🍩 Catalog by Runtime Segment

A donut chart provides a visual breakdown of the catalog across runtime categories.

### Business Value

* Provides detailed catalog monitoring
* Helps identify runtime patterns
* Enables title-level investigation
* Supports content segmentation
* Helps identify quality patterns across genres and runtimes

<img width="1076" height="671" alt="Catalog Insights Page 4" src="https://github.com/user-attachments/assets/29aefe87-6646-46ef-b692-6470de2a92b3" />

---

## 🛠 Tools & Technologies

* **Python** – Data cleaning & EDA
* **Pandas / NumPy** – Data processing
* **Matplotlib / Seaborn** – Visualization
* **Scikit-learn** – Recommendation system
* **Power BI** – Dashboard & visualization
* **DAX** – Business calculations
* **TF-IDF & Cosine Similarity** – Content recommendations

---

## 📈 Key Insights

* Movies form the larger share of the analyzed catalog.
* **Comedy and documentation** are among the largest genre categories.
* The **United States** contributes the highest number of titles.
* IMDb and TMDB provide complementary quality and popularity signals.
* Engagement and rating do not always move together.
* Runtime segmentation reveals different catalog patterns.
* Long-running TV franchises stand out through season-count analysis.

---

## 🧠 Key Learnings

* End-to-end data analytics project development
* Data cleaning and EDA using Python
* Power BI data modeling and DAX
* KPI and dashboard design
* Business-focused data storytelling
* Content-based recommendation systems
* Translating streaming data into business insights

---

## 🚀 Future Enhancements

* Automated data refresh
* Personalized recommendations
* Hybrid recommendation system
* Content performance forecasting
* Genre trend prediction
* NLP-based review and description analysis
* AI-powered content recommendations

---

## 📁 Project Structure

```text
Disney-Content-Analytics/
│
├── data/
│   └── titles_Cleaned.csv
├── notebooks/
│   ├── EDA.ipynb
│   └── movie_recommender.ipynb
├── powerbi/
│   └── Disney-Hotstar.pbix
├── images/
│   ├── Home Page 1.png
│   ├── Performance Page 2.png
│   ├── Discovery Page 3.png
│   └── Catalog Insights Page 4.png
└── README.md
```

## 👤 Author

**Ashwin Gothwal**

**Aspiring Data Analyst | Python | SQL | Power BI | Data Analytics**


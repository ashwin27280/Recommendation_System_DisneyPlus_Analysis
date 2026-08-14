# 🎬 Disney+ Content Intelligence Dashboard – Streaming Catalog & Content Analytics

An end-to-end **Power BI content analytics project** designed to analyze the Disney+ streaming catalog and deliver actionable insights across **content performance, audience engagement, catalog composition, genre trends, production regions, and content discovery**.

The project combines **Python-based data cleaning and exploratory analysis, content-based recommendation techniques, and Power BI dashboarding** to transform raw streaming metadata into an interactive business intelligence solution.

---

## 📌 Project Overview

Streaming platforms need to continuously understand their content portfolio to identify high-performing titles, discover underappreciated content, evaluate catalog diversity, and understand how audience engagement relates to content quality.

This project analyzes a curated Disney+ content dataset containing **1,251 titles across 13 attributes**, including IMDb ratings, IMDb votes, TMDB popularity, TMDB scores, genres, runtime, seasons, release year, and production country.

The analysis answers business questions such as:

* How has the Disney+ catalog evolved over time?
* What proportion of the catalog consists of movies vs. TV shows?
* Which genres have the strongest representation?
* Which titles have high popularity but relatively low recognition?
* Which content can be considered potential "hidden gems"?
* How aligned are IMDb ratings and TMDB scores across genres?
* Which countries contribute most to the catalog?
* Which TV shows have the highest number of seasons?
* How does runtime relate to catalog composition and quality?

---

## 🎯 Business Objectives

* Monitor the overall size and composition of the Disney+ content catalog
* Compare **movies vs. TV shows** across the platform
* Analyze **IMDb ratings, IMDb votes, and TMDB popularity**
* Identify **trending and high-popularity content**
* Discover **underappreciated / hidden-gem titles**
* Evaluate content performance across different genres
* Analyze catalog contribution by production country
* Understand runtime distribution across the catalog
* Compare IMDb and TMDB scoring patterns
* Identify long-running TV shows using season-level analysis
* Support data-driven content acquisition, promotion, and discovery decisions

---

## 📂 Dataset Overview

The cleaned dataset contains:

* **1,251 titles**
* **13 attributes**
* **2 content types:** Movies and Shows
* **18 genres**
* **30 production countries**
* Release years ranging from **1938 to 2023**

### Key Fields

| Field                | Description                    |
| -------------------- | ------------------------------ |
| `id`                 | Unique title identifier        |
| `title`              | Movie or TV show title         |
| `type`               | Movie or TV show               |
| `description`        | Content description            |
| `release_year`       | Original release year          |
| `runtime`            | Runtime in minutes             |
| `seasons`            | Number of seasons for TV shows |
| `imdb_score`         | IMDb rating                    |
| `imdb_votes`         | Number of IMDb votes           |
| `tmdb_popularity`    | TMDB popularity score          |
| `tmdb_score`         | TMDB rating                    |
| `genre`              | Primary genre classification   |
| `production_country` | Production country             |

The dataset was cleaned and prepared using Python before being used for dashboard development.

---

## 🧹 Data Preparation & EDA

The initial data preparation was performed using **Python and Pandas**.

The EDA workflow included:

* Loading title and credit datasets
* Exploring dataset structure and data types
* Identifying missing values
* Visualizing missing-data patterns
* Handling list-based genre and production-country fields
* Investigating missing season values
* Treating missing season values as `0` for movies
* Removing incomplete records
* Exporting the cleaned dataset for downstream analysis

The final cleaned dataset was saved as:

`titles_Cleaned.csv`

---

## 🤖 Content Recommendation Component

The project also includes a **content-based recommendation component** implemented in Python.

Movies and TV shows are analyzed separately to generate recommendations based on their descriptions.

### Recommendation Approach

1. Separate Movies and TV Shows
2. Convert title descriptions into **TF-IDF vectors**
3. Calculate similarity between titles using **Cosine Similarity**
4. Match a user-provided title with the corresponding similarity scores
5. Rank titles based on similarity
6. Return the **10 most similar titles**

This adds a recommendation layer to the project beyond traditional descriptive analytics.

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

## 🛠 Tools & Technologies Used

### Data Analysis

* Python
* Pandas
* NumPy
* Matplotlib
* Seaborn

### Data Cleaning & EDA

* Missing-value analysis
* Data transformation
* Feature cleaning
* Exploratory data analysis

### Recommendation System

* Scikit-learn
* TF-IDF Vectorization
* Cosine Similarity

### Business Intelligence

* Microsoft Power BI
* DAX
* Data Modeling
* Relationships
* Interactive Slicers
* KPI Cards
* Drill-oriented visual analysis
* Dashboard UX Design

---

## 📊 Key Dashboard Metrics

The cleaned dataset contains **1,251 titles** distributed across:

* **816 Movies**
* **435 TV Shows**
* **18 Genres**
* **30 Production Countries**

Additional dataset-level metrics include:

* **Average IMDb Score:** ~6.61
* **Average TMDB Popularity:** ~33.23
* **Average TMDB Score:** ~6.89
* **Total IMDb Votes:** ~92.4M
* **Release Year Range:** 1938–2023

These metrics provide the analytical foundation for the Power BI dashboard.

---

## 📈 Business Impact

This project enables stakeholders to:

* Monitor overall catalog performance
* Understand the composition of movies and TV shows
* Identify high-performing and highly engaged content
* Discover potentially overlooked titles
* Compare content quality across genres
* Evaluate geographic contribution to the catalog
* Analyze runtime patterns
* Identify long-running TV franchises
* Compare IMDb and TMDB audience signals
* Support content promotion and discovery strategies
* Improve data-driven content portfolio decisions

---

## 🔍 Key Insights

The analysis reveals several useful patterns across the catalog:

* Movies represent the larger share of the analyzed catalog, while TV shows form a substantial secondary segment.
* **Comedy and documentation** are among the largest genre categories in the cleaned dataset.
* The **United States** contributes the majority of titles in the production-country analysis.
* IMDb and TMDB provide complementary signals for evaluating content quality and popularity.
* Content with high audience engagement does not always correspond directly to the highest-rated content.
* Runtime segmentation reveals meaningful differences in how the catalog is distributed across short, medium, and long-form content.
* Long-running TV franchises stand out clearly when comparing shows by season count.

---

## 🧠 Key Learnings

* Building an end-to-end analytics project from raw data to business dashboard
* Performing structured data cleaning using Python
* Handling missing values and list-based categorical fields
* Conducting exploratory data analysis
* Designing business-focused KPIs
* Creating interactive Power BI dashboards
* Using DAX for analytical calculations
* Building effective dashboard navigation
* Applying data storytelling principles
* Designing dark-themed executive dashboards
* Translating entertainment data into business questions
* Implementing a content-based recommendation system using TF-IDF and cosine similarity
* Connecting descriptive analytics with recommendation use cases

---

## 🚀 Future Enhancements

The project can be further enhanced with:

* **Power BI Service deployment**
* Automated data refresh
* Real-time or scheduled metadata ingestion
* Personalized recommendation dashboards
* User-level recommendation profiles
* Advanced recommendation models using collaborative filtering
* Hybrid recommendation combining content similarity and user behavior
* Popularity prediction
* Content performance forecasting
* Genre trend forecasting
* NLP-based description analysis
* Sentiment analysis of reviews
* AI-generated content recommendations

---

## 📁 Project Structure

```text
Disney-Content-Analytics/
│
├── data/
│   └── titles_Cleaned.csv
│
├── notebooks/
│   ├── EDA.ipynb
│   └── movie_recommender.ipynb
│
├── powerbi/
│   └── Disney-Hotstar.pbix
│
├── images/
│   ├── Home Page 1.png
│   ├── Performance Page 2.png
│   ├── Discovery Page 3.png
│   └── Catalog Insights Page 4.png
│
└── README.md
```

---

## 👤 Author

**Ashwin Gothwal**

**Aspiring Data Analyst | Python | SQL | Power BI | Data Analytics**


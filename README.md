# 🛒 E-Commerce Customer Review Intelligence | AI & Data Analytics

## 📌 Project Overview

I developed an **E-Commerce Customer Review Intelligence project** to analyze sales performance, customer feedback, product satisfaction, and customer complaints by combining traditional data analytics with AI-based text analysis.

The main objective of this project was to go beyond sales numbers and understand which products perform well, where customers face problems, what common complaints exist, and which business areas require further investigation.

I integrated Python, MySQL, NLP, embeddings, Generative AI, and Power BI into a complete analytics workflow.

---

## 🎯 Business Problem

Sales data alone cannot provide a complete picture of customer experience. A product may generate high sales while simultaneously receiving negative reviews or experiencing customer dissatisfaction.

Through this project, I aimed to answer:

- Which products and categories perform best?
- How are orders performing over time?
- What is the return rate?
- Which products have lower customer ratings?
- What are the most common negative customer experiences?
- Can AI identify similar complaints even when customers use different words?
- How can sales performance and customer feedback be combined into actionable insights?

---

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| Python | Data cleaning, preprocessing, NLP and AI implementation |
| Pandas & NumPy | Data manipulation and analysis |
| VADER Sentiment | Customer review sentiment classification |
| Sentence Transformers | Text embeddings and semantic similarity |
| Scikit-learn | Cosine similarity for similar-review search |
| MySQL | Data storage, relational modeling and business analysis |
| MySQL Workbench | Database management and SQL execution |
| Power BI | Interactive dashboard and data visualization |
| Generative AI | Complaint summarization and insight generation |
| Prompt Engineering | Structured and evidence-based AI responses |

---

## 🔄 Project Workflow

### 1. AI-Based Dataset Generation

I used AI to generate three interconnected synthetic datasets representing an e-commerce business.

The datasets were designed to simulate realistic business data while incorporating different types of data quality issues for practical analysis and cleaning.

| Dataset | Description |
|---|---|
| `products.csv` | Product details, categories and pricing |
| `orders.csv` | Order transactions, dates, quantities and order status |
| `reviews.csv` | Customer ratings and written feedback |

The datasets were connected through unique identifiers such as `product_id` and `order_id`, allowing me to perform relational analysis.

I also incorporated sample data quality issues, such as duplicate records, inconsistent formatting, missing reviews, invalid ratings and incorrect dates, to make the data-cleaning process more realistic.

---

### 2. Data Cleaning & Preprocessing Using Python

I used Python and Pandas to clean and prepare the raw datasets for analysis.

**Key tasks performed:**

- Loaded the raw CSV files into Pandas DataFrames.
- Standardized column names.
- Removed duplicate records using unique identifiers.
- Cleaned categorical values and inconsistent text formatting.
- Converted dates into appropriate datetime formats.
- Converted numerical columns into correct data types.
- Identified and handled missing values.
- Removed invalid dates, ratings and records.
- Validated product and order relationships using IDs.
- Exported the cleaned datasets for database integration.

The cleaned datasets were saved separately to maintain a distinction between raw and processed data.

---

### 3. Database Creation & Data Integration Using MySQL

I created a relational database in MySQL Workbench to store the cleaned e-commerce data.

**Tables created:**

- `products`
- `orders`
- `reviews`

I implemented primary keys and foreign key relationships to maintain data integrity and connect the datasets.

**Relationships:**

- Products → Orders (`product_id`)
- Orders → Reviews (`order_id`)

I imported the cleaned datasets into MySQL in the appropriate order and verified the data using SQL queries and record counts.

---

### 4. NLP-Based Sentiment Analysis

I implemented sentiment analysis using the pre-trained **VADER Sentiment Analysis model** to classify customer reviews based on their textual sentiment.

Each review was categorized into:

- 🟢 Positive
- 🟡 Neutral
- 🔴 Negative

Instead of training a sentiment model from scratch, I used a pre-trained NLP model and applied sentiment scoring to customer review text.

**Implementation:**

- Processed customer review text.
- Generated compound sentiment scores.
- Applied threshold-based classification.
- Added sentiment labels to the reviews dataset.
- Reviewed a sample of classified reviews to check the output.

This enabled me to analyze customer satisfaction beyond numerical ratings.

Add Sentiment Column to review table and add to SQL Database. 

---

### 5. Prompt Engineering for Complaint Analysis

I used prompt engineering to analyze negative customer reviews and identify recurring complaint patterns.

I designed structured prompts by defining:

- **Role:** E-commerce Customer Experience Analyst
- **Task:** Identify and group customer complaints into meaningful themes.
- **Input:** Selected negative customer reviews.
- **Output:** Complaint theme, supporting review and possible business action.
- **Restrictions:** Use only the provided reviews and avoid inventing facts, numbers or causes.

This approach helped convert unstructured customer feedback into more understandable complaint categories and potential business actions.

---

### 6. Semantic Search Using Text Embeddings

I implemented a semantic similarity search system using **Sentence Transformers (`all-MiniLM-L6-v2`)**.

Unlike traditional keyword-based searches, embeddings represent the semantic meaning of text, allowing me to find reviews with similar meanings even when different words are used.

**Implementation:**

- Converted customer reviews into numerical embeddings.
- Generated embeddings using a pre-trained Sentence Transformer.
- Used cosine similarity to compare review meanings.
- Implemented a function to search reviews using natural-language queries.
- Retrieved the most similar reviews along with their ratings, sentiments and similarity scores.

**Example search queries:**

- `Delivery was too late.`
- `The product arrived damaged.`
- `My refund is still pending.`

This helped identify related customer complaints without relying on exact keyword matches.

---

### 7. Generative AI-Based Insight Analysis

I incorporated Generative AI to convert validated analytical outputs and customer feedback into structured business insights.

Instead of allowing AI to calculate business metrics independently, I first generated the required metrics using SQL and supplied the verified results along with relevant customer review examples.

I designed the prompts to generate:

1. One key observation.
2. Supporting evidence using the supplied metrics.
3. A possible explanation, clearly labelled as a hypothesis.
4. A business action to test.
5. A limitation of the analysis.

I restricted the AI to the supplied data to reduce unsupported claims and hallucinations.

This approach combined quantitative SQL analysis with qualitative customer feedback to generate more meaningful business interpretations.

---

### 8. SQL-Based Business Analysis

I used SQL to analyze business performance, customer experience and product-level metrics.

**Analytical queries included:**

| Analysis | SQL Concepts Used |
|---|---|
| Monthly order trends | `GROUP BY`, date functions |
| Units sold by category | `JOIN`, `SUM()` |
| Return rate analysis | `CASE`, aggregation, percentage calculations |
| Products with ratings below 3 | `LEFT JOIN`, `AVG()` |
| High-selling products with negative reviews | CTEs and grouped analysis |
| Ratings by order status | Joins and comparative analysis |
| Product-level customer experience | Aggregations and analytical views |

I also created a reusable SQL view to combine product performance metrics, including units sold, returned orders, average ratings and negative reviews.

This made the data easier to use in Power BI without repeating complex SQL logic.

---

### 9. MySQL Integration with Power BI

I connected my MySQL database with Power BI Desktop to create an interactive analytical dashboard.

I imported the relevant tables and analytical view, checked the data types, and established the relationships between the tables.

**Data model relationships:**

- `Products[product_id]` → `Orders[product_id]`
- `Orders[order_id]` → `Reviews[order_id]`

I created DAX measures to calculate important business KPIs.

**Key measures:**

- Total Orders
- Units Sold
- Delivered Orders
- Returned Orders
- Return Rate
- Average Rating
- Negative Reviews
- Negative Review Rate

I used these measures to analyze sales performance and customer experience across different dimensions.

---

### 10. Power BI Dashboard Development

I developed a **three-page interactive Power BI dashboard** to present sales performance, product experience and AI-driven customer feedback.

#### Page 1 – Overview

**Focus:** What happened in the business?

Visuals included:

- KPI cards
- Monthly order trend
- Category-wise sales analysis
- Overall business performance indicators

This page provides a high-level overview of sales and order performance.

#### Page 2 – Product Experience

**Focus:** Which products require attention?

Visuals included:

- Product-level performance matrix
- Units sold
- Return rate
- Average rating
- Negative reviews
- Product performance comparison

This page helps identify products that may be performing well commercially but require further investigation due to poor customer experience.

#### Page 3 – AI Customer Voice

**Focus:** What are customers saying?

Visuals included:

- Sentiment distribution
- Customer review analysis
- Review details and ratings
- Similar-review search results
- AI-generated customer insights

This page combines NLP outputs and customer feedback to provide a better understanding of customer experience.

**Interactive filters implemented:**

- Order Date
- Category
- Product Name
- Order Status
- Sentiment

These filters allow users to explore the data dynamically and analyze specific products, categories and customer experiences.

---

## 📊 Key Learning Outcomes

Through this project, I gained practical experience in:

- Creating synthetic datasets using AI.
- Working with relational datasets.
- Data cleaning and preprocessing using Python.
- Data validation and handling data quality issues.
- Relational database creation and data integration.
- SQL joins, aggregations, CTEs and analytical views.
- Business KPI calculation and performance analysis.
- NLP-based sentiment classification.
- Prompt engineering for structured analysis.
- Text embeddings and semantic search.
- Using Generative AI for evidence-based insights.
- Power BI data modeling and DAX.
- Building interactive multi-page dashboards.
- Connecting quantitative metrics with qualitative customer feedback.

---

## ⚠️ Validation & Limitations

To maintain analytical reliability, I considered the following validation checks:

- Checked data quality and cleaned record counts.
- Verified relationships between products, orders and reviews.
- Validated database records against the cleaned datasets.
- Reviewed sentiment classifications on a sample of reviews.
- Checked the relevance of embedding-based search results.
- Compared Power BI metrics with SQL results.
- Used verified SQL metrics as the basis for Generative AI summaries.

**Limitations:**

- The datasets are synthetic and do not represent actual business transactions.
- Sentiment analysis can misclassify sarcasm, context or complex opinions.
- Similarity search depends on the quality of the embeddings.
- Generative AI may produce incorrect interpretations if the supplied evidence is insufficient.
- Correlation between sales and negative feedback does not establish causation.

---

## 🚀 Project Outcome

Through this project, I built an end-to-end analytics workflow that connects sales data with customer feedback and AI-based text analysis.

Rather than relying only on sales metrics, I combined SQL-based business analysis, sentiment classification, semantic search and Generative AI to create a more comprehensive view of product performance and customer experience.

The final Power BI dashboard provides an interactive way to explore business performance, identify products requiring investigation and understand recurring customer concerns.

---

## 👨‍💻 Author

**Harsh Garg**

Aspiring Data Analyst | SQL | Python | Power BI | Data Analytics | AI

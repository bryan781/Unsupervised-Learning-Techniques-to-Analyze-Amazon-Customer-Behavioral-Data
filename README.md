📌 Project Explanation

This project applies unsupervised learning techniques to analyze Amazon customer behavioral data with the goal of discovering meaningful customer segments that can support engagement, retention, and personalization strategies.

Unlike supervised models that predict predefined outcomes, this study focuses on clustering, allowing hidden behavioral patterns to emerge naturally from the data. The analysis was conducted entirely in R, following a structured data science workflow from problem formulation to business recommendations.

🧠 Why This Project Matters

E-commerce platforms like Amazon generate massive volumes of behavioral data, yet traditional segmentation approaches (e.g., demographics or RFM models) often fail to capture how customers actually behave—such as browsing intensity, cart abandonment, and review activity.

This project addresses that gap by:

Focusing on behavioral signals rather than demographics

Using clustering to uncover latent customer groups

Translating technical results into actionable business insights

🔍 Analytical Approach

The study follows a standard but rigorous data science pipeline:

1️⃣ Data Preparation & EDA

Cleaned and preprocessed an anonymized Amazon customer behavior dataset

Engineered features such as age categories and encoded categorical variables

Standardized behavioral variables to ensure fair clustering

Conducted exploratory data analysis (EDA) to assess distributions and correlations

EDA revealed weak-to-moderate correlations, justifying the use of clustering to capture multidimensional patterns not visible in pairwise analysis.

2️⃣ Clustering Methodology

Applied K-Means clustering as the primary algorithm due to its interpretability and scalability

Determined the optimal number of clusters using:

Elbow Method (WSS)

Silhouette Analysis

NbClust majority voting

Selected k = 3 to balance statistical guidance and interpretability

3️⃣ Validation & Visualization

Evaluated clustering quality using silhouette scores

Used PCA (Principal Component Analysis) to visualize clusters in two dimensions

Although cluster separation was modest (silhouette ≈ 0.16), the structure was non-random and interpretable, reflecting realistic overlap in customer behavior

4️⃣ Cluster Profiling & Insights

The clustering revealed three distinct customer segments:

Cluster 1 – Indecisive Shoppers
Moderate purchasing but low cart completion; prone to cart abandonment

Cluster 2 – Loyal Buyers
High purchase frequency and completion; consistently satisfied customers

Cluster 3 – Socially Influenced Buyers
Similar purchasing behavior to Cluster 2, but higher reliance on browsing and reviews

These profiles were derived from averaged behavioral metrics and supported by PCA visualizations.

💼 Business Interpretation

Rather than stopping at technical results, the project translates clusters into practical strategies, including:

Targeted coupons and reminders for high-abandonment segments

Loyalty programs for high-value customers

Trust-building and review-based personalization for socially influenced buyers

A what-if analysis demonstrates how small improvements in cart completion or churn reduction could translate into measurable revenue gains, reinforcing the real-world value of segmentation.

⚠️ Limitations & Future Work

Modest silhouette scores indicate overlapping behaviors, common in real customer data

Future improvements could include:

GMM or DBSCAN for non-linear clusters

Time-series behavioral features

A/B testing to empirically validate business impact

Integration with predictive models from supervised learning

✅ Key Takeaway

This project demonstrates how clustering complements predictive analytics by uncovering hidden behavioral structures. Even with imperfect separation, the resulting segments are actionable, interpretable, and business-relevant, making them valuable for marketing analytics and decision support.

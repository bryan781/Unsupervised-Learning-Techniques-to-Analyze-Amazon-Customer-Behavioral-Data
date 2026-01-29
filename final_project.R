# Load libraries
library(tidyverse)
library(caret)
library(xgboost)
library(pROC)
library(dplyr)
library(ggplot2)
library(ggcorrplot)
library(cluster)       
library(factoextra)    
library(NbClust)        
library(Rtsne)
library(tidyr)

# Load dataset
data <- read.csv("C:\\Users\\Bryan\\Documents\\NJU S2\\Semester 2\\Data Science with R\\final project\\amazon_behavior_data_2024.csv")

# EDA
glimpse(data)
summary(data)
anyNA(data)
colnames(data)

# Age categorization
bins <- c(0,20,30,40,50,Inf)
labels <- c("15-25","25-35","35-45","45-55","55+")
data$Age_Category <- cut(data$age, breaks = bins, labels = labels, right = FALSE)

# Convert categorical to numeric
categorical_cols <- c("age", "Gender", "Purchase_Categories", "Purchase_Frequency",
                      "Personalized_Recommendation_Frequency", "Recommendation_Helpfulness",
                      "Browsing_Frequency", "Product_Search_Method", "Search_Result_Exploration",
                      "Add_to_Cart_Browsing", "Cart_Completion_Frequency", "Cart_Abandonment_Factors",
                      "Saveforlater_Frequency", "Review_Left", "Review_Reliability",
                      "Review_Helpfulness", "Service_Appreciation", "Improvement_Areas")

data[categorical_cols] <- data[categorical_cols] %>%
  mutate_all(~ as.numeric(as.factor(.)))

# ----------------------------
# EXPLORATORY DATA ANALYSIS (EDA)
# ----------------------------

# Figure 1. Distribution Histograms
data %>%
  select(Purchase_Frequency, Cart_Completion_Frequency, Shopping_Satisfaction) %>%
  pivot_longer(cols = everything(), names_to = "Feature", values_to = "Value") %>%
  ggplot(aes(x = Value)) +
  facet_wrap(~ Feature, scales = "free") +
  geom_histogram(bins = 30, fill = "skyblue", color = "white") +
  theme_minimal() +
  labs(title = "Distribution of Key Behavioral Features")

# Figure 2. Correlation Heatmap
numeric_data <- data %>% select(where(is.numeric))
corr_matrix <- cor(numeric_data, use = "complete.obs")

ggcorrplot(
  corr_matrix,
  hc.order = TRUE,
  type = "lower",
  lab = TRUE,
  lab_size = 3.5,       # bigger font for correlation numbers
  tl.cex = 10,          # bigger axis labels
  tl.srt = 45,          # tilt labels
  colors = c("blue", "white", "red"),
  outline.color = "gray"
)

# ----------------------------
# ADVANCED CUSTOMER SEGMENTATION
# ----------------------------

# Step 1: Select clustering features
cluster_data <- data %>%
  select(Purchase_Frequency, Cart_Completion_Frequency, Cart_Abandonment_Factors,
         Browsing_Frequency, Review_Left, Review_Reliability, Shopping_Satisfaction) %>%
  na.omit()

# Step 2: Scale the data
scaled_cluster_data <- scale(cluster_data)

# Step 3: Find optimal number of clusters
# Figure 3. Elbow (WSS) Plot
fviz_nbclust(scaled_cluster_data, kmeans, method = "wss") + labs(title = "Elbow Method")

# Figure 4. Silhouette Plot
fviz_nbclust(scaled_cluster_data, kmeans, method = "silhouette") + labs(title = "Silhouette Method")

# NbClust run
set.seed(123)
nb <- NbClust(scaled_cluster_data, min.nc = 2, max.nc = 6, method = "kmeans")

# Figure 5. NbClust Vote Summary
barplot(table(nb$Best.n[1, ]),
        main = "NbClust Votes for Number of Clusters",
        xlab = "Number of clusters k",
        ylab = "Votes",
        col = "skyblue")

# Step 4: K-Means Clustering (use k = 3 or as determined)
set.seed(123)
k <- 3
kmeans_result <- kmeans(scaled_cluster_data, centers = k, nstart = 25)

# Add cluster to original data
data$Cluster <- factor(kmeans_result$cluster)

# Step 5: Visualize clusters using PCA
# Figure 6. PCA Cluster Plot
fviz_cluster(kmeans_result, data = scaled_cluster_data, ellipse.type = "euclid",
             geom = "point", palette = "jco", ggtheme = theme_minimal())

# Step 6: Cluster profiling
# Table 1. Cluster Summary
cluster_summary <- data %>%
  group_by(Cluster) %>%
  summarise(across(c(Purchase_Frequency, Cart_Completion_Frequency,
                     Cart_Abandonment_Factors, Browsing_Frequency, Review_Left,
                     Review_Reliability, Shopping_Satisfaction), list(mean = mean, sd = sd)))

print(cluster_summary)

# Step 7: Silhouette score
silhouette_score <- silhouette(kmeans_result$cluster, dist(scaled_cluster_data))
mean(silhouette_score[, 3])

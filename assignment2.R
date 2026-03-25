# -----------------------------------------
# HEART DISEASE PREDICTION USING KNN
# -----------------------------------------



# 2. Load libraries
library(class)
library(ggplot2)

# -----------------------------------------
# 3. Load Dataset (CHANGE PATH IF NEEDED)
# -----------------------------------------
data <- read.csv("C:/Users/joel tom/Downloads/heart_disease_110_rows.csv")

# Check if data loaded

print(head(data))

# -----------------------------------------
# 4. Preprocessing
# -----------------------------------------

# Check missing values
print(colSums(is.na(data)))

# Normalize function
normalize <- function(x) {
  (x - min(x)) / (max(x) - min(x))
}

# Apply normalization to features
data_norm <- as.data.frame(lapply(data[,1:6], normalize))

# -----------------------------------------
# 5. Train-Test Split
# -----------------------------------------

set.seed(123)

train_index <- sample(1:nrow(data_norm), 0.7 * nrow(data_norm))

train_data <- data_norm[train_index, ]
test_data  <- data_norm[-train_index, ]

train_label <- data$target[train_index]
test_label  <- data$target[-train_index]

# -----------------------------------------
# 6. Apply KNN
# -----------------------------------------

k <- 5

pred <- knn(train = train_data,
            test = test_data,
            cl = train_label,
            k = k)

# -----------------------------------------
# 7. Evaluation
# -----------------------------------------

# Confusion Matrix
print(table(Predicted = pred, Actual = test_label))

# Accuracy
accuracy <- sum(pred == test_label) / length(test_label)
print(paste("Accuracy:", accuracy))

# -----------------------------------------
# 8. Visualization
# -----------------------------------------

# Plot 1: Age vs Heart Disease
ggplot(data, aes(x = age, fill = factor(target))) +
  geom_histogram(binwidth = 5, position = "dodge") +
  labs(title = "Age vs Heart Disease", fill = "Target")

# Plot 2: Cholesterol vs Heart Rate
ggplot(data, aes(x = chol, y = thalach, color = factor(target))) +
  geom_point(size = 3) +
  labs(title = "Cholesterol vs Heart Rate", color = "Target")

# -----------------------------------------
# END
# -----------------------------------------
# Heart Disease Prediction with K-Nearest Neighbours (R)

An academic project that predicts whether a patient has heart disease from six clinical measurements, using a K-Nearest Neighbours (KNN) classifier written in R.

## Data

`heart_disease_110_rows.csv` has 110 rows and 7 columns:

| Column | Meaning |
|---|---|
| `age` | Age in years |
| `sex` | 1 = male, 0 = female |
| `cp` | Chest-pain type (0–3) |
| `trestbps` | Resting blood pressure |
| `chol` | Serum cholesterol |
| `thalach` | Maximum heart rate achieved |
| `target` | 1 = heart disease, 0 = none (the label) |

It is a small teaching dataset, so results are for learning, not for clinical use.

## Method (`assignment2.R`)

1. Load the CSV and check for missing values.
2. Min-max normalise the six features so no single feature dominates the distance.
3. Split 70% train / 30% test with a fixed seed (`set.seed(123)`).
4. Classify with `class::knn` (default `k = 5`).
5. Report the confusion matrix and accuracy, and plot age vs. disease and cholesterol vs. heart rate.

The project report is in `heart_disease_knn_final.docx`; the resume version also compares different values of K against a logistic-regression baseline.

## Run it

Needs R with the `class` and `ggplot2` packages. Edit the path in the `read.csv(...)` line of `assignment2.R` to point to the CSV in this folder, then run:

```r
install.packages(c("class", "ggplot2"))
source("assignment2.R")
```

## Author

Joel Thomas Jacob · [GitHub](https://github.com/JTX7HD)

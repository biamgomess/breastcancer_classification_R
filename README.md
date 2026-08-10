# Breast Cancer Diagnostic Classification in R

An end-to-end **data analysis and machine-learning classification project in R** using the Breast Cancer Wisconsin (Diagnostic) dataset.

The project focuses on data cleaning, exploratory data analysis, explainable classification, cross-validation, ROC analysis and error interpretation.

> **Educational portfolio project:** this analysis is intended to demonstrate data-science methodology and is **not a clinical diagnostic tool**.

## Project Highlights

- **569 observations**
- **30 diagnostic features**
- Stratified **70 / 30 train-test split**
- Explainable **Decision Tree** model using three geometric features
- **10-fold cross-validation** for tree-depth selection
- Test **accuracy: 85.96 %**
- Test **ROC-AUC: 0.8862**
- Malignant-class **sensitivity: 76.56 %**
- Malignant-class **specificity: 91.59 %**
- Comparison with a simple rule-based classifier
- Reproducible Quarto / R workflow

The reported test results above come from the original rendered R analysis preserved as the baseline for this portfolio reconstruction.

---

## Why This Project

The goal is not simply to obtain a high classification score. The project demonstrates the full analytical workflow:

```text
Raw Data
   ↓
Data Quality Checks
   ↓
Cleaning & Labeling
   ↓
Exploratory Data Analysis
   ↓
Train / Test Split
   ↓
Cross-Validated Decision Tree
   ↓
Probability Predictions
   ↓
Classification Metrics + ROC-AUC
   ↓
Error Analysis & Interpretation
```

The model deliberately uses only:

- `radius_mean`
- `perimeter_mean`
- `area_mean`

This creates a compact, interpretable baseline and makes it possible to discuss both model performance and the limitations of using strongly related geometric features.

---

## Dataset

The project uses the **Breast Cancer Wisconsin (Diagnostic)** dataset from the UCI Machine Learning Repository.

The dataset contains features computed from digitized images of fine needle aspirate samples of breast masses. The target variable is:

- `B` — Benign
- `M` — Malignant

### Dataset summary

| Item | Value |
|---|---:|
| Observations | 569 |
| Raw columns | 33 |
| Diagnostic features | 30 |
| Benign samples | 357 |
| Malignant samples | 212 |
| Missing diagnostic feature values | 0 |
| Empty artifact column removed | `Unnamed: 32` |

Dataset citation:

> Wolberg, W., Mangasarian, O., Street, N., & Street, W. (1993). *Breast Cancer Wisconsin (Diagnostic)* [Dataset]. UCI Machine Learning Repository. DOI: 10.24432/C5DW2B.

The UCI dataset is distributed under **CC BY 4.0**. See [`data/DATA_LICENSE.md`](data/DATA_LICENSE.md).

---

## Exploratory Data Analysis

### Class Balance

The dataset is moderately imbalanced, with approximately **62.7 % benign** and **37.3 % malignant** observations.

![Class balance](assets/images/class-balance.png)

### Feature Distributions

Geometric measurements such as radius, perimeter and area show visible differences between the two diagnosis groups.

![Mean radius distribution](assets/images/radius-distribution.png)

### Correlation Structure

Several size-related variables are highly correlated. This is important when interpreting the model because `radius_mean`, `perimeter_mean` and `area_mean` capture closely related morphology.

![Correlation heatmap](assets/images/correlation-heatmap.png)

---

## Modeling Approach

A stratified 70 / 30 split is used so that the diagnosis proportions are preserved in both subsets.

The original split contains:

| Set | Benign | Malignant | Total |
|---|---:|---:|---:|
| Training | 249 | 148 | 397 |
| Test | 107 | 64 | 171 |

The Decision Tree is trained with `caret` using:

- `method = "rpart2"`
- 10-fold cross-validation
- class probabilities
- ROC as the tuning metric
- a fixed random seed for reproducibility

The model is intentionally restricted to three features:

```text
radius_mean
perimeter_mean
area_mean
```

---

## Model Evaluation

### Test Confusion Matrix

![Decision tree confusion matrix](assets/images/confusion-matrix.png)

With **Malignant treated as the positive class**, the verified baseline confusion matrix corresponds to:

- True negatives: 98
- False positives: 9
- False negatives: 15
- True positives: 49

### Verified Baseline Metrics

| Metric | Value |
|---|---:|
| Accuracy | 85.96 % |
| Sensitivity — Malignant | 76.56 % |
| Specificity — Malignant | 91.59 % |
| Precision — Malignant | 84.48 % |
| F1-score — Malignant | 80.33 % |
| ROC-AUC | 0.8862 |

The updated R report calculates these metrics explicitly with the malignant class as the event of interest.

### Why Sensitivity Matters Here

For this educational classification problem, sensitivity measures how many malignant observations are correctly identified.

The baseline model misses **15 of 64 malignant cases** in the test set. This is an important limitation: a model can have reasonable overall accuracy while still producing a clinically undesirable number of false negatives.

This is one reason why the repository reports multiple metrics rather than relying on accuracy alone.

---

## Rule-Based Baseline

The project also preserves a simple manually defined classifier:

```text
if radius_mean > 15       → Malignant
else if perimeter_mean > 100 → Malignant
else if area_mean > 750   → Malignant
else                      → Benign
```

Its test accuracy is slightly higher than the fitted tree in the original split, but its malignant sensitivity is lower.

| Metric | Decision Tree | Rule-Based |
|---|---:|---:|
| Accuracy | 85.96 % | 86.55 % |
| Sensitivity — Malignant | 76.56 % | 71.88 % |
| Specificity — Malignant | 91.59 % | 95.33 % |
| Precision — Malignant | 84.48 % | 90.20 % |
| F1-score — Malignant | 80.33 % | 80.00 % |

This comparison illustrates why choosing a model only from **accuracy** can be misleading.

---

## Repository Structure

```text
.
├── README.md
├── LICENSE
├── .gitignore
├── CITATION.cff
├── install_packages.R
├── report.qmd
├── index.html
│
├── data/
│   ├── data.csv
│   └── DATA_LICENSE.md
│
└── assets/
    ├── styles.css
    └── images/
        ├── class-balance.png
        ├── radius-distribution.png
        ├── correlation-heatmap.png
        └── confusion-matrix.png
```

---

## Reproducing the Analysis

### 1. Clone the repository

```bash
git clone https://github.com/<your-username>/breast-cancer-classification-r.git
cd breast-cancer-classification-r
```

### 2. Install the R dependencies

```r
source("install_packages.R")
```

### 3. Render the Quarto report

```bash
quarto render report.qmd
```

The report will be generated as `report.html`.

---

## Main R Packages

- `tidyverse`
- `janitor`
- `skimr`
- `caret`
- `rsample`
- `rpart`
- `rpart.plot`
- `yardstick`
- `pROC`

---

## Improvements Over the Initial Version

This portfolio version improves the original project by:

- cleaning the repository structure;
- removing local R session artifacts such as `.Rhistory`;
- documenting the original data source and license;
- explicitly defining **Malignant** as the positive class for diagnostic metrics;
- reporting sensitivity, specificity, precision and F1-score separately;
- adding a clear confusion-matrix interpretation;
- discussing false negatives rather than presenting accuracy alone;
- separating source data, code, styles and portfolio images;
- adding reproducibility instructions;
- adding an educational / non-clinical disclaimer;
- providing a polished static project overview for recruiters.

---

## Limitations

This is a small, educational dataset and the model should not be interpreted as a clinically validated diagnostic system.

Additional limitations include:

- the model uses only three strongly correlated features;
- performance is reported on one held-out test split;
- external clinical validation is not performed;
- threshold optimization and probability calibration are outside the current scope;
- no causal interpretation should be inferred from feature associations.

---

## Next Steps

Potential extensions include:

- nested or repeated cross-validation;
- logistic regression as a transparent statistical baseline;
- Random Forest / gradient boosting comparison;
- feature-selection experiments;
- probability calibration;
- threshold analysis focused on false-negative reduction;
- model explainability with variable importance or SHAP-style methods;
- confidence intervals for key performance metrics.

---

## Portfolio Context

This repository demonstrates practical experience with:

- data cleaning;
- exploratory data analysis;
- data visualization;
- binary classification;
- cross-validation;
- model evaluation;
- ROC analysis;
- error analysis;
- reproducible reporting in R and Quarto;
- communicating model limitations.

---

## License

The source code and project documentation are released under the **MIT License**.

The dataset has its own license and attribution requirements; see [`data/DATA_LICENSE.md`](data/DATA_LICENSE.md).

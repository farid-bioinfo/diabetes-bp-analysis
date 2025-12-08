# Diabetes and Blood Pressure Analysis

**Author:** Farid  
**Date:** December 2025  
**Languages:** Python, R

---

## 📋 Project Overview

This project demonstrates a complete statistical analysis pipeline comparing blood pressure measurements between diabetic and non-diabetic patients. The analysis uses both **Python** (for data manipulation and visualization) and **R** (for statistical inference), showcasing proficiency in both languages commonly used in bioinformatics and biostatistics.

### Key Question
**Do diabetic patients have significantly different blood pressure compared to non-diabetic patients?**

---

## 🔬 Methodology

### Dataset
- **Sample Size:** 20 patients (10 diabetic, 10 non-diabetic)
- **Variables Measured:**
  - Patient ID
  - Age (years)
  - Blood Pressure (mmHg)
  - Diabetes Status (Yes/No)

### Analysis Pipeline

**Python Analysis (`diabetes_bp_analysis.py`):**
- Exploratory data analysis
- Descriptive statistics
- Data filtering and grouping
- Visualization of relationships

**R Statistical Analysis (`diabetes_bp_statistical_analysis.R`):**
- Two-sample t-test (Welch's)
- Effect size calculation (Cohen's d)
- Confidence interval estimation
- Simulation-based validation

---

## 📊 Key Findings

### Statistical Results

| Metric | Diabetic Group | Non-Diabetic Group |
|--------|---------------|-------------------|
| **Mean BP** | 149.5 mmHg | 129.6 mmHg |
| **Standard Deviation** | 6.96 mmHg | 3.20 mmHg |
| **Sample Size** | n = 10 | n = 10 |

**Difference in Means:** 19.9 mmHg

### Hypothesis Test Results

- **t-statistic:** 5.86
- **p-value:** 0.0002844 (p < 0.001)
- **95% Confidence Interval:** [13.9, 30.5] mmHg
- **Cohen's d:** 3.5 (large effect size)

### Interpretation

The analysis reveals **highly significant evidence** (p < 0.001) that diabetic patients have elevated blood pressure compared to non-diabetic patients. The difference of approximately 20 mmHg represents:

- A **15% increase** in mean blood pressure
- A **large clinical effect** (Cohen's d > 0.8)
- An **extremely unlikely result** if there were truly no difference between groups (would occur by chance < 0.03% of the time)

---

## 📈 Visualizations

### Blood Pressure Comparison
![Diabetes Comparison](diabetes_comparison.png)

*Scatter plot showing blood pressure by age, colored by diabetes status. Red points represent diabetic patients, green points represent non-diabetic patients.*

### Age and Blood Pressure Relationship
![Age BP Scatter](age_bp_scatter.png)

*Relationship between patient age and blood pressure measurements across all participants.*

---

## 💻 Technologies Used

**Python Libraries:**
- `pandas` - Data manipulation and analysis
- `matplotlib` - Data visualization

**R Packages:**
- Base R statistical functions
- Graphics for visualization

---

## 📁 Repository Structure

```
diabetes-bp-analysis/
├── README.md                              # This file
├── patient_data.csv                       # Raw dataset
├── diabetes_bp_analysis.py                # Python exploratory analysis
├── diabetes_bp_statistical_analysis.R     # R statistical testing
├── age_bp_scatter.png                     # Visualization 1
└── diabetes_comparison.png                # Visualization 2
```

---

## 🚀 How to Run

### Python Analysis

```bash
# Requires: Python 3.7+, pandas, matplotlib
python diabetes_bp_analysis.py
```

**Outputs:** Console statistics + PNG visualizations

### R Statistical Analysis

```r
# Requires: R 4.0+, base R packages
source("diabetes_bp_statistical_analysis.R")
```

**Outputs:** Comprehensive statistical report + PNG visualizations

---

## 📝 Conclusions

### Key Takeaways

1. **Strong Association Found:** Diabetes status is strongly associated with elevated blood pressure in this sample
2. **Statistical Significance:** Results are highly unlikely to be due to chance (p < 0.001)
3. **Clinical Relevance:** The ~20 mmHg difference is clinically meaningful and warrants attention
4. **Effect Size:** Large effect size (Cohen's d = 3.5) indicates substantial practical significance

### Limitations

- **Small Sample Size:** n=10 per group limits generalizability
- **Observational Data:** Cannot establish causal relationships
- **Confounding Variables:** Age and other factors not controlled in this analysis
- **Cross-Sectional Design:** Single time-point measurement

### Future Directions

- Validate findings with larger sample size (n > 100)
- Control for potential confounders (age, BMI, medication use)
- Conduct longitudinal follow-up studies
- Investigate mechanisms underlying the association
- Explore treatment implications

---

## 🎯 Skills Demonstrated

This project showcases:

✅ **Data Analysis:** Exploratory and inferential statistics  
✅ **Programming:** Python and R proficiency  
✅ **Statistical Testing:** Hypothesis testing, p-values, confidence intervals  
✅ **Data Visualization:** Clear, publication-quality graphics  
✅ **Scientific Communication:** Clear interpretation of results  
✅ **Reproducible Research:** Well-documented, runnable code  
✅ **Critical Thinking:** Identification of limitations and future directions  

---

## 📧 Contact

**GitHub:** [farid-bioinfo](https://github.com/farid-bioinfo)

---

## 📄 License

This project is available for educational and portfolio purposes.

---

*This analysis was conducted as part of biostatistics and bioinformatics skill development.*

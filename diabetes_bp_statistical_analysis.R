# ============================================================================
# Diabetes and Blood Pressure Statistical Analysis
# Author: Farid
# Date: December 2025
# 
# Purpose: Inferential statistical analysis comparing blood pressure between 
# diabetic and non-diabetic patients using R
#
# Key Analysis:
# - Two-sample t-test for group comparison
# - Effect size calculation
# - Visualization of distributions
# - Simulation analysis to demonstrate statistical significance
# ============================================================================

# Load required libraries
# Note: Install if needed using: install.packages("package_name")
if (!require("ggplot2")) install.packages("ggplot2")
library(ggplot2)

# ============================================================================
# DATA PREPARATION
# ============================================================================

# Blood pressure measurements (mmHg) for two groups
diabetic_bp <- c(145, 152, 138, 160, 148, 155, 142, 158, 150, 147)
non_diabetic_bp <- c(128, 132, 125, 135, 130, 127, 133, 129, 131, 126)

cat("============================================================\n")
cat("DIABETES AND BLOOD PRESSURE STATISTICAL ANALYSIS\n")
cat("============================================================\n\n")

cat("Dataset Information:\n")
cat("- Diabetic patients: n =", length(diabetic_bp), "\n")
cat("- Non-diabetic patients: n =", length(non_diabetic_bp), "\n\n")

# ============================================================================
# DESCRIPTIVE STATISTICS
# ============================================================================

cat("============================================================\n")
cat("DESCRIPTIVE STATISTICS\n")
cat("============================================================\n\n")

# Calculate summary statistics for each group
diabetic_stats <- list(
  mean = mean(diabetic_bp),
  sd = sd(diabetic_bp),
  median = median(diabetic_bp),
  min = min(diabetic_bp),
  max = max(diabetic_bp)
)

non_diabetic_stats <- list(
  mean = mean(non_diabetic_bp),
  sd = sd(non_diabetic_bp),
  median = median(non_diabetic_bp),
  min = min(non_diabetic_bp),
  max = max(non_diabetic_bp)
)

cat("Diabetic Group:\n")
cat(sprintf("  Mean:   %.2f mmHg\n", diabetic_stats$mean))
cat(sprintf("  SD:     %.2f mmHg\n", diabetic_stats$sd))
cat(sprintf("  Median: %.2f mmHg\n", diabetic_stats$median))
cat(sprintf("  Range:  %.2f - %.2f mmHg\n\n", diabetic_stats$min, diabetic_stats$max))

cat("Non-Diabetic Group:\n")
cat(sprintf("  Mean:   %.2f mmHg\n", non_diabetic_stats$mean))
cat(sprintf("  SD:     %.2f mmHg\n", non_diabetic_stats$sd))
cat(sprintf("  Median: %.2f mmHg\n", non_diabetic_stats$median))
cat(sprintf("  Range:  %.2f - %.2f mmHg\n\n", non_diabetic_stats$min, non_diabetic_stats$max))

# Calculate the difference
bp_difference <- diabetic_stats$mean - non_diabetic_stats$mean
cat(sprintf("Difference in means: %.2f mmHg\n", bp_difference))
cat("============================================================\n\n")

# ============================================================================
# INFERENTIAL STATISTICS: TWO-SAMPLE T-TEST
# ============================================================================

cat("============================================================\n")
cat("STATISTICAL HYPOTHESIS TEST\n")
cat("============================================================\n\n")

cat("Null Hypothesis (H0): No difference in mean blood pressure\n")
cat("                      between diabetic and non-diabetic groups\n\n")
cat("Alternative Hypothesis (H1): Mean blood pressure differs\n")
cat("                             between groups\n\n")

# Perform Welch's two-sample t-test (does not assume equal variances)
t_test_result <- t.test(diabetic_bp, non_diabetic_bp)

# Display results
cat("T-Test Results:\n")
cat(sprintf("  t-statistic: %.4f\n", t_test_result$statistic))
cat(sprintf("  degrees of freedom: %.2f\n", t_test_result$parameter))
cat(sprintf("  p-value: %.7f\n", t_test_result$p.value))
cat(sprintf("  95%% Confidence Interval: [%.2f, %.2f] mmHg\n", 
    t_test_result$conf.int[1], t_test_result$conf.int[2]))

# Interpretation
cat("\nInterpretation:\n")
if (t_test_result$p.value < 0.001) {
  cat("  *** HIGHLY SIGNIFICANT (p < 0.001) ***\n")
  cat("  The difference in blood pressure between groups is extremely\n")
  cat("  unlikely to have occurred by chance alone.\n")
} else if (t_test_result$p.value < 0.05) {
  cat("  ** SIGNIFICANT (p < 0.05) **\n")
  cat("  The difference is statistically significant.\n")
} else {
  cat("  NOT SIGNIFICANT (p >= 0.05)\n")
  cat("  Cannot reject the null hypothesis.\n")
}

cat("\n============================================================\n\n")

# ============================================================================
# EFFECT SIZE CALCULATION
# ============================================================================

cat("============================================================\n")
cat("EFFECT SIZE (Cohen's d)\n")
cat("============================================================\n\n")

# Calculate pooled standard deviation
n1 <- length(diabetic_bp)
n2 <- length(non_diabetic_bp)
pooled_sd <- sqrt(((n1-1) * diabetic_stats$sd^2 + (n2-1) * non_diabetic_stats$sd^2) / 
                  (n1 + n2 - 2))

# Calculate Cohen's d
cohens_d <- bp_difference / pooled_sd

cat(sprintf("Cohen's d: %.3f\n\n", cohens_d))

# Interpret effect size
cat("Effect Size Interpretation:\n")
if (abs(cohens_d) < 0.2) {
  cat("  Small effect\n")
} else if (abs(cohens_d) < 0.5) {
  cat("  Small to medium effect\n")
} else if (abs(cohens_d) < 0.8) {
  cat("  Medium to large effect\n")
} else {
  cat("  Large effect\n")
}

cat("\nThis represents the difference in blood pressure in terms of\n")
cat("standard deviation units, independent of sample size.\n")
cat("============================================================\n\n")

# ============================================================================
# VISUALIZATION 1: DISTRIBUTION COMPARISON
# ============================================================================

cat("Generating visualizations...\n\n")

# Create side-by-side histograms
png("bp_distributions.png", width=1200, height=600, res=150)
par(mfrow=c(1,2), mar=c(4,4,3,2))

# Diabetic group histogram
hist(diabetic_bp, 
     col="indianred", 
     border="darkred",
     main="Blood Pressure Distribution\nDiabetic Patients",
     xlab="Blood Pressure (mmHg)",
     xlim=c(120, 165),
     ylim=c(0, 5),
     breaks=8)
abline(v=diabetic_stats$mean, col="darkred", lwd=3, lty=2)
text(diabetic_stats$mean, 4.5, 
     sprintf("Mean = %.1f", diabetic_stats$mean), 
     pos=4, col="darkred", cex=0.9)

# Non-diabetic group histogram
hist(non_diabetic_bp, 
     col="lightblue", 
     border="darkblue",
     main="Blood Pressure Distribution\nNon-Diabetic Patients",
     xlab="Blood Pressure (mmHg)",
     xlim=c(120, 165),
     ylim=c(0, 5),
     breaks=8)
abline(v=non_diabetic_stats$mean, col="darkblue", lwd=3, lty=2)
text(non_diabetic_stats$mean, 4.5, 
     sprintf("Mean = %.1f", non_diabetic_stats$mean), 
     pos=4, col="darkblue", cex=0.9)

dev.off()
cat("✓ Saved: bp_distributions.png\n")

# ============================================================================
# VISUALIZATION 2: BOXPLOT COMPARISON
# ============================================================================

png("bp_boxplot_comparison.png", width=800, height=600, res=150)
par(mar=c(4,4,3,2))

# Create data for boxplot
bp_data <- data.frame(
  BP = c(diabetic_bp, non_diabetic_bp),
  Group = factor(c(rep("Diabetic", length(diabetic_bp)), 
                   rep("Non-Diabetic", length(non_diabetic_bp))),
                 levels = c("Diabetic", "Non-Diabetic"))
)

boxplot(BP ~ Group, data=bp_data,
        col=c("indianred", "lightblue"),
        border=c("darkred", "darkblue"),
        main="Blood Pressure Comparison",
        ylab="Blood Pressure (mmHg)",
        ylim=c(110, 165),
        lwd=2)

# Add sample sizes
text(1, 112, sprintf("n=%d", length(diabetic_bp)), cex=0.9)
text(2, 112, sprintf("n=%d", length(non_diabetic_bp)), cex=0.9)

# Add significance indicator
segments(1, 162, 2, 162, lwd=2)
text(1.5, 164, sprintf("p = %.4f ***", t_test_result$p.value), cex=1.1, font=2)

dev.off()
cat("✓ Saved: bp_boxplot_comparison.png\n")

# ============================================================================
# VISUALIZATION 3: SIMULATION TO DEMONSTRATE SIGNIFICANCE
# ============================================================================

cat("\nRunning simulation to demonstrate statistical significance...\n")

# Simulate what random chance looks like
set.seed(42)  # For reproducibility
n_simulations <- 1000
random_differences <- numeric(n_simulations)

# Simulate random group assignments
all_bp <- c(diabetic_bp, non_diabetic_bp)

for(i in 1:n_simulations) {
  # Randomly shuffle and split into two groups
  shuffled <- sample(all_bp)
  group1 <- shuffled[1:10]
  group2 <- shuffled[11:20]
  random_differences[i] <- mean(group1) - mean(group2)
}

png("random_chance_simulation.png", width=900, height=600, res=150)
par(mar=c(4,4,3,2))

hist(random_differences, 
     col="gray80", 
     border="gray40",
     main="Simulation: Differences by Random Chance Alone\nvs. Observed Difference",
     xlab="Difference in Mean Blood Pressure (mmHg)",
     breaks=30,
     xlim=c(-15, 25))

# Add vertical line at 0 (no difference)
abline(v=0, col="blue", lwd=2, lty=2)

# Add vertical line at observed difference
abline(v=bp_difference, col="red", lwd=3)

# Add legend
legend("topright", 
       legend=c("Random chance (H0 true)", 
                "No difference", 
                "Observed difference"),
       col=c("gray80", "blue", "red"), 
       lwd=c(10, 2, 3),
       lty=c(1, 2, 1),
       bty="n")

# Calculate how many simulations had differences as extreme or more
extreme_count <- sum(abs(random_differences) >= abs(bp_difference))
text(-10, max(hist(random_differences, plot=FALSE)$counts) * 0.9,
     sprintf("Only %d out of %d random simulations\n(%.1f%%) had differences this extreme",
             extreme_count, n_simulations, 100*extreme_count/n_simulations),
     pos=4, cex=0.9)

dev.off()
cat("✓ Saved: random_chance_simulation.png\n")

# ============================================================================
# SUMMARY AND CONCLUSIONS
# ============================================================================

cat("\n============================================================\n")
cat("CONCLUSIONS\n")
cat("============================================================\n\n")

cat("1. STATISTICAL SIGNIFICANCE:\n")
cat(sprintf("   Diabetic patients have significantly higher blood pressure\n"))
cat(sprintf("   than non-diabetic patients (p = %.7f).\n\n", t_test_result$p.value))

cat("2. CLINICAL SIGNIFICANCE:\n")
cat(sprintf("   The difference of %.1f mmHg is clinically meaningful and\n", bp_difference))
cat(sprintf("   represents a %.1f%% increase in blood pressure.\n\n", 
    100 * bp_difference / non_diabetic_stats$mean))

cat("3. EFFECT SIZE:\n")
cat(sprintf("   Cohen's d = %.3f indicates a %s effect size.\n\n", 
    cohens_d, 
    ifelse(abs(cohens_d) >= 0.8, "large", 
           ifelse(abs(cohens_d) >= 0.5, "medium", "small"))))

cat("4. CONFIDENCE:\n")
cat(sprintf("   We are 95%% confident the true difference lies between\n"))
cat(sprintf("   %.2f and %.2f mmHg.\n\n", 
    t_test_result$conf.int[1], t_test_result$conf.int[2]))

cat("INTERPRETATION:\n")
cat("These results provide strong evidence for an association between\n")
cat("diabetes status and elevated blood pressure. The extremely low\n")
cat("p-value (< 0.001) indicates this finding is highly unlikely to\n")
cat("have occurred by chance.\n\n")

cat("LIMITATIONS:\n")
cat("- Small sample size (n=10 per group)\n")
cat("- Observational data (cannot establish causation)\n")
cat("- Other confounding variables not controlled\n\n")

cat("NEXT STEPS:\n")
cat("- Larger sample validation\n")
cat("- Control for confounding factors (age, BMI, medication)\n")
cat("- Longitudinal follow-up studies\n")

cat("\n============================================================\n")
cat("ANALYSIS COMPLETE\n")
cat("============================================================\n\n")

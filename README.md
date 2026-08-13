# Pharmacovigilance Disproportionality Analysis
An R script for calculating Reporting Odds Ratio (ROR), 95% confidence intervals, Proportional Reporting Ratio (PRR), and Pearson's chi-square from a 2×2 contingency table.
## What does this script calculate?
- Reporting Odds Ratio (ROR)
- 95% confidence interval for ROR
- Proportional Reporting Ratio (PRR)
- Pearson's chi-square without Yates' continuity correction
- Pearson's chi-square with Yates' continuity correction
- Potential signal classification
## How to use
Enter your data in the following format:
```r
df <- data.frame(
  Symptom = c("EVENT 1", "EVENT 2", "EVENT 3"),
  a = c(10, 20, 15),
  b = c(1000, 2000, 1500),
  c = c(5, 10, 8),
  d = c(5000, 6000, 5500)
)
```
Replace the example event names and values with your own data.

2×2 Contingency Table

	Specific ADR	Other ADRs
Drug/vaccine of interest	a	b
Other drugs/vaccines	c	d

Where:

* a = Specific ADR + drug/vaccine of interest
* b = Other ADRs + drug/vaccine of interest
* c = Specific ADR + other drugs/vaccines
* d = Other ADRs + other drugs/vaccines

Multiple ADRs/events can be entered in the same dataset.

Signal Criterion

A potential signal is flagged when:

ROR > 2 AND Pearson’s chi-square without Yates’ correction > 4

A result is classified as YES when both criteria are met.

Output

The script produces:

* ROR
* Lower 95% CI
* Upper 95% CI
* PRR
* Chi-square without Yates’ correction
* Chi-square with Yates’ correction
* Signal classification

The results are automatically saved as:

disproportionality_results.csv

Requirements

* R

No additional R packages are required.

Important Note

Disproportionality analysis identifies statistical reporting signals. A detected signal does not establish causality or prove that a drug or vaccine caused an adverse event.

License

This project is licensed under the MIT License.

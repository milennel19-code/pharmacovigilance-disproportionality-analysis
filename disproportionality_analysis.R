# ============================================================
# Pharmacovigilance Disproportionality Analysis:
# ROR + Chi-square + PRR
# Data entered directly in script
# ============================================================
# a = specific ADR + drug of interest
# b = other ADRs + drug of interest
# c = specific ADR + other drugs
# d = other ADRs + other drugs
# ============================================================

df <- data.frame(
  Symptom = c("EVENT 1", "EVENT 2", "EVENT 3"),
  a = c(10, 20, 15),
  b = c(1000, 2000, 1500),
  c = c(5, 10, 8),
  d = c(5000, 6000, 5500)
)

# ============================================================
# Function to calculate ROR, CI, PRR, and Chi-square
# ============================================================

calc_signal <- function(Symptom, a, b, c, d) {
  
  # --- ROR (cross-product / Reporting Odds Ratio) ---
  ROR <- (a * d) / (b * c)
  
  # 95% CI using log-normal approximation (standard method)
  SE_log_ROR <- sqrt(1/a + 1/b + 1/c + 1/d)
  CI_low  <- exp(log(ROR) - 1.96 * SE_log_ROR)
  CI_high <- exp(log(ROR) + 1.96 * SE_log_ROR)
  
  # --- PRR (Proportional Reporting Ratio) ---
  PRR <- (a / (a + b)) / (c / (c + d))
  
  # --- Chi-square WITHOUT Yates continuity correction ---
  N <- a + b + c + d
  ChiSq_no_Yates <- N * (a * d - b * c)^2 /
    ((a + b) * (c + d) * (a + c) * (b + d))
  
  # --- Chi-square WITH Yates correction (shown for reference/comparison) ---
  ChiSq_Yates <- N * (abs(a * d - b * c) - N / 2)^2 /
    ((a + b) * (c + d) * (a + c) * (b + d))
  
  return(data.frame(
    Symptom, a, b, c, d,
    ROR = round(ROR, 4),
    CI_low = round(CI_low, 4),
    CI_high = round(CI_high, 4),
    PRR = round(PRR, 4),
    ChiSq_no_Yates = round(ChiSq_no_Yates, 3),
    ChiSq_Yates = round(ChiSq_Yates, 3)
  ))
}

# ============================================================
# Run on all rows
# ============================================================

results <- do.call(rbind, Map(calc_signal, df$Symptom, df$a, df$b, df$c, df$d))

# Flag signals: ROR > 2 AND Chi-square (no Yates) > 4
results$Signal <- ifelse(results$ROR > 2 & results$ChiSq_no_Yates > 4, "YES", "no")

# View in console
print(results)

# Quick count of signals
cat("\nSignals flagged:", sum(results$Signal == "YES"), "out of", nrow(results), "\n")

# Save to CSV in your working directory
write.csv(results, "disproportionality_results.csv", row.names = FALSE)

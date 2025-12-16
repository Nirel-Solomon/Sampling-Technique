# Set seed for reproducibility
set.seed(123)

# 1. Create a hypothetical population of 320 students with scores
population_size <- 320
population <- data.frame(
  ID = 1:population_size,
  Score = rnorm(population_size, mean = 70, sd = 10)
)

# 2. Simple Random Sampling With Replacement (SRSWR)
sample_wr <- population[sample(1:population_size, 30, replace = TRUE), ]

# 3. Simple Random Sampling Without Replacement (SRSWOR)
sample_wor <- population[sample(1:population_size, 30, replace = FALSE), ]

# 4. Calculate and compare mean and variance
wr_mean <- mean(sample_wr$Score)
wor_mean <- mean(sample_wor$Score)

wr_var  <- var(sample_wr$Score)
wor_var <- var(sample_wor$Score)

comparison <- data.frame(
  Method = c("SRSWR", "SRSWOR"),
  Sample_Mean = c(wr_mean, wor_mean),
  Sample_Variance = c(wr_var, wor_var)
)

print(comparison)

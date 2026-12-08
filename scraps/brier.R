library(tidyverse)

responses <- read_csv("scraps/sta240-f26-brier.csv")

outcomes <- c(1, 1, 1, 1, 0, 0, 1, 0)

responses <- responses |>
  rowwise() |>
  mutate(
    brier_score = mean((c_across(house2dems:cops2waynestock) - outcomes)^2, na.rm = TRUE)
  ) |>
  ungroup()

responses |>
  count(brier_score < 0.25) |>
  mutate(
    prop = n / sum(n)
  )

responses |>
  filter(!(name %in% c("COIN FLIP", "TRUTH", "ANTI-TRUTH"))) |> 
  ggplot(aes(x = brier_score)) +
  geom_histogram(binwidth = 0.025, color = "white") +
  geom_vline(xintercept = 0.25, linetype = "dashed", color = "red") +
  labs(x = "Brier score", y = "Number of students") +
  theme_minimal()
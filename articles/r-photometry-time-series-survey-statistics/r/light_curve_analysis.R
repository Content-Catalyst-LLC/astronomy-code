# Photometry, Time-Series, and Survey Statistics
#
# Educational R workflow using synthetic light-curve data.
# Designed for astronomy articles on photometry, exoplanet transits,
# variable stars, survey catalogs, and statistical inference.

set.seed(42)

observations <- data.frame(
  observation_index = 1:240
)

observations$time_days <- seq(0, 30, length.out = nrow(observations))

# Synthetic light curve with a periodic transit-like dip plus noise.
period_days <- 5
phase <- (observations$time_days %% period_days) / period_days
transit_depth_mag <- ifelse(phase > 0.46 & phase < 0.54, 0.035, 0)

observations$magnitude <- 12.0 + transit_depth_mag + rnorm(nrow(observations), mean = 0, sd = 0.006)
observations$magnitude_uncertainty <- 0.006

summary_table <- data.frame(
  mean_magnitude = mean(observations$magnitude),
  sd_magnitude = sd(observations$magnitude),
  min_magnitude = min(observations$magnitude),
  max_magnitude = max(observations$magnitude)
)

dir.create("articles/r-photometry-time-series-survey-statistics/outputs", recursive = TRUE, showWarnings = FALSE)

write.csv(
  observations,
  "articles/r-photometry-time-series-survey-statistics/outputs/synthetic_light_curve.csv",
  row.names = FALSE
)

write.csv(
  summary_table,
  "articles/r-photometry-time-series-survey-statistics/outputs/light_curve_summary.csv",
  row.names = FALSE
)

png("articles/r-photometry-time-series-survey-statistics/outputs/synthetic_light_curve.png", width = 900, height = 600)
plot(
  observations$time_days,
  observations$magnitude,
  type = "p",
  xlab = "Time (days)",
  ylab = "Apparent magnitude",
  main = "Synthetic Transit-Like Light Curve"
)
dev.off()

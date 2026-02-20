# Load required libraries
library(forecast)
library(ggplot2)

# Read dataset
sales_data <- read.csv("data/sales.csv")

# Convert Sales column to time series
ts_data <- ts(sales_data$Sales, frequency = 12)

# -----------------------------
# Plot Original Data
# -----------------------------
png("output/original_plot.png")
plot(ts_data,
     main = "Monthly Sales Data",
     col = "blue",
     ylab = "Sales",
     xlab = "Time")
dev.off()

# -----------------------------
# Build ARIMA Model
# -----------------------------
model <- auto.arima(ts_data)

# -----------------------------
# Forecast Next 12 Months
# -----------------------------
forecast_values <- forecast(model, h = 12)

# -----------------------------
# Save Forecast Plot (FIXED)
# -----------------------------
png("output/forecast_plot.png")

plot(forecast_values,
     main = "Sales Forecast for Next 12 Months")

dev.off()

# Print model summary
summary(model)
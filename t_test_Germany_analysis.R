# Project: Impact of Germany's 2007 Non-Smoker Protection Act on Cardiovascular mortality
# Data Source : IHME Global Burden of Disease (GBD)
# Country : Germany
# Outcome : Cardiovascular disease mortality rate
# Analysis : Welch Two-Sample t-test(Before vs After policy)
# Period : 1988-2023
# Author : Neha Rane 


# Upload the file 
library(tidyverse)
data <- read_csv(file.choose())
# Check the structure of the file 
head(data)
str(data)
# Keeping only relevant variables 
data <- data %>%
  select(year, val, cause_name)
# Rename the variable val to make it better and clear
data <- data %>%
  rename(mortality_rate = val)
# The policy was implemented in 2007 so let's remove that year
data <- data %>%
  filter(year != 2007)
# Let's create before vs after variable 
data <- data %>%
  mutate(policy_period = ifelse(year < 2007, "Before", "After"))
# Check the variable 
table(data$policy_period)
# Descriptive statistics 
data %>%
  group_by(policy_period) %>%
  summarise(
    mean_mortality = mean(mortality_rate),
    sd = sd(mortality_rate),
    n = n()
  )

#Run the t-test
t_test_result <- t.test(mortality_rate ~ policy_period, data = data)

t_test_result

# Create the visualization 
ggplot(data, aes(x = policy_period, y = mortality_rate)) +
  geom_boxplot(fill = "skyblue") +
  labs(
    title = "Cardiovascular Mortality in Germany Before and After the 2007 Smoking Ban",
    x = "Policy Period",
    y = "Mortality Rate per 100,000"
  ) +
  theme_minimal()

ggplot(data, aes(x = year, y = mortality_rate)) +
  geom_line(color="darkred") +
  geom_vline(xintercept = 2007, linetype = "dashed") +
  labs(
    title = "Cardiovascular Mortality Trend in Germany",
    x = "year",
    y = "Mortality Rate"
    
  )




dir.create("figures")
ggsave("figures/cvd_mortality_trend.png", width = 8, height = 5, dpi = 300)








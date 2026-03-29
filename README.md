# Impact of Germany's 2007 Smoking Ban on Cardiovascular Mortality

## Project Objective

This project evaluates whether Germany's 2007 Non-Smoker Protection Act was associated with changes in cardiovascular disease mortality.

## Data Source

Global Burden of Disease (GBD) dataset from the Institute for Health Metrics and Evaluation (IHME).

https://vizhub.healthdata.org/gbd-results/

## Study Design

A pre–post comparison of cardiovascular mortality rates:

Before policy: 1988–2006  
After policy: 2008–2023  

The policy implementation year (2007) was excluded.

## Statistical Method

Welch two-sample t-test comparing mortality before and after policy implementation.

## Results

Mean mortality before policy: 428.21  
Mean mortality after policy: 394.95  

t = -4.42  
p = 0.0017

The results suggest a statistically significant reduction in cardiovascular mortality after the smoking ban.

## Tools Used

R  
tidyverse  
ggplot2

## Visualization

![Mortality Trend](figures/cvd_mortality_trend.png)
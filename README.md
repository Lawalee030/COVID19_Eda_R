# COVID-19 Open Line List — Exploratory Data Analysis in R

**Author:** Lawal Ololade Ipadeola
**Tool:** R (RStudio)
**Dataset Source:** [Kaggle — COVID-19 Open Line List](https://www.kaggle.com)
**GitHub:** [Lawalee030](https://github.com/Lawalee030)

---

## Project Overview

This project performs an exploratory data analysis (EDA) on the COVID-19 Open Line List dataset obtained from Kaggle. The dataset contains individual-level records of confirmed COVID-19 cases from across the world, including demographic information, clinical details, travel history, and patient outcomes.

The goal of this analysis is to uncover patterns in the spread, demographics, symptoms, and fatality of COVID-19 cases during the early phase of the pandemic (December 2019 – June 2020).

---

## Dataset

- **File:** `COVID19_open_line_list.csv`
- **Source:** Kaggle
- **Records:** 14,126 rows × 45 columns
- **Key columns:** age, sex, country, symptoms, outcome, date of onset, date of confirmation, chronic disease status, travel history, Wuhan origin

---

## Tools and Packages Used

| Tool/Package | Purpose |
|---|---|
| R / RStudio | Main analysis environment |
| tidyverse | Data cleaning and visualisation |
| janitor | Standardising column names |
| lubridate | Parsing date columns |
| scales | Formatting chart axes |
| patchwork | Combining multiple plots |

---

## Project Structure

```
covid19_analysis/
├── COVID19_open_line_list.csv          ← Raw dataset from Kaggle
├── covid19_cleaning.R                  ← Data cleaning script
├── covid19_visualisation.R             ← Visualisation script
├── plot1_epidemic_curve.png
├── plot2_cases_by_country.png
├── plot3_cfr_by_age.png
├── plot4_symptoms.png
├── plot5_sex_distribution_cfr.png
├── plot6_onset_to_confirmed.png
└── README.md
```

---

## Data Cleaning Steps

1. Removed completely empty and unnamed trailing columns
2. Standardised all column names to snake_case
3. Normalised free-text values in `sex`, `lives_in_wuhan`, and `outcome` columns
4. Parsed all date columns into proper R Date format
5. Calculated time intervals between key clinical events (onset → admission → confirmation → discharge)
6. Converted age ranges like "50-59" into numeric midpoint values (54.5)
7. Binned age into 10-year age groups
8. Filled missing country values using the province column (recovered Taiwan cases)
9. Added chronic disease and Wuhan origin flag columns

---

## Key Findings

### 1. Geographic Spread
China recorded the highest number of confirmed cases at **10,446**, followed by Taiwan (978), South Korea (938), Japan (731), and Italy (588). This reflects the early epicentre of the outbreak in Wuhan, China.

### 2. Case Fatality Rate by Age Group
Older patients were significantly more at risk. The **80+ age group recorded the highest Case Fatality Rate (CFR) at 60%**, confirming that advanced age was a major risk factor for COVID-19 mortality during the early phase of the pandemic.

### 3. Most Common Symptom
**Fever was the most frequently reported symptom**, recorded in 291 cases, followed by cough and pneumonia. This highlights fever as the primary clinical indicator for early COVID-19 detection.

### 4. Sex Distribution
**Males accounted for 56% of confirmed cases**, suggesting higher susceptibility compared to females. Males also recorded a higher Case Fatality Rate, indicating greater vulnerability to severe outcomes.

---

## Visualisations

| Plot | Description |
|------|-------------|
| `plot1_epidemic_curve.png` | Daily and cumulative confirmed cases over time |
| `plot2_cases_by_country.png` | Top 10 countries by confirmed case count |
| `plot3_cfr_by_age.png` | Case Fatality Rate by 10-year age group |
| `plot4_symptoms.png` | Top 15 most frequently reported symptoms |
| `plot5_sex_distribution_cfr.png` | Sex distribution and CFR comparison |
| `plot6_onset_to_confirmed.png` | Days from symptom onset to case confirmation |

---

## How to Reproduce This Analysis

1. Clone this repository or download the files
2. Open `covid19_analysis.Rproj` in RStudio
3. Run `covid19_cleaning.R` first to clean the raw data
4. Run `covid19_visualisation.R` to generate all plots
5. All plots will be saved to your working directory as PNG files

---

## Limitations

- A large proportion of outcome, age, and symptom data is missing (NA), which may affect the representativeness of CFR and symptom findings
- The dataset covers the early phase of the pandemic only (up to mid-2020)
- Age ranges were converted to midpoint values for numeric analysis, which introduces minor approximation

---

*This project was created as part of a personal data analysis portfolio.*

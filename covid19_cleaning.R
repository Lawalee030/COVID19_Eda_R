# COVID-19 Open Line List — KPI Analysis
# Dataset : COVID19_open_line_list.csv  (~14,126 records)
# Purpose : Data cleaning, KPI computation, and visualisations
# Author  : [Lawal Ololade Ipadeola]
# Date    : Sys.Date()

#Clear previous variables 
rm(list=ls())
options(timeout = 2000)
options(repos = "https://cran.rstudio.com/")
# PACKAGES TO BE INSTALLED 
required_packages <- c(
  "tidyverse",   # dplyr, ggplot2, tidyr, readr, stringr, forcats, lubridate
  "readxl",      # (available if needed for Excel inputs)
  "janitor",     # clean_names(), tabyl()
  "scales",      # label_percent(), label_comma()
  "lubridate",   # date parsing
  "ggthemes",    # clean plot themes
  "patchwork"    # combine plots
)

install_if_missing <- function(pkg) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg, repos = "https://cran.r-project.org")
  }
}
invisible(lapply(required_packages, install_if_missing))
invisible(lapply(required_packages, library, character.only = TRUE))


# ── 1. DATA IMPORT & FIRST LOOK 
# Option A — Base R (read.csv, no extra packages needed)
raw_covid <- read.csv(
  "C:/Users/ipadeola/OneDrive/New Covid 19 Dataset/archive/COVID19_open_line_list.csv"
)

glimpse(raw_covid)
view(raw_covid)
str(raw_covid)
summary(raw_covid)

# 2. DATA CLEANING 
clean_covid <- raw_covid %>%
  # Remove empty columns
  select(where(~ !all(is.na(.)))) 

#Remove "Unnamed" junk columns
clean_covid1 <- clean_covid %>%
  select(-starts_with("Unnamed"))

# Standardise column names to snake_case
clean_covid2 <- clean_covid1 %>% 
janitor::clean_names() 
glimpse(clean_covid2)


# Work on the sex column to ensure consistency
clean_covid3<- clean_covid2 %>%
mutate(
  sex = str_to_lower(str_trim(sex)),
  sex = case_when(
    sex %in% c("male", "m")   ~ "Male",
    sex %in% c("female", "f") ~ "Female",
    TRUE                       ~ NA_character_
  )
)
print(table(clean_covid3$sex, useNA = "always"))

#Normalize the lives in wuhan column
clean_covid4 <- clean_covid3 %>%
  mutate(
    lives_in_wuhan = str_to_lower(str_trim(lives_in_wuhan)),
    lives_in_wuhan = case_when(
      lives_in_wuhan %in% c("yes", "1") ~ "Yes",
      lives_in_wuhan %in% c("no",  "0") ~ "No",
      TRUE                               ~ NA_character_
    )
  )

print(table(clean_covid4$lives_in_wuhan, useNA = "always"))
    
# Collapse outcome variants
clean_covid5 <- clean_covid4 %>%
  mutate(
    outcome_clean = str_to_lower(str_trim(as.character(outcome))),
    outcome_clean = case_when(
      str_detect(outcome_clean, "death|died|deceased") ~ "Death",
      str_detect(outcome_clean, "discharg|recover")    ~ "Discharged/Recovered",
      str_detect(outcome_clean, "stable|hospital")     ~ "Hospitalised/Stable",
      TRUE                                              ~ NA_character_
    )
  )  

#Parse date columns into proper R Date objects
clean_covid6 <- clean_covid5 %>%
  mutate(
    date_onset     = dmy(date_onset_symptoms),
    date_admission = dmy(date_admission_hospital),
    date_confirmed = dmy(date_confirmation),
    date_end       = dmy(date_death_or_discharge)
  )
print(head(clean_covid6[, c("date_onset", "date_admission", "date_confirmed", "date_end")]))

#Time intervals between events (in days) 
clean_covid7 <- clean_covid6 %>%
  mutate(
    onset_to_admission = as.numeric(date_admission - date_onset),
    onset_to_confirmed = as.numeric(date_confirmed - date_onset),
    admission_to_end   = as.numeric(date_end - date_admission)
  )
print(summary(clean_covid7[, c("onset_to_admission", "onset_to_confirmed", "admission_to_end")]))

# Convert age to numeric, handling ranges like "50-59" → midpoint 54.5
clean_covid8 <- clean_covid7 %>%
  mutate(
    # Step 1: Direct conversion first
    age_num = suppressWarnings(as.numeric(age)),
    
    # Step 2: For rows that are still NA and contain "-", calculate midpoint
    age_num = case_when(
      !is.na(age_num)                    ~ age_num,          
      is.na(age_num) & str_detect(age, "-") ~ (
        as.numeric(str_extract(age, "^[0-9]+")) +            
          as.numeric(str_extract(age, "[0-9]+$"))              
      ) / 2,                                                 
      TRUE                               ~ NA_real_          
    )
  )

print(summary(clean_covid8$age_num))

#Bind the age into 10-year age groups
clean_covid9 <- clean_covid8 %>%
  mutate(
    age_group = cut(
      age_num,
      breaks = c(0, 9, 19, 29, 39, 49, 59, 69, 79, Inf),
      labels = c("0-9","10-19","20-29","30-39","40-49","50-59","60-69","70-79","80+"),
      right  = TRUE,
      include.lowest = TRUE
    )
  )
print(table(clean_covid9$age_group, useNA = "always")) 

#Add chronic disease flag and Wuhan origin flag
final_clean_covid <- clean_covid9 %>%
  mutate(
    chronic_disease_binary = as.logical(chronic_disease_binary),
    wuhan_origin           = wuhan_0_not_wuhan_1 == 0L
  )

print(table(final_clean_covid$chronic_disease_binary, useNA = "always"))

glimpse(final_clean_covid)


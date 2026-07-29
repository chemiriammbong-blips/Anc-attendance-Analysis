#Maternal Health Project 4
#Analysis by CheMiriam_Health Data Analyst
#July 2026
library(readxl)
library(dplyr)
library(janitor)
library(ggplot2)
library(forcats)
#Import data ----
anc_raw <- ANC_Data_Entry_with_Scoring_Abanda_Claudia_2 <- read_excel("C:/Users/DELL/Downloads/ANC_Data_Entry_with_Scoring (Abanda Claudia) 2.xlsx")

dim(anc_raw)
str(anc_raw)
head(anc_raw)
 
anc <- anc_raw %>%
  clean_names()
names(anc)
nrow(anc)
ncol(anc)

#Data Management---- 
anc <- anc %>%
  filter(!is.na(age))
nrow(anc)

anc <- anc %>%
  mutate(
    marital_status       = factor(marital_status),
    maternal_occupation  = factor(tolower(maternal_occupation)),
    religion              = factor(religion),
    maternal_education   = factor(maternal_education,
                                  levels = c("no former education", "primary",
                                             "secondary", "tertiary"),
                                  ordered = TRUE),
    partner_education    = factor(partner_education,
                                  levels = c("no former education", "primary",
                                             "secondary", "tertiary"),
                                  ordered = TRUE),
    partner_occupation   = factor(tolower(partner_occupation)),
    gestational_age      = factor(gestational_age,
                                  levels = c("1st trimester", "2nd trimester",
                                             "3rd trimester"),
                                  ordered = TRUE),
    start_of_anc         = factor(start_of_anc,
                                  levels = c("1st trimester", "2nd trimester",
                                             "3rd trimester"),
                                  ordered = TRUE),
    facility_decision    = factor(facility_decision),
    utilization_decision = factor(utilization_decision),
    barriers_to_anc      = factor(barriers_to_anc),
    knowledge_category   = factor(knowledge_category, levels = c("Poor", "Good")),
    attitude_category    = factor(attitude_category,
                                  levels = c("Negative", "Neutral", "Positive"),
                                  ordered = TRUE)
  )

anc <- anc %>%
  mutate(
    number_of_pregnancies = factor(as.character(number_of_pregnancies),
                                   levels = c("1", "2", "3", "4", "5", ">5"),
                                   ordered = TRUE)
  )

anc <- anc %>%
  mutate(
    gravidity = case_when(
      number_of_pregnancies == "1"        ~ "Primigravida",
      number_of_pregnancies %in% c("2", "3", "4") ~ "Multigravida",
      number_of_pregnancies %in% c("5", ">5")     ~ "Grand multigravida"
    ),
    gravidity = factor(gravidity,
                       levels = c("Primigravida", "Multigravida", "Grand multigravida"))
  )

anc <- anc %>%
  mutate(
    parity = case_when(
      number_of_children == 0                           ~ "Nulliparous",
      number_of_children == 1                           ~ "Primiparous",
      number_of_children >= 2 & number_of_children <= 4 ~ "Multiparous",
      number_of_children >= 5                           ~ "Grand multiparous"
    ),
    parity = factor(parity,
                    levels = c("Nulliparous", "Primiparous", "Multiparous", "Grand multiparous"))
  )

anc <- anc %>%
  mutate(
    age_group = case_when(
      age < 25              ~ "<25",
      age >= 25 & age <= 34 ~ "25-34",
      age >= 35              ~ ">=35"
    ),
    age_group = factor(age_group, levels = c("<25", "25-34", ">=35"))
  )

anc <- anc %>%
  mutate(
    income_group = case_when(
      monthly_income <  20000                          ~ "Low (<20,000 FCFA)",
      monthly_income >= 20000 & monthly_income <= 50000 ~ "Moderate (20,000-50,000 FCFA)",
      monthly_income >  50000                           ~ "High (>50,000 FCFA)"
    ),
    income_group = factor(income_group,
                          levels = c("Low (<20,000 FCFA)",
                                     "Moderate (20,000-50,000 FCFA)",
                                     "High (>50,000 FCFA)"))
  )

anc <- anc %>%
  mutate(
    anc_utilization = if_else(anc_visits >= 4, "Adequate", "Inadequate"),
    anc_utilization = factor(anc_utilization, levels = c("Inadequate", "Adequate"))
  )

anc %>% count(age_group)
anc %>% count(gravidity)
anc %>% count(parity)
anc %>% count(income_group)
anc %>% count(anc_utilization)

#Objective 1: Propotion o ANC visit----
sink("ANC_Results.txt", split = TRUE)
anc %>%
  count(anc_utilization) %>%
  mutate(percent = round(100 * n / sum(n), 1))


anc %>%
  count(start_of_anc) %>%
  mutate(percent = round(100 * n / sum(n), 1))

anc %>%
  summarise(
    mean_visits = mean(anc_visits, na.rm = TRUE),
    sd_visits   = sd(anc_visits, na.rm = TRUE),
    min_visits  = min(anc_visits, na.rm = TRUE),
    max_visits  = max(anc_visits, na.rm = TRUE)
  )

ggplot(anc, aes(x = anc_utilization, fill = anc_utilization)) +
  geom_bar() +
  labs(title = "ANC Utilization Among Respondents (n = 144)",
       x = "ANC Utilization", y = "Number of Women") +
  theme_minimal() +
  theme(legend.position = "none")




























































































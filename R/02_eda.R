library(dplyr)
library(ggplot2)

read_path = file.path("data", "processed", "nndss_influenza_clean.rds")

df = readRDS(read_path)

print(paste("Row count", dim(df)[1]))
print(paste("Col count", dim(df)[2]))

glimpse(df)

missing_summary <- sapply(df, function(x) sum(is.na(x)))
print(missing_summary)

df %>% count(state, sort = TRUE)
df %>% count(sex, sort = TRUE)
df %>% count(indigenous_status, sort = TRUE)
df %>% count(type_subtype, sort = TRUE)
df %>% count(age_group)

weekly_counts <- df %>%
  filter(!is.na(week_ending_friday)) %>%
  count(week_ending_friday, name = "notifications")

ggplot(weekly_counts, aes(x = week_ending_friday, y = notifications)) +
  geom_line() +
  labs(
    title = "Weekly NNDSS Influenza Notifications",
    x = "Week Ending (Friday)",
    y = "Notifications"
  ) +
  theme_minimal()


weekly_subtype <- df %>%
  filter(!is.na(week_ending_friday)) %>%
  count(week_ending_friday, type_subtype, name = "notifications")

ggplot(weekly_subtype, aes(x = week_ending_friday, y = notifications, color = type_subtype)) +
  geom_line() +
  labs(
    title = "Weekly Notifications by Type / Subtype",
    x = "Week Ending (Friday)",
    y = "Notifications",
    color = "Type / Subtype"
  ) +
  theme_minimal()

library("readxl")
library("janitor")

target_file <- "nndss-public-dataset-influenza-laboratory-confirmed.xlsx"

target_sheet <- "2022-2024"

expected_columns <- c("Week Ending (Friday)", "State", "Age  group", "Sex", "Indigenous status", "Type/Subtype")

file_path <- file.path("data", "raw", target_file)

if (!file.exists(file_path)) {
  stop("File doesnt exist")
} else {
  print("File found")
}

all_sheets <- readxl::excel_sheets(file_path)
print(paste("Found", length(all_sheets), "Sheets"))

sheet_list <- lapply(all_sheets, function(s) {
  read_excel(file_path, sheet = s, skip = 1) %>%
    clean_names() %>%
    mutate(
      week_ending_friday = as.Date(week_ending_friday),
      source_sheet = s
    )
})

df <- bind_rows(sheet_list)

df$week_ending_friday <- as.Date(df$week_ending_friday)
df$state <- as.factor(df$state)
df$age_group <- as.factor(df$age_group)
df$sex <- as.factor(df$sex)
df$indigenous_status <- as.factor(df$indigenous_status)
df$type_subtype <- as.factor(df$type_subtype)

save_path <- file.path("data", "processed", "nndss_influenza_clean.rds")

saveRDS(df, file = save_path)

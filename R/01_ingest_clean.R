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

sheets <- readxl::excel_sheets(file_path)

if (!target_sheet %in% sheets) {
    stop("Target sheet doesnt exist")
} else {
    print("Target sheet was fdplyr::glimpseound")
}

df_raw <- readxl::read_excel(file_path, target_sheet, skip = 1)

actual_columns <- names(df_raw)

for (col_name in expected_columns) {
    if (!col_name %in% actual_columns) {
        stop(paste("Column ", col_name, "doesnt exist"))
    } else {
        print(paste("Column ", col_name, "exists"))
    }
}

print("All columns found!")

df <- janitor::clean_names(df_raw[expected_columns])

df$week_ending_friday <- as.Date(df$week_ending_friday)
df$state <- as.factor(df$state)
df$age_group <- as.factor(df$age_group)
df$sex <- as.factor(df$sex)
df$indigenous_status <- as.factor(df$indigenous_status)
df$type_subtype <- as.factor(df$type_subtype)

save_path = file.path("data", "processed", "nndss_influenza_clean.rds")

saveRDS(df, file=save_path)

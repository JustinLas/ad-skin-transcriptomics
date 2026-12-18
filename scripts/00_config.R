# One place for paths. Every script starts with source("scripts/00_config.R")
data_dir <- "C:/bio_data/ad-skin"       # outside the repo and OneDrive, never committed
raw_dir  <- file.path(data_dir, "raw")
dir.create(raw_dir, recursive = TRUE, showWarnings = FALSE)
dir.create("results", showWarnings = FALSE)
dir.create("figures", showWarnings = FALSE)

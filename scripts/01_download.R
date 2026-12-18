source("scripts/00_config.R")
library(GEOquery)

# Step 1: list the files first. Nothing downloads yet.
files <- getGEOSuppFiles("GSE121212", fetch_files = FALSE)
print(files)

# Step 2: only after checking sizes on the GEO page, run this line:
# getGEOSuppFiles("GSE121212", baseDir = raw_dir)

# Step 3: sample metadata (small). Tells you which sample is lesional, non-lesional or healthy.
gse <- getGEO("GSE121212", GSEMatrix = TRUE, destdir = raw_dir)
pheno <- pData(gse[[1]])
write.csv(pheno, "results/sample_metadata.csv")
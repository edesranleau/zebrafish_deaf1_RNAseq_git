# load packages
library(tidyverse)
library(DESeq2)

#load processed data
counts_combined <- readRDS("data_processed/counts_combined.rds")
sample_metadata <- readRDS("data_processed/sample_metadata.rds")

# convert combined counts to matrix
count_matrix <- as.matrix(counts_combined)

# create DESeq2 dataset
dds <- DESeqDataSetFromMatrix(countData = count_matrix, colData = sample_metadata, design = ~ condition)

# keep genes that have at least 10 counts in at least 3 samples
filtered_genes <- rowSums(counts(dds) >= 10) >= 3
dds <- dds[filtered_genes, ]

# run DESeq2
dds <-DESeq(dds)

# save it 
saveRDS(dds, "data_processed/dds.rds")

# extract results
dds_results <- results(dds, contrast = c("condition", "Mutant", "WT"))

# save results
saveRDS(dds_results, "results/dds_results.rds")
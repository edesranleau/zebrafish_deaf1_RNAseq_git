# assign sample IDs to counts_combined columns
colnames(counts_combined) <- rownames(deaf1_6dpf_metadata)

# create metadata table for this sample
sample_metadata <- data.frame(condition = c(rep("Mutant", 5), rep("WT", 4)))
# assign sample IDs to sample_metadata rows
rownames(sample_metadata) <- colnames(counts_combined)
# assign conditions
sample_metadata$condition <- factor(sample_metadata$condition, levels = c("WT", "Mutant"))

sample_metadata # view table

# save processed data
saveRDS(counts_combined, "data_processed/counts_combined.rds")
saveRDS(sample_metadata, "data_processed/sample_metadata.rds")

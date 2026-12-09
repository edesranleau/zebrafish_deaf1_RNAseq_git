# install readxl to match up LL identifier and genes
install.packages("readxl")
 # install ggrepel for annotations
install.packages("ggrepel")
# load libraries
library(tidyverse)
library(ggplot2)
library(pheatmap)
library(readxl)
library(ggrepel)

# load in DESeq2 result
dds_results <- readRDS("results/dds_results.rds")

# load LL identifier into
LL_info <- read_excel("data_raw/v4_3_2geneinfo.xlsx")

# add LL gene IDs as column to dds_results
dds_results$LLgeneID <- rownames(dds_results)

dds_results <- dds_results %>% as.data.frame() %>% left_join(LL_info %>%
      select(LLgeneID, 'LLgeneSymbol (V4.3.2.gtf)'), by = "LLgeneID")

# okay Now save ds_results again sorry
saveRDS(dds_results, "results/dds_results.rds")

# create volcano data frame
volcano_data <- dds_results %>% as.data.frame() %>% filter(!is.na(padj)) %>%
  mutate(significance = case_when(padj < 0.05 & log2FoldChange > 0.5 ~ "upregulated",
      padj < 0.05 & log2FoldChange < -0.5 ~ "downregulated", TRUE ~ "not significant"))
# check how many genes are upregulated, downregulated, or not significant
table(volcano_data$significance)

# create plot
volcano_plot <- ggplot(volcano_data, aes(x = log2FoldChange, y = -log10(padj), color = significance)) + 
  geom_point(alpha = 0.6, size = 1.5) + geom_vline(xintercept = c(-0.5, 0.5), linetype = "dashed") +
  geom_hline(yintercept = -log10(0.05), linetype = "dashed") + scale_color_manual(values = c(
    "upregulated" = "red", "downregulated" = "blue", "not significant" = "gray")) +
  labs(title = "Differential Gene Expression: deaf1 Mutant vs WT", x = "Log2 Fold Change",
    y = "-Log10 Adjusted P-value", color = "Significance") + theme_minimal()

# create gene labels
labeled_genes <- volcano_data %>% filter(significance != "not significant") %>%
  arrange(padj)
# show 10 most significant genes
labeled_genes <- head(labeled_genes, 10)

# add labels
volcano_plot <- volcano_plot <- volcano_plot + geom_text_repel(data = labeled_genes,
    aes(label = `LLgeneSymbol (V4.3.2.gtf)`), size = 3, max.overlaps = Inf)

#view it!!
volcano_plot # it's beautiful 

# save that jawn
ggsave("results_plots/volcano_plot.png", plot = volcano_plot, width = 9,
  height = 7, dpi = 300)

# now for PCA plot..
# load dds 
dds <- readRDS("data_processed/dds.rds")
#apply variance stabilizing transformation
vsd <- vst(dds, blind = FALSE)
pca_plot <- plotPCA(vsd, intgroup = "condition")
pca_plot # view it
# save it
ggsave("results_plots/PCA_plot.png", plot = pca_plot, width = 8, height = 6,
  dpi = 300)

# heatmap time
# select top 50 significant genes
heatmap_genes <- dds_results %>% as.data.frame() %>% filter(padj < 0.05, 
  abs(log2FoldChange) > 0.5) %>% arrange(padj) %>% head(50)
# create matrix with top 50 genes and their expression values
heatmap_matrix <- assay(vsd)[heatmap_genes$LLgeneID, ]
# account for duplicated gene symbols
rownames(heatmap_matrix) <- make.unique(heatmap_genes$'LLgeneSymbol (V4.3.2.gtf)')
# make heatmap!
heatmap <- pheatmap(heatmap_matrix, scale = "row", annotation_col = sample_metadata, cluster_rows = TRUE,
  cluster_cols = TRUE, show_rownames = TRUE, show_colnames = TRUE, fontsize_row = 8,
  main = "Top 50 Differentially Expressed Genes")
# save it 
ggsave("results_plots/heatmap.png", plot = heatmap, width = 6, height = 10,
       dpi = 300)
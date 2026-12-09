# title: Zebrafish deaf1 RNAseq Project
# author: Elizabeth desRanleau
# created: 12/01/2026
# last modified: 12/09/2026
# purpose: to analyze differential gene expression in zebrafish larvae under deaf1 mutant

# create folders
dir.create("data_raw")
dir.create("data_processed")

dir.create("results")
dir.create("results_plots")
dir.create("results_tables")

# install packages
install.packages(c("tidyverse", "ggplot2", "pheatmap"))
install.packages("BiocManager")
BiocManager::install("DESeq2")
BiocManager::install("GEOquery")

# load libraries
library(tidyverse)
library(ggplot2)
library(pheatmap)
library(DESeq2)
library(GEOquery)
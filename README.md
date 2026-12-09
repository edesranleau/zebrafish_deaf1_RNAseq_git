Zebrafish deaf1 RNA-seq Analysis

Project Overview:
This project analyzes publicly available RNA-sequencing data from zebrafish (Danio rerio) to investigate gene expression differences associated with mutations in deaf1.
The analysis focuses on comparing 6 days post-fertilization (dpf) zebrafish embryos carrying the deaf1 23d46i homozygous mutation with wild-type (WT) controls.
The goal is to identify differentially expressed genes associated with the deaf1 mutation and visualize patterns of gene expression using RNA-seq analysis and data visualization techniques.

Dataset:
RNA-seq data were obtained from the Gene Expression Omnibus (GEO).
•	GEO accession: GSE253405
•	Organism: Danio rerio 
•	Developmental stage: 6 dpf
•	Experimental group: deaf1 23d46i homozygous mutants
•	Control group: wild-type
Raw gene count data were obtained from the publicly available GEO supplementary files.

Repository Organization:
The repository is organized into separate directories to keep raw data, processed data, scripts, and analysis outputs organized.
zebrafish_deaf1_RNAseq/
│
│──  README.md
│──  01_setup.R
│
│──  data_raw/
│── data_processed/
│
│── results/
│── results_plots/
│
└── scripts/

Directory Descriptions:
•	README.md: Project overview, dataset information, repository organization, and instructions for reproducing the analysis.
•	01_setup.R: Initializes the R analysis environment and loads required packages.
•	data_raw/: Original downloaded RNA-seq count files.
•	data_processed/: Cleaned and processed data used for downstream analysis.
•	results/: General analysis outputs.
•	results_plots/: Figures (display item of merit) generated during the analysis.
•	scripts/: R scripts containing the analysis workflow.

Software and Packages:
The analysis was performed using R and RStudio.
The following R packages were used:
•	tidyverse
•	ggplot2
•	DESeq2
•	pheatmap
•	GEOquery
Install packages using:
install.packages(c("tidyverse", "ggplot2", "pheatmap", "BiocManager"))
BiocManager::install(c("DESeq2", "GEOquery"))

Analysis Workflow:
The analysis follows a stepwise workflow:
1.	Environment setup: load the required R packages to initialize the project
2.	Data acquisition: obtain RNA-seq count data from GEO accession GSE253405
3.	Sample selection: identify the 6 dpf deaf1 23d46i homozygous mutant samples and corresponding WT controls
4.	Data processing: import, organize, and combine gene-level count data into a combined count matrix
5.	Differential expression analysis: compare gene expression between homozygous mutants and WT controls
6.	Data visualization: generate plots to visualize differential expression results
7.	Results interpretation: examine differentially expressed genes and identify patterns associated with the deaf1 mutation

Reproducing the Analysis:
To reproduce this analysis - 
1.	Clone or download this repository:
git clone https://github.com/YOUR-USERNAME/zebrafish_deaf1_RNAseq.git
2.	Open the project in RStudio
3.	Make sure that the required R and Bioconductor packages are installed.
4.	Run the R scripts in the intended order, beginning with 01_setup.R, followed by the next analysis scripts in number order
5.	The scripts will process the input count data, perform differential expression analysis, and generate the corresponding tables and visualizations
Raw RNA-seq data are publicly available through GEO accession GSE253405.

Acknowledgments:
This project uses publicly available RNA-sequencing data from the Gene Expression Omnibus (GEO). All analyses and visualizations were performed using R.

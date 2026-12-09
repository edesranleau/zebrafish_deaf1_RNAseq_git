# get data
gse <- getGEO("GSE253405", GSEMatrix = TRUE)

# analyze sets to pick from
dim(gse[[1]]) # NovaSeq 6000
dim(gse[[2]]) #NextSeq 550
metadata1 <- as.data.frame(colData(gse[[1]]))
metadata2 <- as.data.frame(colData(gse[[2]]))
head(metadata1)
head(metadata2)
# inspect genotype distribution
table(metadata1$genotype.ch1)
table(metadata2$genotype.ch1)

# I picked gse[[1]] since there are both 2dpf and 6dpf samples

# filter out deaf1 samples
# identify developmental stage + genotypes
deaf1_metadata <- metadata1[grepl("deaf1 23d46i", metadata1$genotype.ch1),]
# identify tissue type
deaf1_metadata[, c("title", "genotype.ch1", "tissue.ch1")]

# filter for 6dpf WTs and homozygous
deaf1_6dpf_metadata <- deaf1_metadata[grepl("6 dpf", deaf1_metadata$title) &
    !grepl("heterozygotes", deaf1_metadata$genotype.ch1),]
# check filter
table(deaf1_6dpf_metadata$genotype.ch1)
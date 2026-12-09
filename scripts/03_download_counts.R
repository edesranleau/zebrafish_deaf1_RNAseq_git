# identify sample IDs and download links
deaf1_6dpf_metadata[, c("title", "genotype.ch1","supplementary_file_1")]

# verify working directory (in ../zebrafish_deaf1_RNAseq)
get(wd)
# verify output folder exists
dir.exists("data_raw")

# test downloading one file
# get URL for first file
url1 <- deaf1_6dpf_metadata$supplementary_file_1[1]
# change FTP for HTTPS
url1 <- sub("^ftp://", "https://", url)
# create destination file
filename1 <- basename(url1)
# download into data_raw file
download.file(url1, destfile = file.path("data_raw", filename1), mode = "wb")

# inspect file
test_counts <- read.delim(gzfile(file.path("data_raw", filename1)), header = FALSE)
head(test_counts)
dim(test_counts)
anyDuplicated(test_counts$V1) # make sure all gene IDs unique
sum(test_counts$V2 == 0) # how many genes have zero counts
summary(test_counts$V2) # check range of counts

# test second sample
url2 <- deaf1_6dpf_metadata$supplementary_file_1[2]
url2 <- sub("^ftp://", "https://", url2)
filename2 <- basename(url2)
download.file(url2, destfile = file.path("data_raw", filename2), mode = "wb")
test_counts2 <- read.delim(gzfile(file.path("data_raw", filename2)), header = FALSE)

# make sure second file has same structure
dim(test_counts2)
identical(test_counts$V1, test_counts2$V1)

# get data from all 9 samples
count_urls <- deaf1_6dpf_metadata$supplementary_file_1
count_urls <- sub("^ftp://", "https://", count_urls)
count_filenames <- basename(count_urls)

# download files to data_raw if they aren't already
for (i in seq_along(count_urls)) {
  destfile <- file.path("data_raw", count_filenames[i])
  if (!file.exists(destfile)) {download.file(count_urls[i], destfile = destfile, mode = "wb")}
  }

# combine counts from all 9 samples
counts_combined <- cbind(count_tables[[1]]$V2, count_tables[[2]]$V2, count_tables[[3]]$V2,
  count_tables[[4]]$V2, count_tables[[5]]$V2, count_tables[[6]]$V2, count_tables[[7]]$V2,
  count_tables[[8]]$V2, count_tables[[9]]$V2)

rownames(counts_combined) <- count_tables[[1]]$V1 # add gene ID as row name

# save file to data_processed
saveRDS(counts_combined, file = "data_processed/deaf1_6dpf_counts_combined.rds")
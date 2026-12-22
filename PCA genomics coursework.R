# clear your global environment
#rm(list=ls())

# set the directory you want to work in
# Ensure you have moved the plink output from HPC to working directory
#setwd("XXX")
# i set the working directory manually.
# Load tidyverse package - collection of packages designed for data science
### See https://speciationgenomics.github.io/pca/ for further information
library(tidyverse)
library(tibble)

# Read in data
# Use a combination of functions
pca <- read_table("stick.eigenvec", col_names = FALSE)
eigenval <- scan("stick.eigenval")

# Some cleaning up is needed first
# Remove nuisance column
pca <- pca[,-1]
# set names
names(pca)[1] <- "ind"
names(pca)[2:ncol(pca)] <- paste0("PC", 1:(ncol(pca)-1))
## Edit the species names and populations
head(pca$ind)

# The Individual names include the original path at the moment, get rid of this first
# you will have to edit the path below to match that in your file if it is different
#pca$ind <- gsub("/share/snailomics/raw/stick/bam/", "", pca$ind)
#pca$ind <- gsub("\\.rmd\\.bam$", "", pca$ind)
pca$ind <- gsub("/gpfs01/home/mbxis2/coursework_genomics/bam/", "", pca$ind)
pca$ind <- gsub("\\.rmd\\.bam$", "", pca$ind)
head(pca$ind)
# Create a vector for species (spp), fill with NA initially
spp <- rep(NA, length(pca$ind))

# Assign species names based on patterns
spp[grep("Cist", pca$ind)] <- "cist"
spp[grep("Obse", pca$ind)] <- "obse"
spp[grep("Obsm", pca$ind)] <- "obsm"
spp[grep("Scad", pca$ind)] <- "scad"

# Create a vector for locations (loc)
loc <- rep(NA, length(pca$ind))
loc[grep("Cist", pca$ind)] <- "lochcist"
loc[grep("Obs", pca$ind)] <- "lochobs"
loc[grep("Scad", pca$ind)] <- "lochscad"
print(loc)

# Combine species and location into one label
spp_loc <- paste0(spp, "_", loc)
print(spp_loc)

# Remake dataframe, using as.tibble for easy summaries
pca <- as_tibble(data.frame(pca, spp, loc, spp_loc))

########################
# Plotting the data

# Convert to percentage variance explained
pve <- data.frame(PC = 1:20, pve = eigenval/sum(eigenval)*100)

# Make bar plot
# i gave the histogram colour and got rid of background lines.
#a <- ggplot(pve, aes(PC, pve)) + geom_bar(stat = "identity") + geom_histogram(colour = "grey20", fill = "darkorange") 
a <- ggplot(pve, aes(PC, pve)) + geom_bar(stat = "identity", colour = "grey20", fill = "darkorange") 
#a + ylab("Percentage variance explained") + theme_light()
a + ylab("Percentage variance explained") + theme_classic()
# Calculate the cumulative sum of the percentage variance explained
cumsum(pve$pve) # first three pc shows 31.07% of variation.

# Plot the PCA
# feel free to edit this code to make the plots your own!
# I edited the theme to make it classic then did PC plots of PC1 vs P3 and PC4 as these were just before the elbow of PC5.
# Also edited axis key labels to make it more clear. SPP = group rather than species as all the fish are the same species name.
b <- ggplot(pca, aes(PC1, PC2, col = spp, shape = loc)) + geom_point(size = 3)
b <- b + scale_colour_manual(values = c("grey20", "purple", "orange", "blue"))
#b <- b + coord_equal() + theme_light()
b <- b + coord_equal() + theme_classic()
b + xlab(paste0("PC1 (", signif(pve$pve[1], 3), "%)")) + ylab(paste0("PC2 (", signif(pve$pve[2], 3), "%)")) + labs(colour = "Group", shape = "Sample Origin")

round(pve$pve, 2) # looking where elbow is.

b <- ggplot(pca, aes(PC1, PC3, col = spp, shape = loc)) + geom_point(size = 3)
b <- b + scale_colour_manual(values = c("grey20", "purple", "orange", "blue"))
b <- b + coord_equal() + theme_classic()
#b + xlab(paste0("PC1 (", signif(pve$pve[1], 3), "%)")) + ylab(paste0("PC3 (", signif(pve$pve[2], 3), "%)"))
b + xlab(paste0("PC1 (", signif(pve$pve[1], 3), "%)")) + ylab(paste0("PC3 (", signif(pve$pve[3], 3), "%)")) + labs(colour = "Group", shape = "Sample Origin")

b <- ggplot(pca, aes(PC1, PC4, col = spp, shape = loc)) + geom_point(size = 3)
b <- b + scale_colour_manual(values = c("grey20", "purple", "orange", "blue"))
#b <- b + coord_equal() + theme_light()
b <- b + coord_equal() + theme_classic()
#b + xlab(paste0("PC1 (", signif(pve$pve[1], 3), "%)")) + ylab(paste0("PC4 (", signif(pve$pve[2], 3), "%)"))
b + xlab(paste0("PC1 (", signif(pve$pve[1], 3), "%)")) + ylab(paste0("PC4 (", signif(pve$pve[4], 3), "%)")) + labs(colour = "Group", shape = "Sample Origin")
# edited the base code to pull the PC3 and PO4 values from the table.
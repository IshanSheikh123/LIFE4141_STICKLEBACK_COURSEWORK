# clear your global environment
#rm(list=ls())

# set your working directory (replace XXX with the directory you want to work in)
# Ensure you have copied the vcftools fst output from the HPC to your working directory on your laptop
#setwd("XXX")
#setwd("C:/Users//Desktop/LIFE4141")
#getwd()
#list.files()
# set the name of your Fst output file (replace with your own file name)
FST_FILE <- "Obse_Obsm.windowed.weir.fst"

# Load libraries
library(ggplot2)
library(dplyr)

# Import the data (assuming tab-delimited file with header)
fst_data <- read.table(FST_FILE, header = TRUE)
head(fst_data)
nrow(fst_data)
unique(fst_data$CHROM)
# Filter for chromosome chrI
# Just plot chrI
chrI_data <- fst_data %>% filter(CHROM == "chrI")

# Basic plot: position vs mean Fst
# feel free to extend this plotting code as you like and try different chromosomes etc
ggplot(chrI_data, aes(x = BIN_START, y = MEAN_FST)) +
  geom_point(alpha = 0.6, color = "steelblue") +
  labs(title = "Fst across chrI",
       x = "Position",
       y = "Mean Fst") +
  theme_minimal()
#getwd()

#?scales
ggplot(fst_data, aes(x = BIN_START, y = MEAN_FST)) +
  geom_point(alpha = 0.6, color = "steelblue") +
  facet_wrap(~ CHROM, nrow = 1)+
  labs(title = "Fst across chromosomes",
       x = "Position",
       y = "Mean Fst") +
  theme_classic()


# learnt quantile on stackoverflow then adapted it to my data
n <- 1
#fst_data[fst_data$MEAN_FST > quantile(fst_data$MEAN_FST, prob = 1 - n/100)]
outliers <- fst_data[fst_data$MEAN_FST > quantile(fst_data$MEAN_FST, prob = 1 - n/100), ]
write.csv (outliers, "top1stickleback.csv", row.names = FALSE)
nrow(outliers)
min(outliers$MEAN_FST)



#FST_FILE2 <- "Obse_scad.windowed.weir.fst"
FST_FILE2 <- "obse_scad.windowed.weir.fst"


# Import the data (assuming tab-delimited file with header)
fst_data2 <- read.table(FST_FILE2, header = TRUE)
head(fst_data2)
nrow(fst_data2)
unique(fst_data2$CHROM)
# Filter for chromosome chrI
# Just plot chrI
chrI_data2 <- fst_data2 %>% filter(CHROM == "chrI")

# Basic plot: position vs mean Fst
# feel free to extend this plotting code as you like and try different chromosomes etc
ggplot(chrI_data2, aes(x = BIN_START, y = MEAN_FST)) +
  geom_point(alpha = 0.6, color = "steelblue") +
  labs(title = "Fst across chrI",
       x = "Position",
       y = "Mean Fst") +
  theme_minimal()
#getwd()

#?scales
ggplot(fst_data2, aes(x = BIN_START, y = MEAN_FST)) +
  geom_point(alpha = 0.6, color = "steelblue") +
  facet_wrap(~ CHROM, nrow = 1)+
  labs(title = "Fst across chromosomes",
       x = "Position",
       y = "Mean Fst") +
  theme_classic()


# learnt quantile on stackoverflow then adapted it to my data
n <- 1
#fst_data[fst_data$MEAN_FST > quantile(fst_data$MEAN_FST, prob = 1 - n/100)]
outliers2 <- fst_data2[fst_data2$MEAN_FST > quantile(fst_data2$MEAN_FST, prob = 1 - n/100), ]
write.csv (outliers2, "top1_obse_vs_scad.csv", row.names = FALSE)
nrow(outliers2)
min(outliers2$MEAN_FST)


FST_FILE3 <- "obsm_scad.windowed.weir.fst"
fst_data3 <- read.table(FST_FILE3, header = TRUE)
head(fst_data3)
nrow(fst_data3)
unique(fst_data3$CHROM)
# Filter for chromosome chrI
# Just plot chrI
chrI_data3 <- fst_data3 %>% filter(CHROM == "chrI")

# Basic plot: position vs mean Fst
# feel free to extend this plotting code as you like and try different chromosomes etc
ggplot(chrI_data3, aes(x = BIN_START, y = MEAN_FST)) +
  geom_point(alpha = 0.6, color = "steelblue") +
  labs(title = "Fst across chrI",
       x = "Position",
       y = "Mean Fst") +
  theme_minimal()
#getwd()

#?scales
ggplot(fst_data3, aes(x = BIN_START, y = MEAN_FST)) +
  geom_point(alpha = 0.6, color = "steelblue") +
  facet_wrap(~ CHROM, nrow = 1)+
  labs(title = "Fst across chromosomes",
       x = "Position",
       y = "Mean Fst") +
  theme_classic()


# learnt quantile on stackoverflow then adapted it to my data
n <- 1
#fst_data[fst_data$MEAN_FST > quantile(fst_data$MEAN_FST, prob = 1 - n/100)]
outliers3 <- fst_data3[fst_data3$MEAN_FST > quantile(fst_data2$MEAN_FST, prob = 1 - n/100), ]
write.csv (outliers3, "top1_obsm_vs_scad.csv", row.names = FALSE)
nrow(outliers3)
min(outliers3$MEAN_FST)

# I repeated this for all 3 datasets to show comparison of the 3 diverging population of fish
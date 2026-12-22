#reference_genome <- read.csv("stickleback_V5_assembly.fa.fai") # not seperate by commas. found on stackoverflow
reference_genome <- read.table("stickleback_V5_assembly.fa.fai")
head(reference_genome)
nrow(reference_genome) # 24
sum(reference_genome$V2) # 472186657 = 472mb roughly

R.version.string
packageVersion("ggplot2")
citation()
citation("ggplot2")

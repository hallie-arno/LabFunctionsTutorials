
## Edited 25 March
library(data.table)
library(ggplot2)

prepData <- function(df, chrom = "CHROM", POS = "POS") {
  myfile <- as.data.table(df)
  
  #To be able to take multiple column names
  setnames(myfile, chrom, "chrom")
  setnames(myfile, POS, "POS")
  
  setorder(myfile, chrom, POS)
  
  #Make position numeric
  myfile[, POS := as.numeric(POS)]
  
  #This determines the max bp for each chromosome 
  data_cumu <- myfile[,.(maxBP=max(POS)),.(chrom)];
  
  #This makes a dt with chr and BP to add for each
  setDT(data_cumu)[, cum_sum := shift(cumsum(as.numeric(maxBP)), fill = 0)] 
  
  #Merge and add BP from above
  new <- merge(myfile, data_cumu,  by = "chrom")
  
  new[, BP := POS + cum_sum]
  
  
  #Bind together and remove unnecessary rows
  return(new[, c("maxBP", "cum_sum") := NULL])
  
  
}

makeMP <- function(preppedData, y = "BETA", chrom = "chrom", chromColours = c("steelblue", "gray40"), randomSubsample = NA, topY = NA) {
  
  ## Make into a data.table
  preppedData2 <- data.table(preppedData)

  
  ## Make new columns named "chrom" and "y" based on imputs
  if (chrom == "chrom") {
  } else {
  preppedData2[, chrom := preppedData[[chrom]]]
  }
  if (y == "y") {
  } else {
  preppedData2[, y := preppedData[[y]]]
  }
  
  ## Order by BP (shoule be done if coming from PLINK)
  setorder(preppedData2, BP)
  
#Still working on this part. It should allow users to randomly subsample the lower X% of the points to save on rendering time. 
  if (!is.na(randomSubsample)) {
    
    topYdf <- preppedData2[1:round(topY*nrow(preppedData2)),]
  
    randomSNPs <- random5K <- sample_n(preppedData2, randomSubsample)
  
    data <- rbind(randomSNPs, topYdf) 
    } else {
    
    data <- preppedData2
    
    }
  
  ## Calculate center of each chrom to place label marker
  center <- data[,.(center=mean(BP)),.(chrom)]; 
  

  #Make Mahattan plot
  mp <-  ggplot() + 
    geom_point(data = data, aes(x = BP, y = y, colour = as.factor(chrom)),  alpha = 0.9, size = 2) +
    theme_bw() + 
    scale_x_continuous(
      label = center$chrom,
      breaks = center$center) +
    scale_colour_manual(values = rep(
      chromColours,
      unique(length(data$chrom))
    )) +  
    theme(
      legend.position = "none",
      panel.grid.minor = element_blank(),
      axis.text.x = element_text(angle = 60, size = 8, vjust = 0.5) 
    ) +
    labs(x = "Position", y = y) 
  
  
  
  return(mp)
  

}







#This script takes a downloaded bioclim .tif, crops it, and extracts values for each lat/lon point
#Requires bioclim data to be downloaded in a directory locally

library(tidyverse)
library(raster)

### Helper functions ###

## Standard euclidean distance function
euclidDist <- function(x1, x2, y1, y2) {
  csq <- (x1 - x2)^2 + (y1-y2)^2
  dist <- sqrt(csq)
  return(dist)
}

## Function to find closest point in layer from a given river/ sampled point
# I don't use this function on its own, it is applied recursively in the next function
#Find closest returns the closest point from the bioclim layer the given sample point (almost always overlapping)
findClosest <- function(samplePtx, samplePty, x, y, val) {
  df <- data.frame(cbind(x, y, val))
  
  smallDf <- df %>%
    # Filter coarsely to speed up the process
    # Could improve to filter a circle radius but in this case it doesn't matter
    filter(y < samplePty + 1 & y > samplePty - 1) %>%
    filter(x < samplePtx + 1 & x > samplePtx - 1) %>%
    rowwise() %>%
    # Get euclidean distance from sample pt to each pt in raster
    mutate(dist = euclidDist(samplePtx, x, samplePty, y)) %>%
    # Sort lowest first
    arrange(dist)
  # Extract data from first (shortest) distance
  
  varToExtract <- smallDf[1,3]
  return(varToExtract)
  
}

###########
### Function to extract data from bioclim: 

##Extracts data from worldclim at each sample point (as a dataframe, where Longitude is labelled "Lon" and Latitude is "Lat)
##If you just want a function to return all bioclim data in the extent, just change the return(samplePoints) line to return(df)
## NOTE: This may only work in the northern hemisphere

getLayerData <- function(layerName, filepath, samplePointsDf) {
  # Read from hard drive method -- can also download directly from sdmpredictors
  r <- raster(paste0(filepath,layerName, ".tif"))
  
  #Crop to extent for speed
  e <- as(extent((min(samplePointsDf$Lon)-2), (max(samplePointsDf$Lon)+2),  (min(samplePointsDf$Lat)-2), (max(samplePointsDf$Lat))+2), 'SpatialPolygons')
  crs(e) <- "+proj=longlat +datum=WGS84 +no_defs"
  rc <- crop(r, e)
  
  # Convert cropped raster to dataframe
  m <- as.data.frame(rc,xy=TRUE); coordinates(m)=~x+y
  df <- na.omit(as.data.frame(m))

  samplePoints <- samplePointsDf %>%
    rowwise() %>%
    mutate({{layerName}} := findClosest(samplePtx = Lon, samplePty = Lat, x = df$x, y = df$y, val = df[,3])) %>%
    unnest() 
  
  
  return(samplePoints)
  
  
}

## If you want data for an entire extent: 
getLayerDataForArea <- function(layerName, west, east, south, north, filepath) {
  # Read from hard drive method -- can also download directly from sdmpredictors
  r <- raster(paste0(filepath,layerName, ".tif"))
  
  #Crop to extent
  e <- as(extent(west, east,  south, north), 'SpatialPolygons')
  crs(e) <- "+proj=longlat +datum=WGS84 +no_defs"
  rc <- crop(r, e)
  
  # Convert cropped raster to dataframe
  m <- as.data.frame(rc,xy=TRUE); coordinates(m)=~x+y
  df <- na.omit(as.data.frame(m))
  
  
  return(df)
  
  
}

##### Example

## for bio 5 for three made up sample points: 
Lat <- c(47.5, 50, 48)
Lon <- c(-52, -53, -52.5)
#-80,-50,  42,  60,
exampleSamplePoints <- as.data.frame(cbind(Lat, Lon))

bio5 <- getLayerData("wc2.1_5m_bio_5", "~/Desktop/Projects/220K/SalmonClimateAqaculture/Metadata/", exampleSamplePoints)





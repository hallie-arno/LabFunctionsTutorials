# Manhattan Plot Tutorial
Hallie Arno

This is the my first crack at documeting these manhattan plot functions.
Hopefully they might be useful to others as well. If you run into any
errors or have suggestions for improvement please let me know! It would
be great to eventually turn these into an R package or something more
shareable.

The code can be loaded using source() :

``` r
library(tidyverse)
source("manhattanPlots.R")
```

First, I will make an example dataset using PLINK. For this example,
let’s look at a genome wide association scan for CTMax in brown trout.
The PLINK command looks like this:

plink2: *specify plink 1 or 2 (the versions are fairly different)*  
–allow-extra-chr: *necessary for non-human data (23 chroms)*  
–chr-set 40: *specify number of chroms (this would be 29 for Atlantic
salmon)*  
–bfile: *location of your bed/bim/fam files, do not add a file
extension*  
–glm allow-no-covars: *standard GWAS command*  
–pheno: *phenotype file, set up as FID, IID, Phenotype, Covariates*  
–pheno-name: *Which covariate to use as the phenotype if multiple in
file*  
–pfilter: *Only keeps SNPs below this p value, I set this to keep file
sizes manageable*  
–out: *output file location and name*.

``` r
system("/opt/miniconda3/bin/plink2 --allow-extra-chr --chr-set 40 --bfile ManhattanPlotsFiles/data/troutCtMax --glm allow-no-covars --pheno ManhattanPlotsFiles/data/troutCtMaxPheno.tsv --pheno-name Temp_C --pfilter 0.001 --out ManhattanPlotsFiles/data/troutCTMax", intern = TRUE)
```

     [1] "PLINK v2.00a5.10 64-bit (5 Jan 2024)           www.cog-genomics.org/plink/2.0/"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
     [2] "(C) 2005-2024 Shaun Purcell, Christopher Chang   GNU General Public License v3"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
     [3] "Logging to ManhattanPlotsFiles/data/troutCTMax.log."                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
     [4] "Options in effect:"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        
     [5] "  --allow-extra-chr"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
     [6] "  --bfile ManhattanPlotsFiles/data/troutCtMax"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
     [7] "  --chr-set 40"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
     [8] "  --glm allow-no-covars"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   
     [9] "  --out ManhattanPlotsFiles/data/troutCTMax"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
    [10] "  --pfilter 0.001"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         
    [11] "  --pheno ManhattanPlotsFiles/data/troutCtMaxPheno.tsv"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
    [12] "  --pheno-name Temp_C"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     
    [13] ""                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
    [14] "Start time: Fri May  8 16:50:52 2026"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
    [15] "65536 MiB RAM detected; reserving 32768 MiB for main workspace."                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           
    [16] "Using up to 16 threads (change this with --threads)."                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
    [17] "104 samples (0 females, 0 males, 104 ambiguous; 104 founders) loaded from"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
    [18] "ManhattanPlotsFiles/data/troutCtMax.fam."                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  
    [19] "9469032 variants loaded from ManhattanPlotsFiles/data/troutCtMax.bim."                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     
    [20] "1 quantitative phenotype loaded (103 values)."                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
    [21] "Calculating allele frequencies... 0%\b\b1%\b\b2%\b\b3%\b\b4%\b\b5%\b\b6%\b\b7%\b\b8%\b\b9%\b\b10%\b\b\b11%\b\b\b12%\b\b\b13%\b\b\b14%\b\b\b15%\b\b\b16%\b\b\b17%\b\b\b18%\b\b\b19%\b\b\b20%\b\b\b21%\b\b\b22%\b\b\b23%\b\b\b24%\b\b\b25%\b\b\b26%\b\b\b27%\b\b\b28%\b\b\b29%\b\b\b30%\b\b\b31%\b\b\b32%\b\b\b33%\b\b\b34%\b\b\b35%\b\b\b36%\b\b\b37%\b\b\b38%\b\b\b39%\b\b\b40%\b\b\b41%\b\b\b42%\b\b\b43%\b\b\b44%\b\b\b45%\b\b\b46%\b\b\b47%\b\b\b48%\b\b\b49%\b\b\b50%\b\b\b51%\b\b\b52%\b\b\b53%\b\b\b54%\b\b\b55%\b\b\b56%\b\b\b57%\b\b\b58%\b\b\b59%\b\b\b60%\b\b\b61%\b\b\b62%\b\b\b63%\b\b\b64%\b\b\b65%\b\b\b66%\b\b\b67%\b\b\b68%\b\b\b69%\b\b\b70%\b\b\b71%\b\b\b72%\b\b\b73%\b\b\b74%\b\b\b75%\b\b\b76%\b\b\b77%\b\b\b78%\b\b\b79%\b\b\b80%\b\b\b81%\b\b\b82%\b\b\b83%\b\b\b84%\b\b\b85%\b\b\b86%\b\b\b87%\b\b\b88%\b\b\b89%\b\b\b90%\b\b\b91%\b\b\b92%\b\b\b93%\b\b\b94%\b\b\b95%\b\b\b96%\b\b\b97%\b\b\b98%\b\b\b99%\b\b\bdone."             
    [22] "--glm linear regression on phenotype 'Temp_C': 0%\b\b1%\b\b2%\b\b3%\b\b4%\b\b5%\b\b6%\b\b7%\b\b8%\b\b9%\b\b10%\b\b\b11%\b\b\b12%\b\b\b13%\b\b\b14%\b\b\b15%\b\b\b16%\b\b\b17%\b\b\b18%\b\b\b19%\b\b\b20%\b\b\b21%\b\b\b22%\b\b\b23%\b\b\b24%\b\b\b25%\b\b\b26%\b\b\b27%\b\b\b28%\b\b\b29%\b\b\b30%\b\b\b31%\b\b\b32%\b\b\b33%\b\b\b34%\b\b\b35%\b\b\b36%\b\b\b37%\b\b\b38%\b\b\b39%\b\b\b40%\b\b\b41%\b\b\b42%\b\b\b43%\b\b\b44%\b\b\b45%\b\b\b46%\b\b\b47%\b\b\b48%\b\b\b49%\b\b\b50%\b\b\b51%\b\b\b52%\b\b\b53%\b\b\b54%\b\b\b55%\b\b\b56%\b\b\b57%\b\b\b58%\b\b\b59%\b\b\b60%\b\b\b61%\b\b\b62%\b\b\b63%\b\b\b64%\b\b\b65%\b\b\b66%\b\b\b67%\b\b\b68%\b\b\b69%\b\b\b70%\b\b\b71%\b\b\b72%\b\b\b73%\b\b\b74%\b\b\b75%\b\b\b76%\b\b\b77%\b\b\b78%\b\b\b79%\b\b\b80%\b\b\b81%\b\b\b82%\b\b\b83%\b\b\b84%\b\b\b85%\b\b\b86%\b\b\b87%\b\b\b88%\b\b\b89%\b\b\b90%\b\b\b91%\b\b\b92%\b\b\b93%\b\b\b94%\b\b\b95%\b\b\b96%\b\b\b97%\b\b\b98%\b\b\b99%\b\b\bdone."
    [23] "Results written to ManhattanPlotsFiles/data/troutCTMax.Temp_C.glm.linear ."                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
    [24] "End time: Fri May  8 16:50:55 2026"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        

Then read in the output from plink:

``` r
gwas <- fread("ManhattanPlotsFiles/data/troutCTMax.Temp_C.glm.linear")
head(gwas)
```

       #CHROM     POS        ID    REF    ALT PROVISIONAL_REF?     A1 OMITTED
        <int>   <int>    <char> <char> <char>           <char> <char>  <char>
    1:      1  974795  1_974795      G      A                Y      A       G
    2:      1 1075351 1_1075351      C      T                Y      T       C
    3:      1 1693518 1_1693518      C      T                Y      T       C
    4:      1 2397513 1_2397513      C      T                Y      T       C
    5:      1 3027645 1_3027645      C      G                Y      G       C
    6:      1 3570262 1_3570262      G      T                Y      T       G
         A1_FREQ   TEST OBS_CT     BETA        SE  T_STAT           P ERRCODE
           <num> <char>  <int>    <num>     <num>   <num>       <num>  <char>
    1: 0.0533981    ADD    103 0.515152 0.1492720 3.45109 8.16443e-04       .
    2: 0.0679612    ADD    103 0.542536 0.1315950 4.12276 7.69009e-05       .
    3: 0.1262140    ADD    103 0.360861 0.1063130 3.39434 9.84205e-04       .
    4: 0.3398060    ADD    103 0.251041 0.0736883 3.40679 9.44831e-04       .
    5: 0.2475730    ADD    103 0.372193 0.0901884 4.12684 7.57455e-05       .
    6: 0.0582524    ADD    103 0.535104 0.1423020 3.76035 2.84558e-04       .

plink file outputs are explained in more depth
[here](https://www.cog-genomics.org/plink/2.0/output).

### Prepare Data

The first step for the manhattan plot is to use the prepData() function.
This function calculates the cumulative sum of base pairs for every
chromosome so that they appear in order. The function requires the
dataframe, the column used for chromosome, and the column used for
position. It returns the dataframe with a new column, BP (base pair).

``` r
preppedGWAS <- prepData(df = gwas, chrom = "#CHROM", POS = "POS")
head(preppedGWAS)
```

    Key: <chrom>
       chrom     POS        ID    REF    ALT PROVISIONAL_REF?     A1 OMITTED
       <int>   <num>    <char> <char> <char>           <char> <char>  <char>
    1:     1  974795  1_974795      G      A                Y      A       G
    2:     1 1075351 1_1075351      C      T                Y      T       C
    3:     1 1693518 1_1693518      C      T                Y      T       C
    4:     1 2397513 1_2397513      C      T                Y      T       C
    5:     1 3027645 1_3027645      C      G                Y      G       C
    6:     1 3570262 1_3570262      G      T                Y      T       G
         A1_FREQ   TEST OBS_CT     BETA        SE  T_STAT           P ERRCODE
           <num> <char>  <int>    <num>     <num>   <num>       <num>  <char>
    1: 0.0533981    ADD    103 0.515152 0.1492720 3.45109 8.16443e-04       .
    2: 0.0679612    ADD    103 0.542536 0.1315950 4.12276 7.69009e-05       .
    3: 0.1262140    ADD    103 0.360861 0.1063130 3.39434 9.84205e-04       .
    4: 0.3398060    ADD    103 0.251041 0.0736883 3.40679 9.44831e-04       .
    5: 0.2475730    ADD    103 0.372193 0.0901884 4.12684 7.57455e-05       .
    6: 0.0582524    ADD    103 0.535104 0.1423020 3.76035 2.84558e-04       .
            BP
         <num>
    1:  974795
    2: 1075351
    3: 1693518
    4: 2397513
    5: 3027645
    6: 3570262

### Making Plots

Once the data has been prepped, we can use the makeMP() function. This
requires the dataframe and the Y-axis name. For now, we can plot BETA,
the effect size:

``` r
makeMP(preppedGWAS, y = "BETA")
```

![](ManhattanPlotTutorial_files/figure-commonmark/unnamed-chunk-5-1.png)

We can easily plot p-values, but need to make a calculated column first
to take the negative log. One easy way to do this is by using a pipe.
Note that this does not store the plot or calculated column as an
object.

``` r
preppedGWAS %>% #Our original dataframe
  mutate(`-log(P)` = -log(P))  %>%  #The pipe means the first argument in the new function (dataframe) will be the previous object (preppedGWAS)
  makeMP(y = "-log(P)", chrom = "chrom") #Again, the first argument (df) is getting piped in
```

![](ManhattanPlotTutorial_files/figure-commonmark/unnamed-chunk-6-1.png)

### Customizing Plots

Let’s say we want to highlight all of the points that contribute highly
negatively to CTMax (where effect size, BETA, is highly negative). One
way we can do that is by making the negative BETA values their own
dataset and plotting them on top of the rest of the points. I chose -0.5
as the cutoff, somewhat arbitrarily.

``` r
# Use filter to get negative BETA values

negativeSNPs <- preppedGWAS %>% 
  filter(BETA < -0.5) %>% 
  mutate(`-log(P)` = -log(P))
```

Then we can make the same plot as above, but add a geom_point() layer
using the negative SNPs dataframe we just made. Because we don’t
actually want the colours to switch, we can just set a colour argument
inside geom_point(). We can also add labels using the usual ggplot
syntax:

``` r
preppedGWAS_pvals <- preppedGWAS %>% 
  mutate(`-log(P)` = -log(P)) 
  
makeMP(preppedGWAS_pvals, y = "-log(P)") +
  geom_point(data = negativeSNPs, aes(x = BP, y = `-log(P)`), colour = "firebrick", size = 2.1) + 
  labs(x = "Chromosome", title = "CTMax SNPs")
```

![](ManhattanPlotTutorial_files/figure-commonmark/unnamed-chunk-8-1.png)

Colours can be changed to make the red points stand out more, and a
horizontal significance line added:

``` r
makeMP(preppedGWAS_pvals, y = "-log(P)", chromColours = c("lightskyblue", "gray80")) +
  geom_point(data = negativeSNPs, aes(x = BP, y = `-log(P)`), colour = "firebrick", size = 2.1) + 
  geom_hline(yintercept = -log(0.000001), colour = "navy")
```

![](ManhattanPlotTutorial_files/figure-commonmark/unnamed-chunk-9-1.png)

A similar workflow could be used to highlight genes, including adding
geom_text() or geom_label() elements.

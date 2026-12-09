################################################################################
### Load MBSF denominator files for Part D analyses
################################################################################

#------------------------------------------------------------------------------#

# NEW: IT IS CRITICAL TO DEFINE AN APPROPRIATE STUDY POPULATION AND RESTRICT 
# HEALTH DATA TO THAT POPULATION. (See README for details.)

#------------------------------------------------------------------------------#

# Load libraries
library(arrow)
library(data.table)
library(tidyverse)

# Path to NSAPH lab folder (do not share or paste outside of ReD!)
# The actual secure path can be found in the ReD user documentation
lab_share <- "/path/to/lab_share/"


#---------------------- Load individual-level denominator ---------------------#

# These files contain beneficiary characteristics (age, sex, etc.).

# Load denominator
# Only 2016-2018 is available for Part D data
denom <- rbindlist(lapply(2016:2018, function(year) {
  
  cat(year, "\n")
  
  ds <- open_dataset(paste0(lab_share, "data/lego/health/denom__mbsf/V2/v1/denom_", year, ".parquet")) %>%
    
    #--- 1. Restrict to the 20% sample
    filter(sample_20pct_ind == 1) %>%
    
    #--- 2. Further restrict to Part D enrollees
    # Not everyone in our 20% sample was enrolled in Part D. 
    filter(partd == 1) %>%

    #--- 3. Filter to appropriate study population by commenting/uncommenting below
    filter(ffs65plus_ind == 1) %>%  
    #filter(ffs_ind == 1) %>%  
    #filter(age_65plus_ind == 1) %>%  
    #filter(disabled_ind == 1) %>%  
    
    # Select desired columns (see lego catalog for all options)
    select(c("bene_id", "year", "zcta", "state", "sex", 
             "race", "age_dob", "dual", "yod")) %>%
    
    head(1000) %>% # first 1000 rows only for this example
    
    collect()
  
  ds
})
)

#--------------------- Optional study-specific filtering ----------------------#

# Remove people with unknown race or sex
denom <- denom[sex != 0 & race != 0]

# Remove people outside the contiguous US by FIPS code
# (since many exposures are not available for Alaska, Hawaii, and Puerto Rico)
denom <- denom[!state %in% c("02", "15", "72")]


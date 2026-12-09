################################################################################
### Load MBSF denominator files (aggregated counts)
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


#------------------------- Load denominator counts ----------------------------#

# These files contain the number of people who were enrolled and the number of 
# people who died each day/year in each ZCTA/county for each study population.

# Load yearly county-level denominator counts
denom_counts <- rbindlist(lapply(2012:2014, function(year) {
  
  cat(year, "\n")
  
  ds <- open_dataset(paste0(lab_share, "data/lego/health/denom__mbsf/V2/v1/county_yearly/counts_", year, ".parquet")) %>%
    
    #--- Choose the appropriate columns for your study population by commenting/uncommenting below 
    # (see lego catalog for all options)
    select(c("county", "state", "year", "n_bene__ffs65plus", "n_death__ffs65plus")) %>%
    #select(c("county", "state", "year", "n_bene__ffs", "n_death__ffs")) %>%
    #select(c("county", "state", "year", "n_bene__65plus", "n_death__65plus")) %>%
    #select(c("county", "state", "year", "n_bene__disabled", "n_death__disabled")) %>%
    #select(c("county", "state", "year", "n_bene__total", "n_death__total")) %>%
    
    collect()
  
  ds
})
)

#------------------------- Load denominator covariates ------------------------#

# These files contain aggregated beneficiary characteristics (age, sex, etc.) in 
# each ZCTA/county each day/year for each study population.

# Load yearly county-level denominator covariates
denom_covars <- rbindlist(lapply(2012:2014, function(year) {
  
  cat(year, "\n")
  
  ds <- open_dataset(paste0(lab_share, "data/lego/health/denom__mbsf/V2/v1/county_yearly/denom_covars_", year, ".parquet")) %>%
    
    #--- Filter to appropriate study population by commenting/uncommenting below
    filter(population == "ffs65plus") %>%  
    #filter(population == "ffs") %>%  
    #filter(population == "65plus") %>%  
    #filter(population == "disabled") %>%  
    #filter(population == "total") %>%  
    
    # Select desired columns (see lego catalog for all options)
    select(c("county", "year", "male_pct", "mean_age", 
             "race_white_pct", "dual_pct")) %>%
    
    collect()
  
  ds
})
)

#----------- Merge denominator counts & denominator covariates ----------------#

denom_counts_covars <- merge(denom_counts, denom_covars, 
                             by = c("county", "year"))


#--------------------- Optional study-specific filtering ---------------------#

# Remove people outside the contiguous US by FIPS code
# (since many exposures are not available for Alaska, Hawaii, and Puerto Rico)
denom_counts_covars <- denom_counts_covars[!state %in% c("02", "15", "72")]


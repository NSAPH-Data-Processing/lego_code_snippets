################################################################################
### Load MedPAR admissions files (aggregated counts)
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


#--------------------------- Load admission counts ----------------------------#

# These files contain admission counts for each ZCTA/county each day/year for
# each study population. They include *ALL* admissions among
# people in FFS and *SOME* admissions among people in Medicare Advantage.

# How can one identify cause-specific admissions, e.g., diabetes-related admissions?
#    1) Use predefined admissions (shown here)
#    2) Define cause-specific admissions yourself using diagnosis codes
#    3) Ask the data team to create a new predefined admissions folder

# Load yearly county-level diabetes-related admission counts 
hosp_counts <- rbindlist(lapply(2012:2014, function(year) {
  
  cat(year, "\n")
  
  ds <- open_dataset(paste0(lab_share, "data/lego/health/predefined_admissions__medpar/V2/v1/diabetes/county_yearly/counts_icdset2_dx1_all_", year, ".parquet")) %>%
    
    #--- Choose the appropriate columns for your study population by commenting/uncommenting below
    select(c("county", "year", "n_admissions_diabetes__ffs65plus")) %>%
    # select(c("county", "year", "n_admissions_diabetes__ffs")) %>%
    # select(c("county", "year", "n_admissions_diabetes__65plus")) %>%
    # select(c("county", "year", "n_admissions_diabetes__disabled")) %>%
    # select(c("county", "year", "n_admissions_diabetes__total")) %>%
    
    collect()
  
  ds
})
)


################################################################################
### Load MedPAR admissions files (individual-level)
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


#----------------------- Load individual-level admissions ---------------------#

# These files contain hospital admissions. They include *ALL* admissions among
# people in FFS and *SOME* admissions among people in Medicare Advantage.

# How can I identify cause-specific admissions, e.g., diabetes-related admissions?
#    1) Use predefined admissions
#    2) Define admissions yourself using the diagnosis codes
#    3) Ask the data team to help you identify a new hospitalization outcome

# Load diabetes-related admissions 
hosp <- rbindlist(lapply(2012:2014, function(year) {
  
  cat(year, "\n")
  
  ds <- open_dataset(paste0(lab_share, "data/lego/health/predefined_admissions__medpar/V2/v1/diabetes/admissions_icdset2_dx1_all_", year, ".parquet")) %>%
    
    #--- Filter to appropriate study population by commenting/uncommenting below
    filter(ffs65plus_ind == 1) %>%  
    #filter(ffs_ind == 1) %>%  
    #filter(age_65plus_ind == 1) %>%  
    #filter(disabled_ind == 1) %>%  
    
    # Select desired columns (see lego catalog for all options)
    select(c("bene_id", "admission_date")) %>%
    
    collect()
  
  ds
})
)


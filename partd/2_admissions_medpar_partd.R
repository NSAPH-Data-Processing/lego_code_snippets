################################################################################
### Load MedPAR admissions for Part D analyses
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

# How can one identify cause-specific admissions, e.g., diabetes-related admissions?
#    1) Use predefined admissions
#    2) Define admissions yourself using the diagnosis codes
#    3) Ask the data team to help you identify a new hospitalization outcome

# Load diabetes-related admissions 
hosp <- rbindlist(lapply(2016:2018, function(year) {
  
  cat(year, "\n")
  
  ds <- open_dataset(paste0(lab_share, "data/lego/health/predefined_admissions__medpar/V2/v1/diabetes/admissions_icdset2_dx1_all_", year, ".parquet")) %>%
    
    #--- Restrict to the 20% sample 
    # (This isn't necessary since individuals who aren't in the sample won't be
    # in the corresponding denominator file if appropriately filtered, but this 
    # step reduces computation time.)
    filter(sample_20pct_ind == 1) %>%
    
    # Currently, it is not possible to restrict to people enrolled in Part D in 
    # this step.
    
    #--- Filter to appropriate study population by commenting/uncommenting below
    filter(ffs65plus_ind == 1) %>%  
    #filter(ffs_ind == 1) %>%  
    #filter(age_65plus_ind == 1) %>%  
    #filter(disabled_ind == 1) %>%  
    
    # # Select desired columns (see lego catalog for all options)
    # select(c("bene_id", "year", "admission_date")) %>%
    
    collect()
  
  ds
})
)

# The resulting dataset includes admissions for individuals who were not 
# enrolled in Part D. Create an appropriate denominator file first, then join 
# with this prescription data to restrict to an appropriate study population.

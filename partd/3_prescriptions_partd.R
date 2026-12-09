################################################################################
### Load Part D prescription fills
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


#------------------------ Load Part D prescription fills ----------------------#

# These files contain one row per prescription fill, 2016-2018, for 
# beneficiaries in the 20% sample and enrolled in Part D.

rx <- rbindlist(lapply(2016:2018, function(yr) {
  
  cat(yr, "\n")

  ds <- open_dataset(paste0(lab_share, "data/lego/health/prescriptions__partd/V1/v1/prescriptions_", yr, ".parquet")) %>%
    
    # Select desired columns (see lego catalog for all options)
    select(c("bene_id", "year", "rx_service_date", "drug_name",
             "days_suply_num", "qty_dispensed_num", "fill_num")) %>%
    
    head(1000) %>% # first 1000 rows only for this example
    
    collect()
  
  ds
})
)

# The resulting dataset includes people < age 65 and people in Medicare 
# Advantage. Create an appropriate denominator file first, then join with 
# this prescription data to restrict to an appropriate study population.

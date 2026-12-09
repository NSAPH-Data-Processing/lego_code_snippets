# medicare_code_snippets

NSAPH Health Data Code Snippets
Authors: Lauren Mock, Mahima Kaur, and Akshara Reddy Patlannagari

These code snippets show researchers how to load MBSF denominator
files (basic info about enrollees such as age, sex, etc.), MedPAR admissions
files (inpatient hospitalizations), and Part D files (prescription fills) for an 
appropriate study population. 

Snippets are available for individual-level analyses, aggregated ZCTA- or 
county-level analyses, and analyses using Part D data.

*Important context when selecting a study population!*
   - Medicare beneficiaries are enrolled in Medicare Fee-for-Service (FFS) or
     Medicare Advantage plans. ALL admissions among FFS beneficiaries are 
     captured in MedPAR, but only SOME admissions among Medicare Advantage 
     beneficiaries are captured in MedPAR. This is why nearly all analyses
     using MedPAR must be restricted to FFS.
   - Most Medicare beneficiaries are age 65 or older, but some younger 
     individuals are eligible due to disability.
   - We have Part D data only for a 20% random sample of all Medicare 
     beneficiaries. Not all beneficiaries in this sample were actually enrolled 
     in Part D.

Potential study populations:
   1) FFS beneficiaries age 65+ (ffs65plus) - *majority of NSAPH studies*
   2) FFS beneficiaries (ffs)
   3) Beneficiaries age 65+ (age_65plus)
   4) Beneficiaries who were initially eligible due to disability (disabled)
   5) All Medicare beneficiaries 
   6) Beneficiaries in the 20% random sample (sample_20pct_ind) AND enrolled in 
      Part D.


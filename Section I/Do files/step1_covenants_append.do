********************************************************************************
********************************************************************************
********************************************************************************

* Do file for Section 2 of 
* "Earnings-based borrowing constraints and macroeconomic fluctuations"
* By Thomas Drechsel (University of Maryland)

* This do file requires the Dealscan data base 
* Tables FINANCIALCOVENANT, NETWORTHCOVENANT 

* This do file combines financial covenants & net worth covenants into one table
* The combined table is saved as a new dta table
* This table is then used by step2_covenants_analyze.do

* The local directories need to be adjusted to run the do file

********************************************************************************
********************************************************************************
********************************************************************************

cd "D:\Documents\DATA folder\Dealscan\"

* Load data on financial covenants
use "Dealscan 2020 WRDS SAS\FINANCIALCOVENANT.dta", clear

* Change variable names
rename CovenantType fc_covenanttype
rename InitialRatio fc_initialratio
rename InitialAmt fc_initialamt
rename Trend fc_trend
rename Event fc_event
rename Final fc_final
rename Carryover fc_carryover
rename comment fc_comment

* Load data on net worth covenants
append using "Dealscan 2020 WRDS SAS\NETWORTHCOVENANT.dta"

* Change variable names
rename CovenantType nwc_covenanttype
rename BaseAmt nwc_baseamt
rename PercentofNetIncome nwc_percentofnetincome
rename Buildup nwc_buildup

* Save as new file
save "Extra Tables 2020\AllCovenant.dta", replace

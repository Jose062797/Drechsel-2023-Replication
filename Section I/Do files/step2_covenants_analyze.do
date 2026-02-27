********************************************************************************
********************************************************************************
********************************************************************************

* Do file for Section 2 of 
* "Earnings-based borrowing constraints and macroeconomic fluctuations"
* By Thomas Drechsel (University of Maryland)

* This do file requires the Dealscan data base 
* Tables PACKAGE, COMPANY 

* This do file also requires the table AllCovenants.dta
* which is produced by step1_covenants_append.do

* This do file first aggregates covenant information to the package level 
* This is necessary because the covenant info is a 1:m merge to packages 
* (each package between 1 and 8 covenants)
* This do file produces Table 1 and Figure 1 of the paper

* The local directories need to be adjusted to run the do file

********************************************************************************
**************************** General construction ******************************
********************************************************************************

cd "D:\Documents\DATA folder\Dealscan\"

* Load package data (deals)
use "Dealscan 2020 WRDS SAS\PACKAGE.dta", clear

* Merge with borrower company info
* This is a perfect match, except for _merge==2 which are the LENDERS in the company table
rename BorrowerCompanyID CompanyID
merge m:1 CompanyID using "Dealscan 2020 WRDS SAS\COMPANY.dta"
drop if _merge==2
drop _merge

* Generate year and quarter variable
gen year = year(DealActiveDate)
gen quarter = quarter(DealActiveDate)

* Restrict to corporations in the US from 1994
keep if InstitutionType=="Corporation" & Country=="USA" & year>1993

* Restrict to dollar denominated debt
keep if Currency=="United States Dollars"

* Restrict to years before 2018 to be consistent with Compustat merge 
keep if year < 2018

* Restrict to non-missing deal amounts
drop if DealAmount == .

* Drop financial firms
drop if inrange(PrimarySICCode,6000,6999)

******************************* Covenants match *******************************
* Merge with financial covenants info AND net worth covenant info
* These have been appended before, see step1_covenants_append.do
* Drop un-merged observations in the using data
* (since these are for facilities belonging to non-US or non-corp loans)
merge m:m PackageID using "Extra Tables 2020\AllCovenant.dta"
drop if _merge==2
rename _merge merge_cov

* Merge the GDP deflator (obtained from FRED: A191RD3A086NBEA)
merge m:1 year using "Extra Tables 2020\gdpdeflator.dta"
drop _merge

* Calculate the real deal amount 
gen dealamount_real = DealAmount / (gdpdef2012/100) 

* Put the covenants together
gen covtype = fc_covenanttype
replace covtype = nwc_covenanttype if covtype ==""

* Count how many covenants per loan, treating missing as zero
* !!! covcounter = 0 will mean "no info" !!!
gen covdummy = 1 if covtype~=""
bysort PackageID: egen covcounter = total(covdummy)	
sum covcounter if covcounter>0

********************************************************************************
********************** Create Table 1 of the paper *****************************
********************************************************************************

* Covenant types (count and value weighted)
replace dealamount_real = dealamount_real/100000
gen one = 1
bysort covtype: egen covvolume = total(dealamount_real) if covcounter>0
bysort covtype: egen covfrequency = total(one) if covcounter>0

* Creating the totals (count and volume), but counting each deal only once!
* This is for loans that have any covenants to begin with
bysort PackageID: gen runner=_n
egen allcovvolume0 = total(dealamount_real) if runner==1 & covcounter>0
egen allcovfrequency0 = total(one) if runner==1 & covcounter>0
egen allcovvolume = mean(allcovvolume0)
egen allcovfrequency = mean(allcovfrequency0)

* >>> Create column "frequency" for Table 1
preserve
	keep if covcounter>0
	collapse covvolume covfrequency allcovvolume allcovfrequency, by(covtype)
	gen frequency = covvolume/allcovvolume
	keep covtype frequency
	keep if covtype~=""
	gsort -frequency
	drop if frequency < 0.1
restore

* >>> Create other columns of Table 1, one by one (uncomment accordingly)
preserve

	collapse (median) fc_init* nwc_baseamt nwc_perc*, by(covtype)
	*collapse (mean) fc_init* nwc_baseamt nwc_perc* [pweight=dealamount_real], by(covtype)
	*collapse (p25) fc_init* nwc_baseamt nwc_perc*, by(covtype)
	*collapse (p75) fc_init* nwc_baseamt nwc_perc*, by(covtype)
	
	gen number = max(fc_initialratio, fc_initialamt, nwc_baseamt, nwc_percentofnetincome) 
	drop fc_initialratio fc_initialamt nwc_baseamt nwc_percentofnetincome
restore

********************************************************************************
********************** Create Figure 1 of the paper ****************************
********************************************************************************

* >>> Create median and percentiles, one by one (uncomment accordingly)
preserve

	collapse (median) fc_init* nwc_baseamt nwc_perc*, by(covtype year quarter)
	*collapse (p25) fc_init* nwc_baseamt nwc_perc*, by(covtype year quarter)
	*collapse (p75) fc_init* nwc_baseamt nwc_perc*, by(covtype year quarter)
	
	gen number = max(fc_initialratio, fc_initialamt, nwc_baseamt, nwc_percentofnetincome) 
	drop fc_initialratio fc_initialamt nwc_baseamt nwc_percentofnetincome
	
	keep if covtype=="Max. Debt to EBITDA" | covtype=="Min. Interest Coverage" | covtype=="Max. Leverage ratio" | covtype=="Min. Fixed Charge Coverage" 
	
restore




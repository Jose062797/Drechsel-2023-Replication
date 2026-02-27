* Deseasonalize relevant variables
* I do this simply regressing on quarterly dummies
gen qdum1 = 0
gen qdum2 = 0
gen qdum3 = 0
gen qdum4 = 0
replace qdum1 = 1 if fqtr==1
replace qdum2 = 1 if fqtr==2
replace qdum3 = 1 if fqtr==3
replace qdum4 = 1 if fqtr==4

* salesgrowth
reg salesgrowth qdum*
predict salesgrowth_rr, residuals
replace salesgrowth=salesgrowth_rr

* debt
reg relevantcompudebt qdum*
predict relevantcompudebt_rr, residuals
replace relevantcompudebt=relevantcompudebt_rr

* capex
reg loginvest qdum*
predict loginvest_rr, residuals
replace loginvest=loginvest_rr

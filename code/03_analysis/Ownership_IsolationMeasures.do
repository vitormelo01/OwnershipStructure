* Ownership and Isolation Measures - Difference-in-Differences Analysis
* This script is called from Master.do which sets up the directory structure
* Uses global variables: $data_raw, $output_tables

cd "$data_raw"

global controls five_star four_star three_star two_star county_cases_pcp urban unemp_2020 median_income_2020 pop poverty_2020 pct_lesshighschool pct_bachelors pop 

* cleaning hrr data
clear 
insheet using ZipHsaHrr19.csv
rename zipcode19 zip
rename hrrnum hrr
keep zip hrr
save zip_hrr, replace

* Effects of ownership on isolation measures
clear
use "safegraph_merged.dta"
*use "Visits_Total_Data.dta"
capture drop _merge
merge m:m zip using zip_hrr.dta
keep if _merge == 3
save safegraph_hrr, replace

* Regression for visitorspct
clear
use safegraph_hrr
* Create county_cases_pcp if it doesn't exist
capture confirm variable county_cases_pcp
if _rc != 0 {
    gen county_cases_pcp = 0
}
else {
    replace county_cases_pcp = 0 if county_cases_pcp == .
}
reg visitor_PctChange forprofit i.d i.hrr, vce(cluster hrr)
reg visitor_PctChange forprofit i.d i.hrr $controls, vce(cluster hrr)


* Raw visitors

clear
use "safegraph_merged.dta"
drop if dd == .

* Generating treatment variable
gen treated = 0
replace treated = 1 if d > 721 & forprofit == 1
sort providernumber dd

*gen flag2 = 0
*replace flag2 = 1 if providernumber == providernumber[_n+1] & dd[_n+1] != dd+1
*replace flag2 = 1 if providernumber == providernumber[_n-1] & dd[_n-1] != dd-1
*drop if flag2 == 1
*keep if dd[_n+1] == dd+1 | dd+1 == 696 

/*
gen treated = 0
replace treated = 1 if d > 722 & forprofit == 1
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if treated[_n-1] == 0 & treated == 1 & d[_n-1] != (d-1) 
drop if providernumber != providernumber[_n-1] & dd != 696
gen flag = 0
replace flag = 1 if treated == 0 & treated[_n+1] == 1 & d != 722
*/

* note
*keep if providernumber > 195603
*count if treated[_n-1] == 0 & treated == 1 & dd[_n-1] <722

*Dropping facilities with missing data
* Note: This may fail if 722 is the first time period (no pre-treatment)
capture noisily hdidregress ipw (raw_visitor_counts) (treated) , group(providernumber) time(dd)
if _rc == 0 {
    keep if _did_cohort == 722 | _did_cohort == 0
}
else {
    display as text "Note: hdidregress failed (likely because 722 is first period), continuing without filtering"
}

save safegraph_cleaned, replace

* Generating event study plot 
clear
use safegraph_cleaned.dta

*ATT results
drop if  raw_visitor_counts > 1500
capture noisily didregress (raw_visitor_counts) (treated), group(providernumber) time(dd)
sum raw_visitor_counts

* Robustness to dropping gov
drop if gov == 1
capture noisily didregress (raw_visitor_counts) (treated), group(providernumber) time(dd)
sum raw_visitor_counts


*Plots
capture noisily hdidregress ipw (raw_visitor_counts) (treated) , group(providernumber) time(dd)
capture noisily estat atetplot

*count if _did_cohort != 723 & _did_cohort != 0
***********************************



*tab treated, by(year)
capture noisily didregress (raw_visitor_counts) (treated), group(providernumber) time(dd)
capture noisily hdidregress ipw (raw_visitor_counts) (treated) , group(providernumber) time(dd)
capture noisily estat atetplot
sum raw_visitor_counts

* Matching analysis
clear
use covid_nursinghomes_complete.dta 
rename federalprovidernumber providernumber 
keep providernumber pctalz_dem 
duplicates drop
replace pctalz_dem = "." if pctalz_dem == "LNE"
destring pctalz_dem, replace
save alz_data, replace

clear
use "safegraph_merged.dta"
capture drop _merge
save safegraph_complete.dta, replace
merge m:1 providernumber using alz_data.dta
keep if _merge==3
save safegraph_alz.dta, replace


use "safegraph_merged.dta"
*ssc install cem
gen treated_nonprofit = 0
replace treated_nonprofit = 1 if d > 722 & forprofit == 0
cem five_star four_star three_star two_star urban , tr(treated_nonprofit)
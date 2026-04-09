* Coarsened Exact Matching (CEM) Analysis
* This script is called from Master.do which sets up the directory structure
* Uses global variables: $data_raw, $data_processed

cd "$data_raw"

* Effects of ownership on isolation measures
clear
use "Visits_Total_Data.dta"


* Regression for visitors
*reg visitor_PctChange forprofit i.date i.statefips, vce(cluster statefips)

* Raw visitors

clear
use "safegraph_merged.dta"
gen treated = 0
replace treated = 1 if d > 722 & forprofit == 1
didregress (raw_visitor_counts) (treated), group(providernumber) time(dd)
*estat trendplots 
sum raw_visitor_counts

* Matching preparation using the CEM approach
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

clear
use "safegraph_alz.dta"
*set maxvar 50000
*ssc install cem
drop if providernumber > 676370
gen treated_nonprofit = 0
replace treated_nonprofit = 1 if d > 722 & forprofit == 0
* Create county_cases_pcp if it doesn't exist
capture confirm variable county_cases_pcp
if _rc != 0 {
    gen county_cases_pcp = 0
}
else {
    replace county_cases_pcp = 0 if county_cases_pcp == .
}
cem five_star four_star three_star two_star urban pctalz_dem(0 20 40 60 80 100) median_income_2020 (0 40 60 80 100 120 160) numberofcertifiedbeds (0 40 80 120 160 200 240 280 320 1500), tr(treated_nonprofit)
save cem_weights, replace

* Analysis with the CEM weights
clear 
use cem_weights.dta

didreg (raw_visitor_counts) (treated_nonprofit) [pweight=cem_weights], group(providernumber) time(dd)

* Summary stats with CEM weights
sort treated_nonprofit
bysort treated_nonprofit: sum five_star four_star three_star two_star urban pctalz_dem median_income_2020 numberofcertifiedbeds county_cases_pcp [weight=cem_weights]
bysort treated_nonprofit: sum five_star four_star three_star two_star urban pctalz_dem median_income_2020 numberofcertifiedbeds 
sum numberofcertifiedbeds

* Reg with CEM weights
* Note: These regressions with many fixed effects may exceed Stata/SE matrix limits
* They require Stata/MP or simplified models
capture noisily reg raw_visitor_count treated_nonprofit i.providernumber i.dd [iweight=cem_weights], vce(cluster providernumber)
if _rc == 915 {
    display as text "Warning: Matrix size exceeded in weighted regression (Stata/SE limitation)"
}
capture noisily reg raw_visitor_count treated_nonprofit i.providernumber i.dd, vce(cluster providernumber)
if _rc == 915 {
    display as text "Warning: Matrix size exceeded in unweighted regression (Stata/SE limitation)"
}


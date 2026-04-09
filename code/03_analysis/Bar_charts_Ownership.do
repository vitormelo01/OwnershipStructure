* Bar Charts - Ownership Distribution
* This script is called from Master.do which sets up the directory structure
* Uses global variables: $data_raw, $output_figures

cd "$data_raw"

clear
use covid_nursinghomes_complete.dta 


keep if date == 22647 
gen ones = 1

collapse (sum) ones, by(ownershiptype)

label variable ones "Number of Firms"


* Creating ownership by for profit vs non profit vs gov
gen forprofit = 0
replace forprofit = 1 if ownershiptype == "For profit - Corporation"
replace forprofit = 1 if ownershiptype == "For profit - Individual"
replace forprofit = 1 if ownershiptype == "For profit - Partnership"
replace forprofit = 1 if ownershiptype == "For profit - Limited Liability company"

gen nonprofit = 0
replace nonprofit = 1 if ownershiptype == "Non profit - Corporation"
replace nonprofit = 1 if ownershiptype == "Non profit - Other"
replace nonprofit = 1 if ownershiptype == "Non profit - Church related"

gen gov = 0
replace gov = 1 if ownershiptype == "Government - Hospital district"
replace gov = 1 if ownershiptype == "Government - State"
replace gov = 1 if ownershiptype == "Government - City"
replace gov = 1 if ownershiptype == "Government - City/county"
replace gov = 1 if ownershiptype == "Government - County"
replace gov = 1 if ownershiptype == "Government - Federal"

* Preparing data to create bar chart 
sum ones if forprofit == 1
gen own = 1 
replace own = 2 if nonprofit == 1
replace own = 3 if gov == 1

collapse (sum) ones, by(own)

gen inutil = 10000 - ones
sort own inutil

* Generating Graph
graph bar ones, over(own)

collapse (sum) ones, by(own)

* Exporting data used to create final figure
outsheet using ownership_three.csv, replace




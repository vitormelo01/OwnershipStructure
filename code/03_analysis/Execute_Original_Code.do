/*==============================================================================
Execute Original Code from origin/main
Purpose: Run EXACT same analysis as origin/main to compare results
==============================================================================*/

clear all
set more off

* Set working directory (using original path structure)
cd "/Users/matheusmiranda/PycharmProjects/OwnershipStructure/data/raw"

* Define controls (EXACT same as origin/main line 13)
global controls five_star four_star three_star two_star change_countycasespcp urban unemp_2020 median_income_2020 pop poverty_2020 pct_lesshighschool pct_bachelors pop pctalz_dem staff_shortage

display ""
display "========================================================================="
display "EXECUTING ORIGINAL CODE FROM origin/main"
display "This should produce EXACT same results as the paper"
display "========================================================================="
display ""

************************ Resident Covid Cases - Period 1 ************************************
display "-------------------------------------------------------------------"
display "TABLE 5: COVID-19 CASES - Period 1 (origin/main code)"
display "-------------------------------------------------------------------"

clear
use Sep2020_NB_Data.dta
nbreg changecovidcases_perhundredbeds forprofit i.id, vce(cluster fips)
display "Marginal effect (without controls):"
margins, dydx(forprofit)

nbreg changecovidcases_perhundredbeds forprofit $controls i.id, vce(cluster fips)
display "Marginal effect (WITH controls - this is what the paper reports):"
margins, dydx(forprofit)

display ""
display "-------------------------------------------------------------------"
display "TABLE 5: COVID-19 DEATHS - Period 1 (origin/main code)"
display "-------------------------------------------------------------------"

nbreg changecoviddeaths_perhundredbeds forprofit, vce(cluster fips)
display "Marginal effect (without FE):"
margins, dydx(forprofit)

nbreg changecoviddeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
display "Marginal effect (WITH controls - this is what the paper reports):"
margins, dydx(forprofit)

display ""
display "-------------------------------------------------------------------"
display "TABLE 6: NON-COVID DEATHS - Period 1 (origin/main code)"
display "-------------------------------------------------------------------"

nbreg changeexcessdeaths forprofit i.id, vce(cluster fips)
display "Marginal effect (without controls):"
margins, dydx(forprofit)

nbreg changeexcessdeaths forprofit $controls i.id, vce(cluster fips)
display "Marginal effect (WITH controls - this is what the paper reports):"
margins, dydx(forprofit)

display ""
display "-------------------------------------------------------------------"
display "TABLE 6: TOTAL DEATHS - Period 1 (origin/main code)"
display "-------------------------------------------------------------------"

nbreg changetotaldeaths_perhundredbeds forprofit i.id, vce(cluster fips)
display "Marginal effect (without controls):"
margins, dydx(forprofit)

nbreg changetotaldeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
display "Marginal effect (WITH controls - this is what the paper reports):"
margins, dydx(forprofit)

display ""
display "========================================================================="
display "ORIGINAL CODE EXECUTION COMPLETE"
display "========================================================================="

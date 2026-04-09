/*==============================================================================
Quick Verification - Compare with Paper Results
==============================================================================*/

clear all
set more off

* Set working directory
cd "/Users/matheusmiranda/PycharmProjects/OwnershipStructure/data/raw"

* Define controls
global controls five_star four_star three_star two_star change_countycasespcp urban unemp_2020 median_income_2020 pop poverty_2020 pct_lesshighschool pct_bachelors pop pctalz_dem staff_shortage

display ""
display "========================================================================="
display "VERIFICATION OF PAPER RESULTS - MARGINAL EFFECTS"
display "========================================================================="
display ""

/*==============================================================================
TABLE 5: COVID-19 CASES (Period 1 only for quick check)
Expected: 2.38*** (0.52)
==============================================================================*/

display "-------------------------------------------------------------------"
display "TABLE 5: COVID-19 CASES - Period 1 (5/24/20 - 9/13/20)"
display "Paper Expected: 2.38*** (SE = 0.52)"
display "-------------------------------------------------------------------"
display ""

use Sep2020_NB_Data.dta, clear
nbreg changecovidcases_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

display ""
display "-------------------------------------------------------------------"
display "TABLE 5: COVID-19 DEATHS - Period 1 (5/24/20 - 9/13/20)"
display "Paper Expected: 0.33*** (SE = 0.11)"
display "-------------------------------------------------------------------"
display ""

nbreg changecoviddeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

display ""
display "-------------------------------------------------------------------"
display "TABLE 6: NON-COVID DEATHS - Period 1 (5/24/20 - 9/13/20)"
display "Paper Expected: -0.26 (SE = 0.25)"
display "-------------------------------------------------------------------"
display ""

nbreg changeexcessdeaths forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

display ""
display "-------------------------------------------------------------------"
display "TABLE 6: TOTAL DEATHS - Period 1 (5/24/20 - 9/13/20)"
display "Paper Expected: -0.01 (SE = 0.30)"
display "-------------------------------------------------------------------"
display ""

nbreg changetotaldeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

display ""
display "========================================================================="
display "VERIFICATION COMPLETE - CHECK IF VALUES MATCH PAPER"
display "========================================================================="
display ""

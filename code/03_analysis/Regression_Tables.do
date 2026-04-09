* Regression Tables - All Statistical Models
* This script is called from Master.do which sets up the directory structure
* Uses global variables: $data_raw, $data_processed, $output_tables

cd "$data_raw"

************************ CREATING REGRESSION TABLES ************************************
*--------------------------------------------------------------------------------------*

global controls five_star four_star three_star two_star change_countycasespcp urban unemp_2020 median_income_2020 pop poverty_2020 pct_lesshighschool pct_bachelors pop pctalz_dem staff_shortage

************************ Summary statistics *****************************************
*--------------------------------------------------------------------------------------*
clear 
use VisitsAnalysis_March2021_Data.dta
nbreg changecovidcases_perhundredbeds isolation $controls i.id, vce(cluster fips)
asdoc sum changecovidcases_perhundredbeds changecoviddeaths_perhundredbeds changeexcessdeaths changetotaldeaths_perhundredbeds isolation $controls if e(sample)
asdoc sum changecovidcases_perhundredbeds changecoviddeaths_perhundredbeds changeexcessdeaths changetotaldeaths_perhundredbeds isolation $controls if e(sample), stats(median)


clear 
use VisitsAnalysis_March2022_Data.dta
asdoc sum changecovidcases_perhundredbeds changecoviddeaths_perhundredbeds changeexcessdeaths changetotaldeaths_perhundredbeds isolation $controls 


************************ visitors - Covid Cases*****************************************
*--------------------------------------------------------------------------------------*

clear 
use VisitsAnalysis_March2021_Data.dta
nbreg changecovidcases_perhundredbeds isolation $controls i.id, vce(cluster fips)
*outreg2 using cases_2021_file, replace tex label keep(isolation change_countycasespcp pctalz_dem staff_shortage) nocons
margins, dydx(isolation)

clear 
use VisitsAnalysis_March2022_Data.dta
nbreg changecovidcases_perhundredbeds isolation $controls i.id, vce(cluster fips)
*outreg2 using cases_2022_file, replace tex label keep(isolation change_countycasespcp pctalz_dem staff_shortage) nocons
margins, dydx(isolation)

clear 
use Visits_Total_Data.dta
nbreg changecovidcases_perhundredbeds isolation  $controls i.id, vce(cluster fips)
*outreg2 using cases_AllYears_file, replace tex label keep(isolation change_countycasespcp pctalz_dem staff_shortage) nocons
margins, dydx(isolation)

************************ visitors - Covid Deaths************************************
*--------------------------------------------------------------------------------------*
reg changecoviddeaths_perhundredbeds isolation

*binscatter changetotaldeaths_perhundredbeds isolation
clear 
use VisitsAnalysis_March2021_Data.dta
nbreg changecoviddeaths_perhundredbeds isolation $controls i.id, vce(cluster fips)
*outreg2 using coviddeaths_2021_file, replace tex label keep(isolation change_countycasespcp pctalz_dem staff_shortage) nocons
margins, dydx(isolation)

clear 
use VisitsAnalysis_March2022_Data.dta
nbreg changecoviddeaths_perhundredbeds isolation $controls i.id, vce(cluster fips)
*outreg2 using coviddeaths_2022_file, replace tex label keep(isolation change_countycasespcp pctalz_dem staff_shortage) nocons
margins, dydx(isolation)

clear 
use Visits_Total_Data.dta
nbreg changecoviddeaths_perhundredbeds isolation  $controls i.id, vce(cluster fips)
*outreg2 using coviddeaths_AllYears_file, replace tex label keep(isolation change_countycasespcp pctalz_dem staff_shortage) nocons
margins, dydx(isolation)

************************ visitors - Non-Covid Deaths************************************
*--------------------------------------------------------------------------------------*

clear 
use VisitsAnalysis_March2021_Data.dta
nbreg changeexcessdeaths isolation $controls i.id, vce(cluster id)
*outreg2 using noncoviddeaths_2021_file, replace tex label keep(isolation change_countycasespcp pctalz_dem staff_shortage) nocons
margins, dydx(isolation)

clear 
use VisitsAnalysis_March2022_Data.dta
nbreg changeexcessdeaths isolation $controls i.id, vce(cluster id)
*outreg2 using noncoviddeaths_2022_file, replace tex label keep(isolation change_countycasespcp pctalz_dem staff_shortage) nocons
margins, dydx(isolation)
margins, dydx(isolation) at(pctalz_dem =(0(10)100))
*marginsplot 

clear 
use Visits_Total_Data.dta
nbreg changeexcessdeaths isolation $controls i.id, vce(cluster fips)
*outreg2 using noncoviddeaths_AllYears_file, replace tex label keep(isolation change_countycasespcp pctalz_dem staff_shortage) nocons
margins, dydx(isolation)
margins, dydx(isolation) at(pctalz_dem =(0(10)100))

************************ visitors - Total Deaths************************************
*--------------------------------------------------------------------------------------*

clear 
use VisitsAnalysis_March2021_Data.dta
nbreg changetotaldeaths_perhundredbeds isolation $controls i.id, vce(cluster fips)
*outreg2 using total_2021_file, replace tex label keep(isolation change_countycasespcp pctalz_dem staff_shortage) nocons
margins, dydx(isolation)

clear 
use VisitsAnalysis_March2022_Data.dta
nbreg changetotaldeaths_perhundredbeds isolation $controls i.id, vce(cluster fips)
*outreg2 using total_2022_file, replace tex label keep(isolation change_countycasespcp pctalz_dem staff_shortage) nocons
margins, dydx(isolation)
margins, dydx(isolation) at(pctalz_dem =(0(1)100))

* COMMENTED OUT - This analysis uses 'isolation' variable which is NOT used in the paper
* The paper uses 'forprofit' for all main analyses (see Tables 5 and 6)
*clear
*use Visits_Total_Data.dta
*nbreg changetotaldeaths_perhundredbeds isolation  $controls i.id, vce(cluster fips)
*outreg2 using totaldeaths_AllYears_file, replace tex label keep(isolation change_countycasespcp pctalz_dem staff_shortage) nocons
*margins, dydx(isolation)
************************ Total years - Total deaths ************************************
*--------------------------------------------------------------------------------------*
clear 
use Visits_Total_Data.dta
nbreg changetotaldeaths_perhundredbeds isolation  $controls i.id, vce(cluster fips)
*outreg2 using total_allyears_file, replace tex label keep(isolation change_countycasespcp pctalz_dem staff_shortage) nocons

reg changetotaldeaths_perhundredbeds isolation pctalz_dem
*vce(bootstrap, reps(1000) seed(123) nodots)

margins, dydx(isolation) at(pctalz_dem =(0(10)100))

*******************************************************************************************************************************************************
*******************************************************************************************************************************************************
*******************************************************************************************************************************************************
*******************************************************************************************************************************************************
*******************************************************************************************************************************************************




















*******************************************************************************************************************************************************
*******************************************************************************************************************************************************
*******************************       FORPROFIT ANALYSIS          *************************************************************************************
*******************************************************************************************************************************************************
*******************************************************************************************************************************************************
*******************************************************************************************************************************************************


************************ Summary statistics *****************************************
*--------------------------------------------------------------------------------------*
* COMMENTED OUT - file does not exist yet: * NOTE: This section moved to after Sep2020_NB_CEM.dta is created (line 423)
* COMMENTED OUT - file does not exist yet: * to avoid file not found error
* COMMENTED OUT - file does not exist yet: *clear
* COMMENTED OUT - file does not exist yet: *use Sep2020_NB_CEM.dta
* COMMENTED OUT - file does not exist yet: *nbreg changecovidcases_perhundredbeds forprofit $controls i.id, vce(cluster fips)
* COMMENTED OUT - file does not exist yet: *gen category = .
* COMMENTED OUT - file does not exist yet: *replace category = 1 if forprofit == 1
* COMMENTED OUT - file does not exist yet: *replace category = 2 if nonprofit == 1
* COMMENTED OUT - file does not exist yet: *replace category = 3 if gov == 1
* COMMENTED OUT - file does not exist yet: *asdoc by forprofit: sum changecovidcases_perhundredbeds changecoviddeaths_perhundredbeds changeexcessdeaths changetotaldeaths_perhundredbeds $controls if e(sample)
* COMMENTED OUT - file does not exist yet: *nbreg changecovidcases_perhundredbeds forprofit $controls i.id [pweight=cem_weights], vce(cluster fips)
* COMMENTED OUT - file does not exist yet: *asdoc by forprofit: sum changecovidcases_perhundredbeds changecoviddeaths_perhundredbeds changeexcessdeaths changetotaldeaths_perhundredbeds $controls [pweight=cem_weights]









************************ Resident Covid Cases ************************************
*--------------------------------------------------------------------------------------*

clear 
use Sep2020_NB_Data.dta
nbreg changecovidcases_perhundredbeds forprofit i.id, vce(cluster fips)
margins, dydx(forprofit)
nbreg changecovidcases_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)
outreg2 using cases_file, replace tex label keep(forprofit five_star four_star three_star two_star change_countycasespcp) nocons
* Dropping gov nursing homes
drop if gov == 1
nbreg changecovidcases_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

clear 
use Dec2020_NB_Data.dta
nbreg changecovidcases_perhundredbeds forprofit i.id, vce(cluster fips)
margins, dydx(forprofit)
nbreg changecovidcases_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)
*outreg2 using cases_file, append tex label keep(forprofit five_star four_star three_star two_star change_countycasespcp) nocons
drop if gov == 1
nbreg changecovidcases_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

clear 
use April2021_NB_Data.dta
nbreg changecovidcases_perhundredbeds forprofit i.id, vce(cluster fips)
margins, dydx(forprofit)
nbreg changecovidcases_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)
*outreg2 using cases_file, append tex label keep(forprofit five_star four_star three_star two_star change_countycasespcp) nocons
drop if gov == 1
nbreg changecovidcases_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

clear 
use March2022_NB_Data.dta
nbreg changecovidcases_perhundredbeds forprofit i.id, vce(cluster fips)
margins, dydx(forprofit)
nbreg changecovidcases_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)
*outreg2 using cases_file, append tex label keep(forprofit five_star four_star three_star two_star change_countycasespcp) nocons
drop if gov == 1
nbreg changecovidcases_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

************************ Resident Covid Deaths ************************************
*--------------------------------------------------------------------------------------*

clear 
use Sep2020_NB_Data.dta
nbreg changecoviddeaths_perhundredbeds forprofit, vce(cluster fips)
margins, dydx(forprofit)
nbreg changecoviddeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)
*outreg2 using deaths_file, replace tex label keep(forprofit five_star four_star three_star two_star change_countycasespcp) addtext(State FE, YES) nocons
drop if gov == 1
nbreg changecoviddeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

clear 
use Dec2020_NB_Data.dta
nbreg changecoviddeaths_perhundredbeds forprofit i.id, vce(cluster fips)
margins, dydx(forprofit)
nbreg changecoviddeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)
*outreg2 using deaths_file, append tex label keep(forprofit five_star four_star three_star two_star change_countycasespcp) addtext(State FE, YES) nocons
drop if gov == 1
nbreg changecoviddeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

clear 
use April2021_NB_Data.dta
nbreg changecoviddeaths_perhundredbeds forprofit i.id, vce(cluster fips)
margins, dydx(forprofit)
nbreg changecoviddeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)
*outreg2 using deaths_file, append tex label keep(forprofit five_star four_star three_star two_star change_countycasespcp) addtext(State FE, YES) nocons
drop if gov == 1
nbreg changecoviddeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

clear 
use March2022_NB_Data.dta
nbreg changecoviddeaths_perhundredbeds forprofit i.id , vce(cluster fips)
margins, dydx(forprofit)
nbreg changecoviddeaths_perhundredbeds forprofit $controls i.id , vce(cluster fips)
margins, dydx(forprofit)
*outreg2 using deaths_file, append tex label keep(forprofit five_star four_star three_star two_star change_countycasespcp) addtext(State FE, YES) nocons
drop if gov == 1
nbreg changecoviddeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

************************ Resident excess deaths ************************************
*--------------------------------------------------------------------------------------*
clear 
use Sep2020_NB_Data.dta
nbreg changeexcessdeaths forprofit i.id, vce(cluster fips)
margins, dydx(forprofit)
nbreg changeexcessdeaths forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)
*outreg2 using excess_file, append tex label keep(forprofit five_star four_star three_star two_star change_countycasespcp) addtext(State FE, YES) nocons
drop if gov == 1
nbreg changeexcessdeaths forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

clear 
use Dec2020_NB_Data.dta
nbreg changeexcessdeaths forprofit i.id, vce(cluster fips)
margins, dydx(forprofit)
nbreg changeexcessdeaths forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)
*outreg2 using excess_file, append tex label keep(forprofit five_star four_star three_star two_star change_countycasespcp) addtext(State FE, YES) nocons
drop if gov == 1
nbreg changeexcessdeaths forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

clear 
use April2021_NB_Data.dta
nbreg changeexcessdeaths forprofit i.id, vce(cluster fips)
margins, dydx(forprofit)
nbreg changeexcessdeaths forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)
*outreg2 using excess_file, append tex label keep(forprofit five_star four_star three_star two_star change_countycasespcp) addtext(State FE, YES) nocons
drop if gov == 1
nbreg changeexcessdeaths forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

clear 
use March2022_NB_Data.dta
nbreg changeexcessdeaths forprofit i.id, vce(cluster fips)
margins, dydx(forprofit)
nbreg changeexcessdeaths forprofit $controls  i.id, vce(cluster fips)
margins, dydx(forprofit)
*outreg2 using excess_file, append tex label keep(forprofit five_star four_star three_star two_star change_countycasespcp) addtext(State FE, YES) nocons
margins, dydx(forprofit) at(pctalz_dem =(0(5)100))
marginsplot 
drop if gov == 1
nbreg changeexcessdeaths forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

************************ Resident total deaths ************************************
*--------------------------------------------------------------------------------------*

clear 
use Sep2020_NB_Data.dta
nbreg changetotaldeaths_perhundredbeds forprofit i.id, vce(cluster fips)
margins, dydx(forprofit)
nbreg changetotaldeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)
*outreg2 using totaldeaths_file, replace tex label keep(forprofit five_star four_star three_star two_star change_countycasespcp) addtext(State FE, YES) nocons
drop if gov == 1
nbreg changetotaldeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

clear 
use Dec2020_NB_Data.dta
nbreg changetotaldeaths_perhundredbeds forprofit i.id, vce(cluster fips)
margins, dydx(forprofit)
nbreg changetotaldeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)
*outreg2 using totaldeaths_file, append tex label keep(forprofit five_star four_star three_star two_star change_countycasespcp) addtext(State FE, YES) nocons
drop if gov == 1
nbreg changetotaldeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

clear 
use April2021_NB_Data.dta
nbreg changetotaldeaths_perhundredbeds forprofit i.id, vce(cluster fips)
margins, dydx(forprofit)
nbreg changetotaldeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)
*outreg2 using totaldeaths_file, append tex label keep(forprofit five_star four_star three_star two_star change_countycasespcp) addtext(State FE, YES) nocons
drop if gov == 1
nbreg changetotaldeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

clear 
use March2022_NB_Data.dta
nbreg changetotaldeaths_perhundredbeds forprofit i.id, vce(cluster fips)
margins, dydx(forprofit)
nbreg changetotaldeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)
*outreg2 using totaldeaths_file, append tex label keep(forprofit five_star four_star three_star two_star change_countycasespcp) addtext(State FE, YES) nocons
drop if gov == 1
nbreg changetotaldeaths_perhundredbeds forprofit $controls i.id, vce(cluster fips)
margins, dydx(forprofit)

************************ Staff Covid-19 Cases per 100 Full Time Staff ************************************
*--------------------------------------------------------------------------------------*

clear 
use Sep2020_NB_Data.dta
nbreg changestaffcases_FTWorkers forprofit i.id, vce(cluster fips)
*outreg2 using staffcases_file, replace tex label keep(forprofit five_star four_star three_star two_star change_countycasespcp) addtext(State FE, YES) nocons



























**********************************************************************************************************
**************************************** CEM ***********************************************
**********************************************************************************************************

************************ CEM Matching *****************************************
*--------------------------------------------------------------------------------------*
clear 
use Sep2020_NB_Data.dta
nbreg changecovidcases_perhundredbeds forprofit $controls i.id, vce(cluster fips)
bysort forprofit: sum five_star four_star three_star two_star urban pctalz_dem median_income_2020 county_cases_pcp numberofallbeds if e(sample)


*bysort forprofit: sum five_star four_star three_star two_star change_countycasespcp urban unemp_2020 median_income_2020 pop poverty_2020 pct_lesshighschool pct_bachelors pop pctalz_dem staff_shortage
cem five_star four_star three_star two_star urban change_countycasespcp(0 20 40 60 80 120 200) pctalz_dem(0 20 40 60 80 100) median_income_2020 (0 40 60 80 100 120 160) numberofallbeds (0 40 80 120 160 200 240 280 320 1500), tr(forprofit)

nbreg changecovidcases_perhundredbeds forprofit $controls i.id [iweight=cem_weights], vce(cluster fips)
bysort forprofit: sum five_star four_star three_star two_star urban pctalz_dem median_income_2020 county_cases_pcp numberofallbeds [weight=cem_weights] if e(sample)

save Sep2020_NB_CEM.dta, replace

clear 
use  Dec2020_NB_Data.dta

sum five_star four_star three_star two_star change_countycasespcp urban unemp_2020 median_income_2020 pop poverty_2020 pct_lesshighschool pct_bachelors pop pctalz_dem staff_shortage
cem five_star four_star three_star two_star urban change_countycasespcp(0 20 40 60 80 120 200) pctalz_dem(0 20 40 60 80 100) median_income_2020 (0 40 60 80 100 120 160) numberofallbeds (0 40 80 120 160 200 240 280 320 1500), tr(forprofit)
bysort forprofit: sum five_star four_star three_star two_star urban pctalz_dem median_income_2020 county_cases_pcp [weight=cem_weights]

save Dec2020_NB_CEM.dta, replace

clear 
use April2021_NB_Data.dta

sum five_star four_star three_star two_star change_countycasespcp urban unemp_2020 median_income_2020 pop poverty_2020 pct_lesshighschool pct_bachelors pop pctalz_dem staff_shortage
cem five_star four_star three_star two_star urban change_countycasespcp(0 20 40 60 80 120 200) pctalz_dem(0 20 40 60 80 100) median_income_2020 (0 40 60 80 100 120 160) numberofallbeds (0 40 80 120 160 200 240 280 320 1500), tr(forprofit)
bysort forprofit: sum five_star four_star three_star two_star urban pctalz_dem median_income_2020 county_cases_pcp [weight=cem_weights]

save  April2021_NB_CEM.dta, replace

clear 
use March2022_NB_Data.dta

sum five_star four_star three_star two_star change_countycasespcp urban unemp_2020 median_income_2020 pop poverty_2020 pct_lesshighschool pct_bachelors pop pctalz_dem staff_shortage
cem five_star four_star three_star two_star urban change_countycasespcp(0 20 40 60 80 120 200) pctalz_dem(0 20 40 60 80 100) median_income_2020 (0 40 60 80 100 120 160) numberofallbeds (0 40 80 120 160 200 240 280 320 1500), tr(forprofit)
bysort forprofit: sum five_star four_star three_star two_star urban pctalz_dem median_income_2020 county_cases_pcp [weight=cem_weights]

save March2022_NB_CEM.dta, replace

************************ Analysis *****************************************
*--------------------------------------------------------------------------------------*



************************ Resident Covid Cases ************************************
*--------------------------------------------------------------------------------------*

clear 
use Sep2020_NB_CEM.dta
nbreg changecovidcases_perhundredbeds forprofit $controls i.id [iweight=cem_weights], vce(cluster fips)
margins, dydx(forprofit)

clear 
use Dec2020_NB_CEM.dta
nbreg changecovidcases_perhundredbeds forprofit $controls i.id [iweight=cem_weights], vce(cluster fips)
margins, dydx(forprofit)

clear 
use April2021_NB_CEM.dta
nbreg changecovidcases_perhundredbeds forprofit $controls i.id [iweight=cem_weights], vce(cluster fips)
margins, dydx(forprofit)

clear 
use March2022_NB_CEM.dta
nbreg changecovidcases_perhundredbeds forprofit $controls i.id [iweight=cem_weights], vce(cluster fips)
margins, dydx(forprofit)

************************ Resident Covid Deaths ************************************
*--------------------------------------------------------------------------------------*

clear 
use Sep2020_NB_CEM.dta
nbreg changecoviddeaths_perhundredbeds forprofit $controls i.id [iweight=cem_weights], vce(cluster fips)
margins, dydx(forprofit)


clear 
use Dec2020_NB_CEM.dta
nbreg changecoviddeaths_perhundredbeds forprofit $controls i.id [iweight=cem_weights], vce(cluster fips)
margins, dydx(forprofit)

clear 
use April2021_NB_CEM.dta
nbreg changecoviddeaths_perhundredbeds forprofit $controls i.id [iweight=cem_weights], vce(cluster fips)
margins, dydx(forprofit)

clear 
use March2022_NB_CEM.dta
nbreg changecoviddeaths_perhundredbeds forprofit $controls i.id [iweight=cem_weights], vce(cluster fips)
margins, dydx(forprofit)


************************ Resident excess deaths ************************************
*--------------------------------------------------------------------------------------*
clear 
use Sep2020_NB_CEM.dta
nbreg changeexcessdeaths forprofit $controls i.id [iweight=cem_weights], vce(cluster fips)
margins, dydx(forprofit)

clear 
use Dec2020_NB_CEM.dta
nbreg changeexcessdeaths forprofit $controls i.id [iweight=cem_weights], vce(cluster fips)
margins, dydx(forprofit)

clear 
use April2021_NB_CEM.dta
nbreg changeexcessdeaths forprofit $controls i.id [iweight=cem_weights], vce(cluster fips)
margins, dydx(forprofit)

clear 
use March2022_NB_CEM.dta
nbreg changeexcessdeaths forprofit $controls  i.id [iweight=cem_weights], vce(cluster fips)
margins, dydx(forprofit)


************************ Resident total deaths ************************************
*--------------------------------------------------------------------------------------*

clear 
use Sep2020_NB_CEM.dta
nbreg changetotaldeaths_perhundredbeds forprofit $controls i.id [iweight=cem_weights], vce(cluster fips)
margins, dydx(forprofit)

clear 
use Dec2020_NB_CEM.dta
nbreg changetotaldeaths_perhundredbeds forprofit $controls i.id [iweight=cem_weights], vce(cluster fips)
margins, dydx(forprofit)

clear 
use April2021_NB_CEM.dta
nbreg changetotaldeaths_perhundredbeds forprofit $controls i.id [iweight=cem_weights], vce(cluster fips)
margins, dydx(forprofit)

clear 
use March2022_NB_CEM.dta
nbreg changetotaldeaths_perhundredbeds forprofit $controls i.id [iweight=cem_weights], vce(cluster fips)
margins, dydx(forprofit)






















**********************************************************************************************************
**************************************** Robustness to Counties***********************************************
**********************************************************************************************************

************************ Merging ************************************
*--------------------------------------------------------------------------------------*

clear 
use Sep2020_NB_CEM.dta
drop _merge
rename providerzipcode zip
merge m:1 zip using zip_hrr.dta
keep if _merge == 3

************************ Resident Covid Cases ************************************
*--------------------------------------------------------------------------------------*

clear 
use Sep2020_NB_CEM.dta
nbreg changecovidcases_perhundredbeds forprofit $controls i.county, vce(cluster fips)
margins, dydx(forprofit)

clear 
use Dec2020_NB_CEM.dta
nbreg changecovidcases_perhundredbeds forprofit $controls i.county, vce(cluster fips)
margins, dydx(forprofit)

clear 
use April2021_NB_CEM.dta
nbreg changecovidcases_perhundredbeds forprofit $controls i.county, vce(cluster fips)
margins, dydx(forprofit)

clear 
use March2022_NB_CEM.dta
nbreg changecovidcases_perhundredbeds forprofit $controls i.county, vce(cluster fips)
margins, dydx(forprofit)

************************ Resident Covid Deaths ************************************
*--------------------------------------------------------------------------------------*

clear 
use Sep2020_NB_CEM.dta
nbreg changecoviddeaths_perhundredbeds forprofit $controls i.county, vce(cluster fips)
margins, dydx(forprofit)


clear 
use Dec2020_NB_CEM.dta
nbreg changecoviddeaths_perhundredbeds forprofit $controls i.county, vce(cluster fips)
margins, dydx(forprofit)

clear 
use April2021_NB_CEM.dta
nbreg changecoviddeaths_perhundredbeds forprofit $controls i.county, vce(cluster fips)
margins, dydx(forprofit)

clear 
use March2022_NB_CEM.dta
nbreg changecoviddeaths_perhundredbeds forprofit $controls i.county, vce(cluster fips)
margins, dydx(forprofit)


************************ Resident excess deaths ************************************
*--------------------------------------------------------------------------------------*
clear 
use Sep2020_NB_CEM.dta
nbreg changeexcessdeaths forprofit $controls i.county, vce(cluster fips)
margins, dydx(forprofit)

clear 
use Dec2020_NB_CEM.dta
nbreg changeexcessdeaths forprofit $controls i.county, vce(cluster fips)
margins, dydx(forprofit)

clear 
use April2021_NB_CEM.dta
nbreg changeexcessdeaths forprofit $controls i.county, vce(cluster fips)
margins, dydx(forprofit)

clear 
use March2022_NB_CEM.dta
nbreg changeexcessdeaths forprofit $controls  i.county, vce(cluster fips)
margins, dydx(forprofit)


************************ Resident total deaths ************************************
*--------------------------------------------------------------------------------------*

clear 
use Sep2020_NB_CEM.dta
nbreg changetotaldeaths_perhundredbeds forprofit $controls i.county, vce(cluster fips)
margins, dydx(forprofit)

clear 
use Dec2020_NB_CEM.dta
nbreg changetotaldeaths_perhundredbeds forprofit $controls i.county, vce(cluster fips)
margins, dydx(forprofit)

clear 
use April2021_NB_CEM.dta
nbreg changetotaldeaths_perhundredbeds forprofit $controls i.county, vce(cluster fips)
margins, dydx(forprofit)

clear 
use March2022_NB_CEM.dta
nbreg changetotaldeaths_perhundredbeds forprofit $controls i.county, vce(cluster fips)
margins, dydx(forprofit)












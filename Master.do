/*==============================================================================
Project:       Ownership Structure and COVID-19 Outcomes in Nursing Homes
Author:        Vitor Melo
Created:       2025
Last Modified: 2025-10-16

Description:   Master script that orchestrates all data cleaning, preparation,
               and analysis for the nursing homes ownership structure study.

Instructions:
1. Set your working directory in the SETUP section below
2. Ensure all required data files are in the data/raw/ folder
3. Install required STATA packages (see REQUIREMENTS section)
4. Run this entire script to replicate all results

Output:
- Cleaned datasets in data/processed/
- Final analysis datasets in data/final/
- Figures in output/figures/
- Tables in output/tables/
- Execution logs in output/logs/

==============================================================================*/

clear all
set more off
set maxvar 32767
capture log close

/*==============================================================================
                            SETUP - MODIFY THIS SECTION
==============================================================================*/

* Set your working directory here (REQUIRED - change to your path)
global root_dir "/Users/matheusmiranda/PycharmProjects/OwnershipStructure"

* Verify the directory exists
capture cd "$root_dir"
if _rc != 0 {
    display as error "ERROR: Directory does not exist: $root_dir"
    display as error "Please update the root_dir path in the SETUP section"
    exit 601
}

display as text ""
display as text "======================================"
display as text "Master Script - Ownership Structure"
display as text "======================================"
display as text "Root directory: $root_dir"
display as text ""

/*==============================================================================
                            DIRECTORY STRUCTURE
==============================================================================*/

* Define subdirectories
global code_dir       "$root_dir/code"
global data_raw       "$root_dir/data/raw"
global data_processed "$root_dir/data/processed"
global data_final     "$root_dir/data/final"
global output_figures "$root_dir/output/figures"
global output_tables  "$root_dir/output/tables"
global output_logs    "$root_dir/output/logs"

/*==============================================================================
                            REQUIRED STATA PACKAGES
==============================================================================*/

* List of required packages
local required_packages "unique estout outreg2 cem asdoc binscatter"

display as text "Checking for required STATA packages..."

foreach package of local required_packages {
    capture which `package'
    if _rc != 0 {
        display as error "Package '`package'' not installed."
        display as text "Attempting to install..."
        capture ssc install `package', replace
        if _rc != 0 {
            display as error "ERROR: Failed to install `package'"
            display as error "Please install manually: ssc install `package'"
            exit 601
        }
        else {
            display as result "Successfully installed `package'"
        }
    }
    else {
        display as result "Package '`package'' already installed"
    }
}

display as text ""

/*==============================================================================
                            START EXECUTION LOG
==============================================================================*/

local datetime = c(current_date) + " " + c(current_time)
local log_file "$output_logs/master_execution_`c(current_date)'.log"

log using "`log_file'", replace text

display as text ""
display as text "======================================"
display as text "EXECUTION STARTED: `datetime'"
display as text "======================================"
display as text ""

/*==============================================================================
                    PHASE 1: DATA CLEANING (Sequential)
==============================================================================*/

display as text ""
display as result "======================================"
display as result "PHASE 1: DATA CLEANING"
display as result "======================================"
display as text ""

* ---------------------------------------------------------------
* STEP 1.1: Clean Demographic Variables
* ---------------------------------------------------------------
display as text "Step 1.1: Cleaning demographic variables..."
timer clear 1
timer on 1

cd "$root_dir"
do "$code_dir/01_data_cleaning/Cleaning_DemographicVariables.do"

timer off 1
quietly timer list 1
local time1 = r(t1)
display as result "✓ Step 1.1 completed in " %4.2f `time1' " seconds"
display as result "  Output: DemographicData_Complete.dta"
display as text ""

* ---------------------------------------------------------------
* STEP 1.2: Clean Ownership and Quality Data
* ---------------------------------------------------------------
display as text "Step 1.2: Cleaning ownership and quality data..."
timer clear 2
timer on 2

cd "$root_dir"
do "$code_dir/01_data_cleaning/Ownership_quality_cleanup.do"

timer off 2
quietly timer list 2
local time2 = r(t2)
display as result "✓ Step 1.2 completed in " %4.2f `time2' " seconds"
display as result "  Output: ownership_quality_cleaned.dta"
display as text ""

* ---------------------------------------------------------------
* STEP 1.3: Clean Patterns Data
* ---------------------------------------------------------------
display as text "Step 1.3: Cleaning patterns data (placekey matching)..."
timer clear 3
timer on 3

cd "$root_dir"
do "$code_dir/01_data_cleaning/PatternsData_Cleaning.do"

timer off 3
quietly timer list 3
local time3 = r(t3)
display as result "✓ Step 1.3 completed in " %4.2f `time3' " seconds"
display as result "  Output: combined_placekey.dta"
display as text ""

/*==============================================================================
                    PHASE 2: DATA PREPARATION
==============================================================================*/

display as text ""
display as result "======================================"
display as result "PHASE 2: DATA PREPARATION"
display as result "======================================"
display as text ""

* ---------------------------------------------------------------
* STEP 2.1: Build Patterns Dataset (SafeGraph)
* ---------------------------------------------------------------
display as text "Step 2.1: Building patterns dataset..."
timer clear 4
timer on 4

cd "$root_dir"
do "$code_dir/02_data_preparation/BuildingPatternsData.do"

timer off 4
quietly timer list 4
local time4 = r(t4)
display as result "✓ Step 2.1 completed in " %4.2f `time4' " seconds"
display as result "  Output: safegraph_merged.dta, average_visits_reduction.dta"
display as text ""

* ---------------------------------------------------------------
* STEP 2.2: Clean Nursing Home Facilities (Main Dataset)
* ---------------------------------------------------------------
display as text "Step 2.2: Cleaning nursing home facilities (main dataset)..."
display as text "  This is the most comprehensive step and may take several minutes..."
timer clear 5
timer on 5

cd "$root_dir"
do "$code_dir/01_data_cleaning/Cleaning_NursingHomeFacilities.do"

timer off 5
quietly timer list 5
local time5 = r(t5)
display as result "✓ Step 2.2 completed in " %4.2f `time5' " seconds"
display as result "  Output: covid_nursinghomes_complete.dta"
display as result "          VisitsAnalysis_March2021_Data.dta"
display as result "          VisitsAnalysis_March2022_Data.dta"
display as result "          Visits_Total_Data.dta"
display as text ""

/*==============================================================================
                    PHASE 3: ANALYSIS AND OUTPUTS
==============================================================================*/

display as text ""
display as result "======================================"
display as result "PHASE 3: ANALYSIS"
display as result "======================================"
display as text ""

* ---------------------------------------------------------------
* STEP 3.1: Bar Chart - Ownership Distribution
* ---------------------------------------------------------------
display as text "Step 3.1: Creating bar chart (ownership distribution)..."
timer clear 6
timer on 6

cd "$root_dir"
do "$code_dir/03_analysis/Bar_charts_Ownership.do"

timer off 6
quietly timer list 6
local time6 = r(t6)
display as result "✓ Step 3.1 completed in " %4.2f `time6' " seconds"
display as result "  Output: Ownership distribution figure"
display as text ""

* ---------------------------------------------------------------
* STEP 3.2: Graphing Isolation Patterns
* ---------------------------------------------------------------
display as text "Step 3.2: Creating isolation pattern graphs..."
timer clear 7
timer on 7

cd "$root_dir"
do "$code_dir/03_analysis/Graphing_patterns.do"

timer off 7
quietly timer list 7
local time7 = r(t7)
display as result "✓ Step 3.2 completed in " %4.2f `time7' " seconds"
display as result "  Output: Isolation patterns figures"
display as text ""

* ---------------------------------------------------------------
* STEP 3.3: Trends by Ownership Type
* ---------------------------------------------------------------
display as text "Step 3.3: Creating trends by ownership graphs..."
timer clear 8
timer on 8

cd "$root_dir"
do "$code_dir/03_analysis/Trends_byOwnership.do"

timer off 8
quietly timer list 8
local time8 = r(t8)
display as result "✓ Step 3.3 completed in " %4.2f `time8' " seconds"
display as result "  Output: Trends by ownership figures"
display as text ""

* ---------------------------------------------------------------
* STEP 3.4: Coarsened Exact Matching (CEM)
* ---------------------------------------------------------------
display as text "Step 3.4: Performing coarsened exact matching..."
timer clear 9
timer on 9

cd "$root_dir"
do "$code_dir/02_data_preparation/cem_covid.do"

timer off 9
quietly timer list 9
local time9 = r(t9)
display as result "✓ Step 3.4 completed in " %4.2f `time9' " seconds"
display as result "  Output: CEM weights and balance tables"
display as text ""

* ---------------------------------------------------------------
* STEP 3.5: Difference-in-Differences Analysis
* ---------------------------------------------------------------
display as text "Step 3.5: Running DID analysis..."
timer clear 10
timer on 10

cd "$root_dir"
do "$code_dir/03_analysis/Ownership_IsolationMeasures.do"

timer off 10
quietly timer list 10
local time10 = r(t10)
display as result "✓ Step 3.5 completed in " %4.2f `time10' " seconds"
display as result "  Output: DID results"
display as text ""

* ---------------------------------------------------------------
* STEP 3.6: Regression Tables (All Models)
* ---------------------------------------------------------------
display as text "Step 3.6: Generating all regression tables..."
display as text "  This step runs multiple models and may take several minutes..."
timer clear 11
timer on 11

cd "$root_dir"
do "$code_dir/03_analysis/Regression_Tables.do"

timer off 11
quietly timer list 11
local time11 = r(t11)
display as result "✓ Step 3.6 completed in " %4.2f `time11' " seconds"
display as result "  Output: All regression tables"
display as text ""

/*==============================================================================
                            EXECUTION SUMMARY
==============================================================================*/

local total_time = `time1' + `time2' + `time3' + `time4' + `time5' + `time6' + `time7' + `time8' + `time9' + `time10' + `time11'
local hours = floor(`total_time'/3600)
local minutes = floor((`total_time' - `hours'*3600)/60)
local seconds = mod(`total_time', 60)

display as text ""
display as result "======================================"
display as result "EXECUTION COMPLETED SUCCESSFULLY"
display as result "======================================"
display as text ""
display as result "Timing Summary:"
display as text "  Phase 1 (Cleaning):     " %6.1f (`time1'+`time2'+`time3') " seconds"
display as text "  Phase 2 (Preparation):  " %6.1f (`time4'+`time5') " seconds"
display as text "  Phase 3 (Analysis):     " %6.1f (`time6'+`time7'+`time8'+`time9'+`time10'+`time11') " seconds"
display as text "  " _dup(35) "-"
display as result "  Total execution time:   " %6.1f `total_time' " seconds"
display as result "                          (" `hours' "h " `minutes' "m " %4.1f `seconds' "s)"
display as text ""

display as result "All outputs saved to:"
display as text "  - Figures: $output_figures"
display as text "  - Tables:  $output_tables"
display as text "  - Logs:    $output_logs"
display as text ""

display as result "Replication complete! ✓"
display as text ""

log close

/*==============================================================================
                                    END
==============================================================================*/

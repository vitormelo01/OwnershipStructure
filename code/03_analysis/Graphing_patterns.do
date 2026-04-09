* Graphing Isolation Patterns - Visitor Trends Visualization
* This script is called from Master.do which sets up the directory structure
* Uses global variables: $data_raw, $output_figures

cd "$data_raw"

clear
use safegraph_merged

collapse (mean) robustvisits_PctChange  (mean) visitor_PctChange, by(y m)
drop if y < 2020 
drop if y > 2021
drop if m < 3 & y == 2020
drop if m > 8 & y == 2021

*drop if forprofit == .

outsheet using overall_patterns_graph.csv, comma replace




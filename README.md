# Ownership Structure and COVID-19 Outcomes in Nursing Homes
## Replication Package

**Author:** Vitor Melo
**Repository:** [OwnershipStructure](https://github.com/vitormelo01/OwnershipStructure)

---

## Overview

This repository contains the replication code for analyzing the relationship between nursing home ownership structures (for-profit, non-profit, government) and COVID-19 outcomes. The analysis uses weekly facility-level data from U.S. nursing homes spanning 2020-2022.

---

## Data Requirements

Due to data use agreements and file size constraints, raw data files are not included in this repository. You must obtain the data independently from the sources listed below and place them in the `data/raw/` folder.

### Data Sources

To replicate the analysis, you will need to download [the following datasets](https://onedrive.live.com/?id=%2Fpersonal%2F409728124700f386%2FDocuments%2FResearch%5FResources%2FCovid%5FNursingHomes%2FReplication%5FData&listurl=%2Fpersonal%2F409728124700f386%2FDocuments&viewid=81cbc1a8%2D031a%2D43b5%2Dbc2c%2Dde7c35b80380)  and place them in the `data/raw` directory.
 

---

## Software Requirements

- **STATA:** Version 16 or higher recommended.
- **Required packages** (installed automatically by `Master.do`): `unique`, `estout`, `outreg2`, `cem`, `asdoc`.

---

## Instructions for Replication

This project has been structured for simple, one-step execution.

### Step 1: Clone the Repository

```bash
git clone https://github.com/vitormelo01/OwnershipStructure.git
cd OwnershipStructure
```

### Step 2: Place Data Files

Place all required data files (listed above) in the `data/raw/` directory.

### Step 3: Configure Your Working Directory

Open `Master.do` and update line 35 with your local path:

```stata
global root_dir "/YOUR/PATH/TO/OwnershipStructure"
```

Replace `/YOUR/PATH/TO/OwnershipStructure` with the actual path where you cloned the repository.

### Step 4: Run the Master Script

In STATA, execute:

```stata
do Master.do
```

The script will:
- Automatically install required packages
- Clean and prepare all data (Phase 1-2)
- Run all analyses (Phase 3)
- Generate all figures and tables
- Create execution logs

**Expected Runtime:** Approximately 15-30 minutes depending on your system.

---

## Output Structure

After successful execution, you will find:

- **Processed Data:** `data/processed/` and `data/final/`
- **Figures:** `output/figures/`
- **Tables:** `output/tables/`
- **Logs:** `output/logs/`

---

## Project Structure

```
OwnershipStructure/
├── Master.do                     # Main orchestration script
├── code/
│   ├── 01_data_cleaning/        # Data cleaning scripts
│   ├── 02_data_preparation/     # Data preparation scripts
│   └── 03_analysis/             # Analysis scripts
├── data/
│   ├── raw/                     # Raw data (user-provided)
│   ├── processed/               # Intermediate outputs
│   └── final/                   # Final analysis datasets
└── output/
    ├── figures/                 # Generated figures
    ├── tables/                  # Generated tables
    └── logs/                    # Execution logs
```

---

## Execution Details

The `Master.do` script runs the following steps sequentially:

**Phase 1: Data Cleaning**
1. Clean demographic variables
2. Clean ownership and quality data
3. Clean patterns data (SafeGraph placekey matching)

**Phase 2: Data Preparation**
4. Build SafeGraph patterns dataset
5. Clean nursing home facilities (main dataset)

**Phase 3: Analysis**
6. Generate bar charts (ownership distribution)
7. Create isolation pattern graphs
8. Generate trends by ownership type
9. Perform coarsened exact matching (CEM)
10. Run difference-in-differences analysis
11. Generate all regression tables

---

## Troubleshooting

**Issue:** "Directory does not exist" error
- **Solution:** Update the `global root_dir` path in `Master.do` (line 35)

**Issue:** Missing STATA packages
- **Solution:** The script auto-installs packages. If it fails, manually run: `ssc install [package_name]`

**Issue:** Data files not found
- **Solution:** Ensure all required files are in `data/raw/` with correct names

---

## Contact

For questions or issues, please contact Vitor Melo or open an issue on GitHub.

---

## License

This code is provided for replication purposes. Please cite appropriately if using for research.
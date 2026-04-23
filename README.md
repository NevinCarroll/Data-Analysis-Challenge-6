# Data Analysis Challenge 6

An R-based data analysis project that joins institutional and team datasets to surface insights about competition rankings — including team distribution, outstanding performers, and top US institutions.

## Overview

This script loads two CSV datasets (`Institutions.csv` and `Teams.csv`), joins them on a shared institution ID, and runs four analyses. Results are written to a formatted `results.txt` output file.

## Requirements

- **R** (version 4.0+ recommended)
- **dplyr** package

Install the dependency if needed:
```r
install.packages("dplyr")
```

## Data

| File | Description |
|---|---|
| `Institutions.csv` | Institution records with fields `ID` and `Name` |
| `Teams.csv` | Team records with fields `Institution.ID`, `Country`, and `Ranking` |

Both files must be present in the working directory before running the script.

## Usage

Run the script from R or RStudio:

```r
source("analysis.R")
```

Results will be written to `results.txt` in the working directory.

## Analyses

1. **Average Teams per Institution** — Calculates the mean number of teams across all institutions.
2. **Team Counts by Institution** — Lists every institution alongside its team count, sorted in descending order.
3. **Institutions with Outstanding Winner Teams** — Lists all institutions that had at least one team ranked *Outstanding Winner*, sorted alphabetically.
4. **US Institutions with Meritorious or Better** — Lists US institutions with at least one team ranked *Meritorious*, *Finalist*, or *Outstanding Winner*, sorted alphabetically.

## Output

All results are written to `results.txt` in a structured, human-readable format with labeled sections.

## Project Structure

```
├── analysis.R          # Main analysis script
├── Institutions.csv    # Institution data
├── Teams.csv           # Team data
└── results.txt         # Generated output (created on run)
```

Please provide an overview of your report, if this feels necessary.


Project ID: PRJNA695570  
Project description: We are investigating the relationships between the gut microbiomes of mothers during pregnancy, their children's microbiomes, and childhood cognitive and brain development.

# Gut Microbiome Parameterized Report

## Overview
This project generates individual HTML microbiome abundance reports for multiple patient samples using Quarto parameterized reporting. Each report includes a patient profile, species abundance visualizations, and diversity metrics.

## Data
Sample data is sourced from [GMrepo](hhttps://gmrepo.humangut.info/data/project/PRJNA695570) — a curated human gut microbiome database. Each file is a tab-delimited `.txt` file containing species-level relative abundance data and sample metadata. Samples come from Project ID: PRJNA695570, a project investigating the relationships between the gut microbiomes of mothers during pregnancy, their children's microbiomes, and childhood cognitive and brain development.

## Requirements
- R 4.0+
- Quarto
- R Packages: `tidyverse`, `readr`, `stringr`, `knitr`, `kableExtra`, `Polychrome`, `geomtextpath`, `DT`, `DPLYR`, `flextable`

## How to Run
1. Place all sample `.txt` files in the `data/` folder
2. Run `Microbiome_Batch_process.R` to generate one HTML report per sample
3. Reports will be saved to the `reports/` folder

## Output
One HTML report per patient sample named `Microbiome_abundance_report_SRR[ID].html`
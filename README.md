# MMFR Disturbance Analysis

A spatial data management and analysis project quantifying anthropogenic 
disturbance across four sampling sites in the Matang Mangrove Forest 
Reserve (MMFR), Peninsular Malaysia, built alongside an MSc thesis on 
mammalian biodiversity monitoring.

## Key finding
A global 1 km-resolution human modification raster could not reliably 
distinguish disturbance levels between sites spaced less than 1 km apart. 
A vector-based road-distance metric, computed from OpenStreetMap data, 
robustly separated all four sites (one-way ANOVA, p < 0.0001) and better 
matched field observations.

## Contents
- [`docs/`](docs): Case study write-up, Standard Operating Procedure (SOP), 
  German executive summary
- [`data/`](data): GeoPackage (QGIS) with all sampling stations and 
  derived disturbance metrics
- [`scripts/`](scripts): R Studio script for statistical analysis
- [`figures/`](figures): Study area map and disturbance gradient map

## Tools
QGIS · GeoPackage · OpenStreetMap (QuickOSM) · R (tidyverse, stats)

## Author
Elizabeth Neuhaus, https://www.linkedin.com/in/elizabeth-neuhaus-5b1433288/

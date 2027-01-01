# Northampton Town Centre Crime Analysis and Forecasting

## Project Overview

This project investigates historical crime patterns in Northampton Town Centre using publicly available data from the UK Police API.

The objective was to identify crime trends, analyse geographic distributions and evaluate the accuracy of statistical forecasting models.

The project was developed as part of my Level 6 Data Scientist Apprenticeship with BPP.

## Research Question

To what extent can historical police-recorded crime data be used to identify temporal patterns and accurately forecast monthly crime volumes in Northampton Town Centre?

## Technologies Used

- Microsoft Power BI
- Power Query M
- DAX
- Python 3.13.3
- pandas
- statsmodels
- Police UK API

## Dataset

Source: https://data.police.uk/

Period: January 2024 to September 2026

Records: Approximately 29,736

The dataset contains police-recorded crime information including crime categories, reporting periods and approximate geographic locations.

## Methodology

### 1. Data Acquisition

Developed a custom Power Query function to retrieve monthly crime data automatically from the Police UK API.

### 2. Data Preparation

Transformed JSON records into structured tables and created monthly crime summaries for forecasting.

### 3. Exploratory Data Analysis

Developed Power BI visualisations examining:

- Monthly crime trends
- Crime categories
- Geographic distribution
- Historical changes in recorded crime

### 4. Forecasting

Developed and evaluated three forecasting approaches:

- Seasonal Naive
- ARIMA
- SARIMA

The models were evaluated using a six-month testing period from April to September 2026.

## Forecasting Results

| Model | MAE | RMSE | MAPE |
|---|---:|---:|---:|
| Seasonal Naive | 103.67 | 124.55 | 10.14% |
| ARIMA | 129.42 | 143.36 | 12.67% |
| SARIMA | 123.40 | 136.65 | 12.10% |

The Seasonal Naive model achieved the lowest forecasting error across all three evaluation metrics.

## Future Forecast

The selected model was used to forecast recorded crime volumes from October 2026 to March 2027.

## Limitations

- Data covers a defined area around Northampton Town Centre.
- Police-recorded crime does not represent all crimes committed.
- Crime locations are approximate.
- Forecast accuracy was evaluated using six months of unseen data.
- Geographic concentrations should not be interpreted as evidence that individual locations are inherently unsafe.

## Future Improvements

- Expand geographic coverage.
- Incorporate additional historical observations.
- Evaluate alternative forecasting models.
- Investigate socioeconomic factors.
- Apply rolling-window forecast validation.

## Power BI Dashboard

### Crime Overview

![Crime Overview](screenshots/crime-overview.png)

### Forecast Model Evaluation

![Forecast Model Evaluation](screenshots/model-evaluation.png)

### Future Crime Forecast

![Future Crime Forecast](screenshots/future-forecast.png)

## Technical Implementation

The project uses Power Query M and embedded Python scripts
to automate data acquisition, preparation and forecasting.

### Power Query Scripts

- [Police UK API Function](power-query/fnGetCrimeData.pq)
- [Monthly Data Preparation](power-query/CrimeForecast.pq)
- [ARIMA Forecasting](power-query/CrimeARIMA.pq)
- [SARIMA Forecasting](power-query/CrimeSARIMA.pq)

Python forecasting models were executed within Power BI
using the Python.Execute() function in Power Query.

The forecasting models were evaluated against six months
of previously unseen crime data.

### DAX Forecasting

- [Seasonal Naïve Baseline](dax/SeasonalNaive.dax)

![Banner](7_images/banner.png)

# Analyzing the U.S. Electric Vehicle Market Share

## Project Overview

The transition towards electric mobility is reshaping the automotive industry. Understanding the current distribution of electric vehicles (EVs), hybrid vehicles, and conventional fuel vehicles across different regions can help identify market trends and areas that may require further attention.

This project analyses the U.S. vehicle registration dataset across **50 states and the District of Columbia**, focusing on electric vehicle adoption, regional differences, and the distribution of alternative fuel vehicles.

The analysis follows an end-to-end data analytics workflow, using **Excel, PostgreSQL, and Power BI** to prepare, validate, analyse, and visualise the data.

## Business Objective

The primary objective is to understand the current state of the U.S. electric vehicle market and identify differences in EV adoption across states.

The analysis aims to answer the following business questions:

1. What is the total number of registered vehicles and electric vehicles across the United States?
2. Which states have the highest and lowest EV adoption rates?
3. Do states with larger vehicle markets also demonstrate higher EV adoption?
4. How does the distribution of battery electric vehicles, plug-in hybrid electric vehicles, and hybrid electric vehicles vary across states?
5. What proportion of the registered vehicle fleet consists of conventional and alternative fuel vehicles?
6. Which states demonstrate relatively greater adoption of alternative fuel vehicles?
7. What potential areas should policymakers and stakeholders investigate to support EV market development?

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning and preparation |
| PostgreSQL | Database creation, data validation, SQL analysis, and views |
| Power BI | Interactive dashboards and data visualisation |
| Git & GitHub | Version control and project documentation |

## Project Workflow

The project follows these stages:

1. **Data Preparation - Excel**
   - Inspected the original dataset.
   - Prepared the data for analysis.
   - Organised the dataset for database import.

2. **Database Management and Analysis - PostgreSQL**
   - Created the database table.
   - Imported the prepared dataset.
   - Performed data validation checks.
   - Wrote SQL queries to analyse vehicle registrations and fuel composition.
   - Created analytical views for Power BI.

3. **Data Visualisation - Power BI**
   - Connected Power BI to the analytical data.
   - Created measures and KPIs.
   - Developed interactive report pages.
   - Presented state-level differences and alternative fuel composition.

4. **Business Interpretation**
   - Identified key findings from the analysis.
   - Interpreted regional differences in EV adoption.
   - Developed preliminary recommendations for policymakers and stakeholders.

## Dashboard Preview

The Power BI report contains three pages.

### 1. Executive Overview

Provides a high-level overview of the U.S. vehicle market, including total registered vehicles, electric vehicles, EV adoption, and other key indicators.

![Executive Overview](5_power_bi/screenshots/01_executive_overview.png)

### 2. State-Level Analysis

Examines differences in EV adoption and vehicle registrations across U.S. states, helping identify leading markets and states with relatively lower EV penetration.

![State-Level Analysis](5_power_bi/screenshots/02_state_analysis.png)

### 3. Alternative Fuel Analysis

Explores the composition of the registered vehicle fleet across different fuel categories, including electric, hybrid, gasoline, diesel, and other alternative fuel vehicles.

![Alternative Fuel Analysis](5_power_bi/screenshots/03_alternative_fuel_analysis.png)

## Key Findings

The analysis highlights several observations about the U.S. vehicle market:

1. **California leads EV adoption:** California has approximately 1.26 million registered electric vehicles, with an EV adoption rate of 3.41%, the highest among the jurisdictions analysed.

2. **Significant regional differences:** EV adoption varies considerably across states. The adoption rate ranges from approximately 0.13% in North Dakota to 3.41% in California.

3. **Large vehicle markets do not necessarily have higher EV adoption:** Texas has approximately 25.8 million registered vehicles but an EV adoption rate of 0.89%. Florida, with approximately 18.6 million registered vehicles, has a higher adoption rate of 1.37%.

4. **Gasoline vehicles dominate the registered fleet:** Conventional gasoline vehicles account for the largest share of registered vehicles across the analysed jurisdictions.

5. **Hybrid vehicles have a greater share than electric vehicles:** HEV adoption rates are higher than EV adoption rates across all 51 jurisdictions in the dataset.

6. **Alternative fuel adoption varies geographically:** The distribution of alternative fuel vehicles differs across states. Ethanol has a more substantial presence in some states, while hydrogen represents a very small share of the registered fleet.

## Recommendations

Based on the findings, the following areas warrant further investigation:

- **Region-specific EV strategies:** Policymakers should consider differences in market maturity and adoption when designing EV policies rather than applying a uniform approach across all states.

- **Investigate large, low-adoption markets:** Texas and other large vehicle markets with relatively low EV adoption warrant further research into potential barriers, including vehicle affordability, charging accessibility, consumer awareness, and vehicle availability.

- **Demand-based charging infrastructure planning:** States with relatively higher EV adoption, such as California, should assess charging infrastructure utilisation and future demand before prioritising additional capacity.

- **Evaluate alternative fuel opportunities:** The presence of HEVs and other alternative fuel vehicles suggests that different regions may have different transition pathways. These differences can inform further market research and policy evaluation.

*These recommendations are preliminary considerations based on observed registration patterns. The dataset does not establish the causes of differences in EV adoption or directly measure infrastructure requirements.*

## Limitations

The analysis has the following limitations:

- The dataset represents a point-in-time view and does not provide a historical series to evaluate EV adoption trends.
- Charging infrastructure availability, capacity, utilisation, and accessibility are not included.
- Socioeconomic characteristics, vehicle prices, electricity prices, fuel prices, and government incentives are not analysed.
- The analysis identifies associations and differences between jurisdictions but does not establish causal relationships.
- Vehicle registration counts alone cannot explain consumer preferences or predict future EV demand.

These limitations should be considered when interpreting the findings and recommendations.

## Repository Structure

```text
us-electric-vehicle-market-analysis/
│
├── README.md
├── LICENSE
├── .gitignore
│
├── 1_documentation/
│   ├── 1_business_requirements.md
│   ├── 2_data_dictionary.md
│   ├── 3_data_cleaning_log.md
│   ├── 4_methodology.md
│   ├── 5_findings.md
│   ├── 6_recommendations.md
│   └── 7_limitations.md
│
├── 2_data/
│   ├── 1_raw/
│   │   └── Vehicle Data.csv
│   └── 2_processed/
│       └── vehicle_data_cleaned.csv
│
├── 3_excel/
│   └── data_cleaning.xlsx
│
├── 4_sql/
│   ├── 1_create_table.sql
│   ├── 2_data_validation.sql
│   ├── 3_us_ev_market_share_analysis.sql
│   └── 4_create_view.sql
│
├── 5_powerbi/
│   ├── us_ev_market_analysis.pbix
│   └── screenshots/
│       ├── executive_overview.png
│       ├── state_analysis.png
│       └── alternative_fuel_analysis.png
│
└── 6_presentation/
    └── executive_summary.pdf
```

## Project Deliverables

- Excel workbook containing the prepared dataset.
- SQL scripts for database creation, data validation, analysis, and view creation.
- Power BI report containing three analytical pages.
- Project documentation covering requirements, data definitions, cleaning, methodology, findings, recommendations, and limitations.
- Executive summary presentation.

## Conclusion

This project provides an overview of the U.S. vehicle market, with particular emphasis on electric vehicle adoption and regional differences.

The findings highlight that EV adoption is not uniform across the country. While California demonstrates a comparatively mature EV market, several large vehicle markets have relatively lower EV penetration. Understanding these differences is important when evaluating market opportunities and developing region-specific strategies.

The analysis also demonstrates how data preparation, SQL, and business intelligence tools can be combined to transform raw data into insights that support informed decision-making.

---

**Author:** Sohel Shaikh

**Project Type:** End-to-End Data Analytics

**Tools:** Excel | PostgreSQL | Power BI | GitHub
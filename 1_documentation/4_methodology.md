# Methodology

## 1. Data preparation
Prepare the source data in Excel, then use PostgreSQL to create the `vehicle_analysis` view at jurisdiction level. The view contains registered vehicle counts by fuel category and total vehicles.

## 2. KPI calculation
- **EV adoption:** fully electric registrations / total registrations.
- **PHEV adoption:** plug-in hybrid registrations / total registrations.
- **HEV adoption:** hybrid registrations / total registrations.
- **Fuel share:** registrations in a fuel category / total registrations.
- **National EV adoption:** sum of EV registrations / sum of all registrations.

Use Power BI measures to calculate ratios in the current filter context. Display ratios as percentages and avoid averaging state adoption rates for the national figure.

## 3. Analysis
- Rank jurisdictions by EV count and EV adoption rate.
- Compare vehicle composition using stacked percentage visuals.
- Compare California, Texas, Florida and New York by EV volume and penetration.
- Examine biodiesel, ethanol and hydrogen shares as separate fuel categories.
- Use EV volume and adoption rate together to identify markets for further investigation.

## 4. Interpretation
High EV count indicates a larger existing registered EV fleet; high adoption indicates greater penetration within the local fleet. Neither measure alone establishes charging demand or the effectiveness of policy. Recommendations are preliminary and require additional local evidence.

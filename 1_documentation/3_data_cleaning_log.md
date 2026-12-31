# Data Cleaning Log

## Purpose
Prepare a consistent state-level dataset for SQL analysis and Power BI reporting.

## Workflow
1. Review the source data in Excel for structure, field names and data types.
2. Prepare state and fuel-category fields for consistent analysis.
3. Load the prepared data into PostgreSQL.
4. Create the `vehicle_analysis` view with jurisdiction-level vehicle counts by fuel type and total registered vehicles.
5. Connect the analysis view to Power BI and create the report measures.

## Validation checklist
The following checks should be recorded with results before publishing; they are not asserted as completed here.

- Confirm one row per jurisdiction in the final view.
- Check for missing or duplicate jurisdiction names.
- Verify that vehicle counts are non-negative whole numbers.
- Reconcile fuel-category counts with total registered vehicles.
- Confirm that the sum of state counts matches the national total.
- Verify that percentage measures use the correct denominator.

## Cleaning decisions to document
The following decisions were made before creating the `vehicle_analysis` view:

- **Change column types:** Numeric values in several columns contained thousand-separator commas (e.g., `XXX,XXX`), causing them to be recognized as text. These columns were converted to whole numbers (`INT`).
- **Standardize column names:** Renamed columns to lowercase `snake_case` for consistency and easier querying:

| Original Column Name | Standardized Column Name |
| --- | --- |
| State | `state` |
| Electric (EV) | `electric` |
| Plug-In Hybrid Electric (PHEV) | `phev` |
| Hybrid Electric (HEV) | `hev` |
| Biodiesel | `biodiesel` |
| Ethanol/Flex (E85) | `ethanol` |
| Compressed Natural Gas (CNG) | `cng` |
| Propane | `propane` |
| Hydrogen | `hydrogen` |
| Methanol | `methanol` |
| Gasoline | `gasoline` |
| Diesel | `diesel` |
| Unknown Fuel | `unknown_fuel` |

- **Retain zero-value registration columns:** `cng`, `propane`, `hydrogen`, and `methanol` have `0` values, and were kept to avoid information loss.
# Data Dictionary

## Grain and conventions
The analysis view contains one row per jurisdiction (50 states and the District of Columbia). Counts represent registered vehicles in the source snapshot, not new sales. Fuel categories are treated as separate source categories; confirm their definitions against the original source documentation.

## Analysis view: `vehicle_analysis`

| Column | Type | Description |
|---|---|---|
| `state` | Text | State or District of Columbia. |
| `total_vehicle_count` | Whole number | Total registered vehicles in the jurisdiction. |
| `electric` | Whole number | Fully electric vehicle registrations. |
| `phev` | Whole number | Plug-in hybrid electric vehicle registrations. |
| `hev` | Whole number | Hybrid electric vehicle registrations. |
| `gasoline` | Whole number | Gasoline vehicle registrations. |
| `diesel` | Whole number | Diesel vehicle registrations. |
| `biodiesel` | Whole number | Biodiesel vehicle registrations. |
| `ethanol` | Whole number | Ethanol vehicle registrations. |
| `cng` | Whole number | Compressed natural gas vehicle registrations. |
| `propane` | Whole number | Propane vehicle registrations. |
| `hydrogen` | Whole number | Hydrogen vehicle registrations. |
| `methanol` | Whole number | Methanol vehicle registrations. |
| `unknown_fuel` | Whole number | Registrations with unknown fuel type. |

## Derived report measures

| Measure | Definition |
|---|---|
| Total Vehicles | Sum of `total_vehicle_count` in the current filter context. |
| Total EVs | Sum of `electric` in the current filter context. |
| EV Adoption | Total EVs / Total Vehicles. |
| Total PHEVs | Sum of `phev`. |
| PHEV Adoption | Total PHEVs / Total Vehicles. |
| Total HEVs | Sum of `hev`. |
| HEV Adoption | Total HEVs / Total Vehicles. |
| Gasoline Share | Sum of `gasoline` / Total Vehicles. |
| Biodiesel Share | Sum of `biodiesel` / Total Vehicles. |
| Ethanol Share | Sum of `ethanol` / Total Vehicles. |
| Hydrogen Share | Sum of `hydrogen` / Total Vehicles. |
| Other Fuels Market Share | Remaining fuel categories combined / Total Vehicles. |

Shares are stored as ratios and displayed as percentages. 

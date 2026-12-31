/*
Project: US Electric Vehicle Market Share Analysis
Database: PostgreSQL
Tool: pgAdmin 4
Objective: Analyze state-wise EV adoption, national
           market share, and vehicle fuel distribution.
*/

--Q1. Which state has the most electric vehicles?
SELECT state, electric
FROM vehicle_data
ORDER BY electric DESC
LIMIT 1;
--Ans. California

--Q.2 What is the total number of EVs across the US?
SELECT SUM(electric) AS total_ev_count
FROM vehicle_data;
-- Ans. 3,555,900

-- Q.3 Which are the top 5 states by EV count?
SELECT state, electric
FROM vehicle_data
ORDER BY electric DESC
LIMIT 5;
-- Ans. California, Florida, Texas, Washington, New Jersey

-- Q.4 What is the total number of vehicles in each state?
SELECT state,
	electric+phev+hev+biodiesel+ethanol+cng+propane+hydrogen+methanol+gasoline+diesel+unknown_fuel AS total_vehicle_count
FROM vehicle_data;

--Q.5 What percentage of each state's vehicles are electric?
WITH vehicle_totals AS (
	SELECT state, electric,
		-- can add COALESCE(electric, 0) + COALESCE(phev, 0) + COALESCE(hev, 0) ... to avoid NULL value error
		electric+phev+hev+biodiesel+ethanol+cng+propane+hydrogen+methanol+gasoline+diesel+unknown_fuel AS total_vehicles
	FROM vehicle_data
)
SELECT state,
	-- can add NULLIF(total_vehicles, 0) to avoid devided by O error
	ROUND(100.0*electric/total_vehicles, 2) AS ev_adoption_pct
FROM vehicle_totals ;

--Q.6 Which state has the highest EV market share?
WITH vehicle_totals AS (
	SELECT state, electric,
		-- can add COALESCE(electric, 0) + COALESCE(phev, 0) + COALESCE(hev, 0) ... to avoid NULL value error
		electric+phev+hev+biodiesel+ethanol+cng+propane+hydrogen+methanol+gasoline+diesel+unknown_fuel AS total_vehicles
	FROM vehicle_data
)
SELECT state,
	-- can add NULLIF(total_vehicles, 0) to avoid devided by O error
	ROUND(100.0*electric/total_vehicles, 2) AS ev_adoption_pct
FROM vehicle_totals
ORDER BY 100.0*electric/total_vehicles DESC
LIMIT 1;

--Q.7 What is the national distribution of vehicles by fuel type?
SELECT SUM(electric) AS total_electric, SUM(phev) AS total_phev, SUM(hev) AS total_hev, 
	SUM(biodiesel) AS total_biodiesel, SUM(ethanol) AS total_ethanol,
	SUM(cng) AS total_cng, SUM(propane) AS total_propane, SUM(hydrogen) AS total_hydrogen, 
	SUM(methanol) AS total_methanol, SUM(gasoline) AS total_gasoline, 
	SUM(diesel) AS total_diesel, SUM(unknown_fuel) AS total_unknown_fuel
FROM vehicle_data;

--Q.8 Which states have above-average EV adoption?
WITH state_ev_shares AS (
	SELECT state, electric,
		electric+phev+hev+biodiesel+ethanol+cng+propane+hydrogen+methanol+gasoline+diesel+unknown_fuel AS total_units,
		100.0*electric/(electric+phev+hev+biodiesel+ethanol+cng+propane+hydrogen+methanol+gasoline+diesel+unknown_fuel) AS ev_adoption_pct
	FROM vehicle_data
)
SELECT state, electric, ROUND(ev_adoption_pct, 4)
FROM state_ev_shares
WHERE ev_adoption_pct > (
	SELECT AVG(ev_adoption_pct) FROM state_ev_shares
);

--Q.9 How do states rank by EV market share?
WITH vehicle_totals AS (
	SELECT state, electric, 
 		electric+phev+hev+biodiesel+ethanol+cng+propane+hydrogen+methanol+gasoline+diesel+unknown_fuel AS total_vehicle_count
	FROM vehicle_data
),
state_ev_rankings AS (
	SELECT state, electric,
		ROUND(100.0*electric/total_vehicle_count, 4) AS state_ev_adoption_pct,
		RANK() OVER(ORDER BY 
				100.0*electric/total_vehicle_count
				DESC) AS rnk
	FROM vehicle_totals
)
SELECT state, electric, state_ev_adoption_pct, rnk AS ev_adoption_rank
FROM state_ev_rankings
ORDER BY rnk;

--Q.10 What percentage of US EVs are registered in each state?
SELECT state, electric,
	ROUND(100.0*electric/NULLIF(SUM(electric) OVER(), 0), 4) AS national_ev_share_pct
FROM vehicle_data
ORDER BY national_ev_share_pct DESC;

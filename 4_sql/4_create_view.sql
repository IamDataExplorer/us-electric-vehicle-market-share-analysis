CREATE OR REPLACE VIEW vehicle_analysis AS
SELECT
    state,
    electric,
    phev,
    hev,
    biodiesel,
    ethanol,
    cng,
    propane,
    hydrogen,
    methanol,
    gasoline,
    diesel,
    unknown_fuel,
    electric + phev + hev + biodiesel +
    ethanol + cng + propane + hydrogen +
    methanol + gasoline + diesel +
    unknown_fuel AS total_vehicle_count
FROM vehicle_data;
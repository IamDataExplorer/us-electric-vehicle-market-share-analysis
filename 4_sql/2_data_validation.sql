-- validate the data

SELECT * FROM vehicle_data;

-- check # rows
SELECT COUNT(*) FROM vehicle_data;

-- check for duplicates
SELECT state, COUNT(*)
FROM vehicle_data
GROUP BY state
HAVING COUNT(*) > 1;

-- check for missing values in important columns
SELECT * 
FROM vehicle_data
WHERE state IS NULL
	OR electric IS NULL
	OR phev IS NULL
	OR hev IS NULL
	OR gasoline IS NULL;
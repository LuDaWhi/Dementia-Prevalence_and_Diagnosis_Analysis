-- Database, Table, and View Creation:
---- Create the dementia table, add columns, and set constraints.

CREATE TABLE dementia(
INDICATOR VARCHAR(100) NOT NULL,
ORG_TYPE VARCHAR(50) NOT NULL,
ORG_CODE VARCHAR(10) NOT NULL,
ONS_CODE VARCHAR(20) NOT NULL,
NAME VARCHAR(200) NOT NULL,
ACH_DATE TIMESTAMP NOT NULL,
MEASURE VARCHAR(50) NOT NULL,
VALUE NUMERIC NOT NULL,
DQ VARCHAR(10)
);

---- Retrieve all information in the dementia table.
---- The table currently contains no data, so the only the column names will be returned.

SELECT *
FROM dementia;

---- Import the dementia_data_march_26_clean.csv file to the dementia table.
---- Import all the columns, set the first row as the header, and set the delimiter to ','.

---- Retrieve all information in the dementia table.

SELECT *
FROM dementia;

---- Create a view containing the columns and values that are relevant to the research question.
CREATE VIEW icb_dementia_long AS
SELECT org_type, name, ach_date, measure, value
FROM dementia
WHERE org_type IN ('COUNTRY_RESPONSIBILITY', 'ICB')
AND ach_date = '2026-03-31'
AND measure IN ('DEMENTIA_ESTIMATE_65_PLUS', 'DEMENTIA_REGISTER_65_PLUS', 'DIAG_RATE_65_PLUS')
ORDER BY org_type, name;

---- Retrieve all information in the icb_dementia_long view.
---- There should 43 organisations (England and 42 different ICBs), each with 3 different measures, 
---- meaning there should be a total of 129 rows in this view (43 organisations * 3 measures).

SELECT *
FROM icb_dementia_long;

---- Create a view containing one row per organisation.

CREATE VIEW icb_dementia_wide AS
SELECT 
	name, 
	MAX(CASE 
		WHEN measure = 'DEMENTIA_ESTIMATE_65_PLUS' 
		THEN value 
		END) AS estimated_cases, 
	MAX(CASE
		WHEN measure = 'DEMENTIA_REGISTER_65_PLUS'
		THEN value
		END) AS diagnosed_cases,
	MAX(CASE
		WHEN measure = 'DIAG_RATE_65_PLUS'
		THEN value
		END) AS diagnosis_rate
FROM icb_dementia_long
GROUP BY name
ORDER BY name;

---- Retrieve all information in the icb_dementia_wide view.
---- There should be 43 rows (1 per organisation name).

SELECT *
FROM icb_dementia_wide;

---- Create a view containing the diagnosis gap (count) and diagnosis gap (%).

CREATE VIEW icb_dementia_analytical AS
SELECT
	*,
	ROUND(estimated_cases - diagnosed_cases, 0) AS diagnosis_gap_count,
	ROUND(100 - diagnosis_rate, 1) AS diagnosis_gap_percentage
FROM icb_dementia_wide;

---- Retrieve all information in the icb_dementia_analytical view.
---- There should be 43 rows (1 per organisation name) and 6 columns.

SELECT *
FROM icb_dementia_analytical;
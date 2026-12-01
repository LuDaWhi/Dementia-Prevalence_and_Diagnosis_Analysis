-- Exploratory Data Analysis: The National Picture:
---- What is the estimated number of people aged 65 and over living with dementia in England?

SELECT name, ROUND(estimated_cases, 0)
FROM icb_dementia_analytical
WHERE name = 'ENGLAND';

---- How many people aged 65 and over have recorded dementia diagnoses in England?

SELECT name, diagnosed_cases
FROM icb_dementia_analytical
WHERE name = 'ENGLAND';

---- What is the dementia diagnosis rate for people aged 65 and over in England?

SELECT name, diagnosis_rate
FROM icb_dementia_analytical
WHERE name = 'ENGLAND';

SELECT name, ROUND((diagnosed_cases / estimated_cases) * 100, 1) AS diagnosis_rate
FROM icb_dementia_analytical
WHERE name = 'ENGLAND';

---- What is the dementia diagnosis gap (count) for people aged 65 and over in England?

SELECT name, diagnosis_gap_count
FROM icb_dementia_analytical
WHERE name = 'ENGLAND';

---- What is the dementia diagnosis gap (percentage) for people aged 65 and over in England?

SELECT name, diagnosis_gap_percentage
FROM icb_dementia_analytical
WHERE name = 'ENGLAND';

-- Exploratory Data Analysis: Geographical Variation:
---- Which five ICBs have the highest estimated numbers of people aged 65 and over living with dementia, and what 
---- are those numbers?

SELECT name, ROUND(estimated_cases, 0) AS estimated_cases
FROM icb_dementia_analytical
WHERE name != 'ENGLAND'
ORDER BY estimated_cases DESC
LIMIT 5;

---- Which five ICBs have the lowest estimated numbers of people aged 65 and over living with dementia, and what 
---- are those numbers?

SELECT name, ROUND(estimated_cases, 0) AS estimated_cases
FROM icb_dementia_analytical
WHERE name != 'ENGLAND'
ORDER BY estimated_cases ASC
LIMIT 5;

---- Which five ICBs have the highest numbers of people aged 65 and over with recorded dementia diagnoses, and 
---- what are those numbers?

SELECT name, diagnosed_cases
FROM icb_dementia_analytical
WHERE name != 'ENGLAND'
ORDER BY diagnosed_cases DESC
LIMIT 5;

---- Which five ICBs have the lowest numbers of people aged 65 and over with recorded dementia diagnoses, and 
---- what are those numbers?

SELECT name, diagnosed_cases
FROM icb_dementia_analytical
WHERE name != 'ENGLAND'
ORDER BY diagnosed_cases ASC
LIMIT 5;

---- Which five ICBs have the highest dementia diagnosis rates for people aged 65 and over living with dementia, 
---- and what are those rates?

SELECT name, diagnosis_rate
FROM icb_dementia_analytical
WHERE name != 'ENGLAND'
ORDER BY diagnosis_rate DESC
LIMIT 5;

---- Which five ICBs have the lowest dementia diagnosis rates for people aged 65 and over living with dementia, 
---- and what are those rates?

SELECT name, diagnosis_rate
FROM icb_dementia_analytical
WHERE name != 'ENGLAND'
ORDER BY diagnosis_rate ASC
LIMIT 5;

---- Which five ICBs have the lowest dementia diagnosis gaps (counts) for people aged 65 and over, and what are 
---- those gaps?

SELECT name, diagnosis_gap_count
FROM icb_dementia_analytical
WHERE name != 'ENGLAND'
ORDER BY diagnosis_gap_count ASC
LIMIT 5;

---- Which five ICBs have the highest dementia diagnosis gaps (counts) for people aged 65 and over, and what are 
---- those gaps?

SELECT name, diagnosis_gap_count
FROM icb_dementia_analytical
WHERE name != 'ENGLAND'
ORDER BY diagnosis_gap_count DESC
LIMIT 5;

---- Which ICB locations have dementia diagnosis gaps (percentages) that are larger than the national average?

SELECT name, diagnosis_gap_percentage
FROM icb_dementia_analytical
WHERE diagnosis_gap_percentage >
(SELECT diagnosis_gap_percentage
FROM icb_dementia_analytical
WHERE name = 'ENGLAND')
ORDER BY diagnosis_gap_percentage DESC;
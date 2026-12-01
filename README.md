# 🧠 Analysis of the Gaps between Estimated Dementia Prevalence and Recorded Diagnoses in England in March 2026

## 📌 Executive Summary
This project analyses estimated dementia prevalence, recorded diagnoses, and diagnosis rates to determine which NHS Integrated Care Board (ICB) locations in England had the largest and smallest diagnostic gaps at year-end 31st March 2026. The findings indicate that two ICB locations had particularly high diagnostic performance levels, due to their high numbers of recorded diagnoses and low diagnosis gaps. Meanwhile, four other ICB locations also had high numbers of recorded diagnoses, but high diagnosis gaps, suggesting that despite their high numbers of recorded diagnoses in real terms, they were diagnosing relatively low percentages of their older adult populations. Based on these insights, the project recommends engaging with the dementia leads of the ICBs in question to understand local challenges and/or performance issues and to support the sharing of learning/ best practices.

---

## 📁 Project Files
- `pcdem-nhs-rate-mar-2026.csv` — Original dataset
- `PCDD-2526-data-dictionary.xlsx` — Metadata for original dataset
- `dementia_data_march_26_clean.csv` — Cleaned dataset
- `Database, Table, and View Creation.sql` — SQL query
- `View – icb_dementia_analytical` — Query results
- `Exploratory Data Analysis.sql` — SQL query
- `Technical Report.pdf` — Methodology, query results, and recommendations for future analyses

---

## ❓ Business Problem / Opportunity
The number of people estimated to be living with dementia differs from the number with recorded diagnoses. Furthermore, the gap between prevalence and diagnoses varies across England. By identifying where the largest and smallest diagnosis gaps exist, dementia charities could gain a greater understanding of geographic variation in diagnosed populations and areas where unmet need may exist. The charities could then use this understanding to better target their support and resources, including advocacy, awareness raising, and engagement with NHS policymakers, commissioners and service providers.

---

## 🔬 Research Question
Which ICB locations in England exhibited the largest and smallest gaps between estimated dementia prevalence and recorded diagnoses for people aged 65 and over at the end of March 2026?

---

## 🔬 Methodology
Microsoft Excel Workflow:
- Inspected the data to determine its suitability for use in the analysis.
- Changed the data types of the ‘ACH_DATE’ column values from numbers to dates, so they could be successfully imported into a SQL table.

SQL Workflow:
- Created a table, added columns, and set constraints. Imported the clean CSV file. Created views (long, wide, and analytical), then exported the analytical view.
- Queried the analytical view to answer analytical questions.

---

## 🛠️ Tools and Skills Used
- Excel: inspected and prepared the data for importing to SQL.
- SQL: created a database and a table, imported the data, created views, and queried and analysed the data.

---

## 📊 Insights

### The National Picture of Dementia Prevalence and Diagnoses

An estimated 751,551 people aged 65 and over are living with dementia in England. 498,122 have recorded diagnoses (on the national dementia register), meaning the diagnosis rate is 66.3%. The gap between the estimated prevalence and recorded diagnoses (the ‘diagnosis gap’) is 253,429 people (or 33.7% of the estimated cases).

---

### Estimated Dementia Prevalence and Recorded Diagnoses by ICB Location

The five ICB locations with the highest estimated numbers of people aged 65 and over living with dementia are as follows:

<img width="886" height="362" alt="image" src="https://github.com/user-attachments/assets/7dcc0cdb-2ad2-48d5-a55e-19c16dd923a0" />

The five ICB locations with the lowest estimated numbers of people aged 65 and over living with dementia are as follows:

<img width="886" height="354" alt="image" src="https://github.com/user-attachments/assets/1bc66173-e89f-4eac-bb17-6a986960cd00" />

The five ICB locations with the highest estimated cases are also the five with the highest recorded diagnoses. Meanwhile, the five ICB locations with the lowest estimated cases are also the five with the lowest recorded diagnoses. This may suggest that the distribution of recorded diagnoses broadly aligns with the estimated prevalence across ICB locations. However, comparison of each ICB's ranking for estimated cases and recorded diagnoses would be required to confirm this.

---

### Dementia Diagnosis Rates by ICB Location

The five ICB locations with the highest diagnosis rates for people aged 65 and over living with dementia are as follows:

<img width="886" height="292" alt="image" src="https://github.com/user-attachments/assets/fc8daac7-7f38-4877-afa3-e3700af9d54b" />

NHS Greater Manchester ICB is the only location which features in the top five list of ICBs for both recorded diagnoses and diagnosis rates.

This suggests that North East and North Cumbria ICB, NHS Cheshire and Merseyside ICB, NHS Sussex ICB, and NHS West Yorkshire ICB are diagnosing the most people aged 65 and over in real terms, but that they are diagnosing lower percentages of their local older adult populations than some of the other ICBs are.

The five ICB locations with the lowest diagnosis rates for people aged 65 and over living with dementia are as follows:

<img width="886" height="345" alt="image" src="https://github.com/user-attachments/assets/af551c07-5bae-4751-b4df-19d719f57399" />

NHS Somerset ICB is the only location which features in the bottom five list of ICBs for both recorded diagnoses and diagnosis rates.

This suggests that NHS Shropshire, Telford, and Wrekin ICB, NHS Frimley ICB, NHS Northamptonshire ICB, and NHS Cornwall and The Isles of Scilly ICB are diagnosing the least people aged 65 and over in real terms, but that they are diagnosing higher percentages of their local older adult populations than some of the other ICBs are.

---

### Dementia Diagnosis Gaps by ICB Location

The five ICB locations with the lowest diagnosis gaps (counts) for people aged 65 and over are as follows:

<img width="886" height="279" alt="image" src="https://github.com/user-attachments/assets/d4211091-2033-400a-b33a-81a923599383" />

NHS Bristol, North Somerset, and South Gloucestershire ICB features in both the top five list of ICBs for diagnosis rates and the bottom five list of ICBs for diagnosis gaps (counts). This suggests that the ICB location has high diagnostic performance in real terms, as they have one of the highest numbers of recorded diagnoses and one of the lowest estimated numbers of undiagnosed cases in England.

The five ICB locations with the highest diagnosis gaps (counts) for people aged 65 and over are as follows:

<img width="886" height="352" alt="image" src="https://github.com/user-attachments/assets/74536739-aba4-49f1-b4ec-24109032bea8" />

NHS North East and North Cumbria ICB, NHS Cheshire and Merseyside ICB, and NHS Sussex ICB feature in the top five lists for estimated cases, recorded diagnoses, and diagnosis gaps (counts). This suggests that these locations are diagnosing the most people aged 65 and over in real terms, but that they are diagnosing lower percentages of their local older adult populations than some of the other ICBs are.

---

### ICB Locations’ Dementia Diagnosis Gaps compared with the National Average:

22 of the total 42 ICB locations (52.4%) have larger diagnosis gaps (percentages) than the national average of 33.7%.

<img width="886" height="755" alt="image" src="https://github.com/user-attachments/assets/0fa4aa97-b30a-4e8a-bdf4-f4eb707c9d73" />

---

## 🎯 Recommendations

Engage with the dementia leads of NHS Greater Manchester ICB (high recorded diagnoses and a low diagnosis gap), NHS Bristol, North Somerset, and South Gloucestershire ICB (a high diagnosis rate and a low diagnosis gap), NHS Shropshire, Telford, and Wrekin ICB, NHS Frimley ICB, NHS Northamptonshire ICB, and NHS Cornwall and The Isles of Scilly ICB (low estimated prevalences, low recorded diagnoses, and high diagnosis rates). They might be able to share learning/ best practices that could be implemented in other ICB locations.

Engage with the dementia leads of NHS North East and North Cumbria ICB, NHS Cheshire and Merseyside ICB, NHS Sussex ICB, NHS West Yorkshire ICB (high estimated prevalences, high recorded diagnoses, and high diagnosis gaps), and NHS Somerset ICB (a low estimated prevalence, low recorded diagnoses, and a low diagnosis rate). They may be able to share details of local challenges and/or performance issues and may benefit from learning/ best practices provided by higher-performing ICB locations.

Perform a time-series analysis of the diagnosis gaps of the 22 ICBs with higher gap percentages than the national average, covering the financial year 2025/26. Identify the ICB locations that performed significantly better or worse from the beginning to the end of the year, and those whose performance was relatively stable, then use the results of the analysis to support discussions with dementia leads.

# Melbourne Public Transport Patronage Analysis

## Business Question
Which stations and transport modes show the strongest/weakest 
patronage trends, and what does that suggest about where to 
prioritize service investment?

## Data Source
Real, publicly published Victorian Government open data 
(opendata.transport.vic.gov.au) 

## Approach
- Loaded raw CSVs into MySQL, reshaped one wide-format table into 
  long format using UNION ALL
- Standardized inconsistent mode naming across datasets using a 
  lookup table joined via JOIN
- Used subqueries and joins to calculate month-on-month and 
  year-on-year growth, and to rank stations by patronage per year
- Used GROUP BY / aggregation to summarise patronage by mode and day type

## Key Findings

1. Top 10 busiest stations by financial year — <img width="321" height="232" alt="image" src="https://github.com/user-attachments/assets/9e83fbda-1c99-40cf-ac0f-4c1b377bc679" />
<img width="315" height="236" alt="image" src="https://github.com/user-attachments/assets/6cb82aa5-c8b9-4cff-9507-61a4eb1b6481" />
<img width="316" height="232" alt="image" src="https://github.com/user-attachments/assets/9c010280-8714-4ba8-b725-45d3708f6f5d" />

2. Stations with strongest YoY growth — <img width="571" height="232" alt="image" src="https://github.com/user-attachments/assets/afe4488e-25e7-43d7-b914-9c986370214f" />
 
3. Mode-level month-on-month trends —
<img width="452" height="232" alt="image" src="https://github.com/user-attachments/assets/84afb65d-5c90-4492-87b6-40f13fc65dc5" />
<img width="446" height="235" alt="image" src="https://github.com/user-attachments/assets/073329ce-7df5-49f4-9df5-041549d68d69" />
<img width="447" height="232" alt="image" src="https://github.com/user-attachments/assets/c8e56ea4-61ac-4f1a-80ea-50d0654ec56d" />
<img width="450" height="235" alt="image" src="https://github.com/user-attachments/assets/d1111a83-022e-4b93-bb94-fcd3d9a033ca" />
<img width="446" height="237" alt="image" src="https://github.com/user-attachments/assets/fba1b563-7fc7-4af1-9f47-46429abd0b0f" />


## Data Quality Notes
- Mode naming was inconsistent across source files 
  ("Metropolitan Train" vs "MetroTrain") — resolved with a mapping table
- One mode (V/Line Coach) had no equivalent in one dataset
- fin_year stored as text, not a proper date — sorts correctly here 
  but flagged as a limitation

## Status
Work in progress —> planned next: Work in progress. Planned next steps:
- Add regional train station patronage data for a metro vs. regional comparison
- Extend YoY analysis with more financial years as new data is published
- Build a simple Power BI dashboard on top of the key queries

## Tools
MySQL 8.0

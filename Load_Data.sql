
LOAD DATA LOCAL INFILE '/Users/mrana/OneDrive/Documents/SQL_Project/monthly_average_patronage_by_day_type_and_by_mode.csv'
INTO TABLE patronage_daily_by_type
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(year, month, month_name, day_of_week, day_type, mode, pax_daily);

LOAD DATA LOCAL INFILE '/Users/mrana/OneDrive/Documents/SQL_Project/annual_metropolitan_train_station_entries_fy_2024_2025.csv'
INTO TABLE station_patronage_annual
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(fin_year, stop_id, stop_name, stop_lat, stop_long, pax_annual, pax_weekday, 
 pax_norm_weekday, pax_sch_hol_weekday, pax_saturday, pax_sunday, 
 pax_pre_am_peak, pax_am_peak, pax_interpeak, pax_pm_peak, pax_pm_late);
 
LOAD DATA LOCAL INFILE '/Users/mrana/OneDrive/Documents/SQL_Project/annual_metropolitan_train_station_entries_fy_2023_2024.csv'
INTO TABLE station_patronage_annual
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(fin_year, stop_id, stop_name, stop_lat, stop_long, pax_annual, pax_weekday, 
 pax_norm_weekday, pax_sch_hol_weekday, pax_saturday, pax_sunday, 
 pax_pre_am_peak, pax_am_peak, pax_interpeak, pax_pm_peak, pax_pm_late);
 
LOAD DATA LOCAL INFILE '/Users/mrana/OneDrive/Documents/SQL_Project/annual_metropolitan_train_station_entries_fy_2022_2023.csv'
INTO TABLE station_patronage_annual
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(fin_year, stop_id, stop_name, stop_lat, stop_long, pax_annual, pax_weekday, 
 pax_norm_weekday, pax_sch_hol_weekday, pax_saturday, pax_sunday, 
 pax_pre_am_peak, pax_am_peak, pax_interpeak, pax_pm_peak, pax_pm_late);
 
 CREATE TABLE staging_patronage_wide (
    row_id INT, year INT, month INT, month_name VARCHAR(10),
    metro_train BIGINT, metro_tram BIGINT, metro_bus BIGINT,
    vline_train BIGINT, vline_coach BIGINT, regional_bus BIGINT
);

LOAD DATA LOCAL INFILE '/Users/mrana/OneDrive/Documents/SQL_Project/monthly_patronage_by_mode.csv'
INTO TABLE staging_patronage_wide
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

INSERT INTO patronage_monthly (year, month, month_name, mode, patronage)
SELECT year, month, month_name, 'Metropolitan Train', metro_train FROM staging_patronage_wide
UNION ALL
SELECT year, month, month_name, 'Metropolitan Tram', metro_tram FROM staging_patronage_wide
UNION ALL
SELECT year, month, month_name, 'Metropolitan Bus', metro_bus FROM staging_patronage_wide
UNION ALL
SELECT year, month, month_name, 'V/Line Train', vline_train FROM staging_patronage_wide
UNION ALL
SELECT year, month, month_name, 'V/Line Coach', vline_coach FROM staging_patronage_wide
UNION ALL
SELECT year, month, month_name, 'Regional Bus', regional_bus FROM staging_patronage_wide;
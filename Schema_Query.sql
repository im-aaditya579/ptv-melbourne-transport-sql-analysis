CREATE TABLE patronage_monthly (
    id INT AUTO_INCREMENT PRIMARY KEY,
    year INT NOT NULL,
    month INT NOT NULL,
    month_name VARCHAR(10),
    mode VARCHAR(30) NOT NULL,   -- 'Metropolitan Train', 'Metropolitan Tram', etc.
    patronage BIGINT NOT NULL
);

CREATE TABLE patronage_daily_by_type (
    id INT AUTO_INCREMENT PRIMARY KEY,
    year INT NOT NULL,
    month INT NOT NULL,
    month_name VARCHAR(10),
    day_of_week VARCHAR(10),
    day_type VARCHAR(40),        -- 'School Holiday Weekday', 'Normal Weekday', etc.
    mode VARCHAR(30) NOT NULL,   -- 'MetroBus', 'MetroTrain', etc.
    pax_daily BIGINT NOT NULL
);

CREATE TABLE station_patronage_annual (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fin_year VARCHAR(10) NOT NULL,   -- eg 'FY24-25'
    stop_id INT NOT NULL,
    stop_name VARCHAR(100) NOT NULL,
    stop_lat DECIMAL(10,8),
    stop_long DECIMAL(11,8),
    pax_annual BIGINT,
    pax_weekday INT,
    pax_norm_weekday INT,
    pax_sch_hol_weekday INT,
    pax_saturday INT,
    pax_sunday INT,
    pax_pre_am_peak INT,
    pax_am_peak INT,
    pax_interpeak INT,
    pax_pm_peak INT,
    pax_pm_late INT
);
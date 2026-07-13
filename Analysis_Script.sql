-- Analysis --

-- MoM Growth -- 
SELECT
    m.standard_mode,
    p.year,
    p.month,
    p.patronage,
    LAG(p.patronage) OVER (
        PARTITION BY m.standard_mode ORDER BY p.year, p.month
    ) AS prev_month_patronage,
    ROUND(
        (p.patronage - LAG(p.patronage) OVER (PARTITION BY m.standard_mode ORDER BY p.year, p.month))
        / LAG(p.patronage) OVER (PARTITION BY m.standard_mode ORDER BY p.year, p.month) * 100
    , 2) AS mom_growth_pct
FROM patronage_monthly p
JOIN mode_mapping m ON p.mode = m.raw_mode
ORDER BY m.standard_mode, p.year, p.month;

-- Top 10 busiest staion per Financial Year --
WITH ranked_stations AS (
    SELECT
        fin_year,
        stop_name,
        pax_annual,
        RANK() OVER (PARTITION BY fin_year ORDER BY pax_annual DESC) AS rank_in_year
    FROM station_patronage_annual
)
SELECT *
FROM ranked_stations
WHERE rank_in_year <= 10
ORDER BY fin_year, rank_in_year;

-- YoY growth --
WITH station_yoy AS (
    SELECT
        stop_name,
        fin_year,
        pax_annual,
        LAG(pax_annual) OVER (
            PARTITION BY stop_name ORDER BY fin_year
        ) AS prev_year_pax
    FROM station_patronage_annual
)
SELECT
    stop_name,
    fin_year,
    pax_annual,
    prev_year_pax,
    ROUND((pax_annual - prev_year_pax) / prev_year_pax * 100, 2) AS yoy_growth_pct
FROM station_yoy
WHERE prev_year_pax IS NOT NULL
ORDER BY yoy_growth_pct DESC
LIMIT 20;

-- 3 months rolling patronage by mode --
SELECT
    m.standard_mode,
    p.year,
    p.month,
    p.patronage,
    ROUND(AVG(p.patronage) OVER (
        PARTITION BY m.standard_mode
        ORDER BY p.year, p.month
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ), 0) AS rolling_3mo_avg
FROM patronage_monthly p
JOIN mode_mapping m ON p.mode = m.raw_mode
ORDER BY m.standard_mode, p.year, p.month;

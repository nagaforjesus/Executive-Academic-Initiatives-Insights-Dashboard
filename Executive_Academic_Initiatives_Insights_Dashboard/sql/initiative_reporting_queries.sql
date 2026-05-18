-- Executive Academic Initiatives Insights Dashboard
-- Sample SQL queries for strategic academic initiative reporting

-- 1. Initiative KPI performance summary
SELECT
    initiative_name,
    ROUND(AVG(target_kpi), 2) AS avg_target_kpi,
    ROUND(AVG(actual_kpi), 2) AS avg_actual_kpi,
    ROUND(AVG(kpi_variance), 2) AS avg_kpi_variance,
    SUM(participants) AS total_participants,
    ROUND(AVG(budget_utilization_pct), 2) AS avg_budget_utilization_pct
FROM academic_initiatives_kpi_tracker
GROUP BY initiative_name
ORDER BY avg_kpi_variance ASC;

-- 2. At-risk initiative monthly records
SELECT
    initiative_name,
    reporting_month,
    target_kpi,
    actual_kpi,
    kpi_variance,
    budget_utilization_pct,
    participants,
    status
FROM academic_initiatives_kpi_tracker
WHERE status = 'At Risk'
ORDER BY kpi_variance ASC;

-- 3. Executive budget and performance view
SELECT
    initiative_name,
    reporting_month,
    budget_allocated,
    budget_spent,
    budget_utilization_pct,
    actual_kpi,
    target_kpi,
    status
FROM academic_initiatives_kpi_tracker
ORDER BY reporting_month, initiative_name;

select abs(max(case when fiscal_year = 2026 then metric_value end)-
       max(case when fiscal_year = 2025 then metric_value end)) as absolute_difference
from employee_metrics
where metric_name = 'training_hours'

select distinct date_part('year', bill_date) fiscal_year,
       sum(amount) total_spend,
       count(distinct svc_name) service_count
from cloud_costs
group by fiscal_year
order by fiscal_year

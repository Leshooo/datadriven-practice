select trim(endpoint) endpoint, 
       count(call_id) call_count,
       (sum(case when status = 200 then 1 else 0 end) *1.0 / count(call_id)*1.0) as success_rate,
       avg(latency) as avg_latency
from api_calls
group by endpoint
having call_count >=5
order by success_rate asc

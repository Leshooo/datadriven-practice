with maximum as (
  select *,
         (select max(dur_secs) from deploy_logs) maximum_dur,
         concat(svc_name,':', version, ' (deploy #',log_id,')') as full_identifier,
         max(dur_secs) max_dur
  from deploy_logs
  group by full_identifier
  )
select full_identifier,dur_secs 
from maximum
where dur_secs >= (maximum_dur -10)
order by dur_secs desc ,log_id asc

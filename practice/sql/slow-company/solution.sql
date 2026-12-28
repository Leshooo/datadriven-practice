select concat(svc_name,':', version, ' (deploy #',log_id,')') as full_identifier,
       dur_secs 
from deploy_logs
where dur_secs >= ((select max(dur_secs) from deploy_logs) -10)
order by dur_secs desc ,log_id asc

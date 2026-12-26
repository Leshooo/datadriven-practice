SELECT distinct author
from deploy_logs
where author ILIKE '%bob%' or author ILIKE '%Alice%'

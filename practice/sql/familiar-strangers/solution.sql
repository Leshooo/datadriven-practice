select distinct trim(
    case when rtrim(endpoint,'/') ilike '%/api/v1/auth%' then '/api/v1/auth'
         else rtrim(endpoint,'/') end ) as endpoint
from api_calls a 
union
select distinct trim(
    case when rtrim(endpoint,'/') ilike '%/api/v1/auth%' then '/api/v1/auth'
         else rtrim(endpoint,'/') end ) as endpoint
from rate_limits r

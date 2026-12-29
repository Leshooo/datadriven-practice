select 
100* (select count(token_id) from api_tokens where expires is null) / count(token_id) as perpetual_pct
from api_tokens

select query_id,
       ltrim(search_term) as search_term
from search_queries

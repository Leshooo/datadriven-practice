select u.age_bucket, sum(ai.revenue) as total_revenue
from ad_impressions as ai
inner join users as u
on ai.user_id = u.user_id
where u.age_bucket is not null
group by u.age_bucket 
order by total_revenue desc

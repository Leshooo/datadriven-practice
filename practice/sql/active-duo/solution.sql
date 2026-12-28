select u.username
from users u
left join transactions t
on u.user_id = t.user_id
left join user_sessions us
on u.user_id = us.user_id
group by u.username
having count(t.transaction_id)>= 1 and count(us.session_id) >=1
order by username asc

select e.employee_id,
       e.emp_name,
       e.department,
       u.email,
       u.account_status
from employees e
left join users u
on e.user_id = u.user_id
where u.email is not null and u.account_status is not null

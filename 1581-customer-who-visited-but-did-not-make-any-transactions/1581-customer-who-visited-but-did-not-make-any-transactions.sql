# Write your MySQL query statement below
select customer_id, count(customer_id) as count_no_trans
from Visits
left join transactions
on Visits.visit_id = Transactions.visit_id
Where transaction_id IS NULL
Group BY customer_id;
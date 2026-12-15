/* Write your PL/SQL query statement below */

    select request_at as "Day", round(SUM(CASE WHEN status <> 'completed' THEN 1 ELSE 0 END) / COUNT(*),2) as "Cancellation Rate" 
    from Trips t
    left join Users c
        on t.client_id = c.users_id
    left join Users d
        on t.driver_id = d.users_id 
    where c.banned = 'No' and d.banned = 'No' AND request_at BETWEEN '2013-10-01' AND '2013-10-03'
    group by request_at




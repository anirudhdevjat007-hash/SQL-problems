/* Write your PL/SQL query statement below */



select name from SalesPerson 
where name not in(
    select sp.name as name from SalesPerson sp
    right join (
            select o.order_id,c.name as company_name,c.com_id,o.sales_id from Orders o
            left join Company c
            on o.com_id= c.com_id
        ) oc
    on sp.sales_id = oc.sales_id
    WHERE oc.company_name = 'RED';
)
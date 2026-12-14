SELECT id AS "Id"
FROM (
    SELECT w.id,
           w.temperature,
           w.recordDate,
           LAG(temperature) OVER (
               ORDER BY recordDate
           ) AS yesterday_temp,
           LAG(recordDate) OVER (
               ORDER BY recordDate
           ) AS yesterday_date
    FROM Weather w
)
WHERE temperature > yesterday_temp
AND recordDate = yesterday_date + 1;
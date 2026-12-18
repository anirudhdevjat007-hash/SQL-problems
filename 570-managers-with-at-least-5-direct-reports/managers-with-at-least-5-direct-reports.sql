
SELECT name AS "name"
FROM (
    SELECT e1.name, COUNT(*) AS total
    FROM Employee e1
    JOIN Employee e2
    ON e1.id = e2.managerId
    GROUP BY e1.id, e1.name
    HAVING COUNT(*) >= 5
);

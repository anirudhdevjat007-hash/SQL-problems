SELECT id, num
FROM (
    SELECT id,
           COUNT(DISTINCT friend_id) AS num,
           ROW_NUMBER() OVER (
               ORDER BY COUNT(DISTINCT friend_id) DESC
           ) AS rn
    FROM (
        SELECT requester_id AS id, accepter_id AS friend_id
        FROM RequestAccepted

        UNION ALL

        SELECT accepter_id AS id, requester_id AS friend_id
        FROM RequestAccepted
    )
    GROUP BY id
)
WHERE rn = 1;
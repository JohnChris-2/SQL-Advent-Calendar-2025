-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

SELECT user_name, message_date, message_count
FROM (
    SELECT
        u.user_name,
        DATE(m.sent_at) AS message_date,
        COUNT(*) AS message_count,
        RANK() OVER (
            PARTITION BY DATE(m.sent_at)
            ORDER BY COUNT(*) DESC
        ) AS rnk
    FROM npn_messages m
    JOIN npn_users u
        ON m.sender_id = u.user_id
    GROUP BY u.user_name, DATE(m.sent_at)
)
WHERE rnk = 1;

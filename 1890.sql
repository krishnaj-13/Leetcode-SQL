SELECT 
    user_id, 
    IF(YEAR(time_stamp) = '2020', MAX(time_stamp), NULL) AS last_stamp
FROM (
    SELECT * 
    FROM Logins 
    WHERE YEAR(time_stamp) = '2020'
) a
GROUP BY user_id;

SELECT *
FROM Users
WHERE REGEXP_LIKE(email, '^[A-Za-z0-9_]+@[a-z]+\.com$', 'c');

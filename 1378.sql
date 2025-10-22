SELECT
    ei.unique_id,
    es.name
FROM Employees AS es
LEFT JOIN EmployeeUNI AS ei ON ei.id = es.id;

-- Get the wrong EmplCed data

SELECT EmplCed, EmplNombre
FROM HRM_Empleado
WHERE LEN(EmplCed) NOT BETWEEN 9 AND 10;

-- Using the OR operator:
-- WHERE LEN(EmplCed) < 9
--    OR LEN(EmplCed) > 10;

-- This query updates the EmplCed Cell
-- removing the '-' character when its length
-- <= 9

DECLARE @var_1 INT = 0;
DECLARE @var_2 NVARCHAR(MAX) = '';
DECLARE @var_temp NVARCHAR(MAX) = '';

BEGIN
    DECLARE CUR_Cursor CURSOR FOR
        SELECT IDEmpleado, EmplCed
        FROM HRM_Empleado
        WHERE EmplCed LIKE '%-%';

    OPEN CUR_Cursor;

    FETCH NEXT FROM CUR_Cursor
    INTO @var_1, @var_2;

    WHILE @@FETCH_STATUS = 0
    BEGIN

        -- Conditional: check if the cell
        -- meets the criteria
        SET @var_temp =
            CASE
                WHEN LEN(@var_2) <= 9
                    THEN REPLACE(@var_2, '-', '0')
                ELSE
                    REPLACE(@var_2, '-', '')
            END;

        -- Optional: review changes
        SELECT @var_1 AS IDEmpleado,
               @var_2 AS OriginalCedula,
               @var_temp AS NuevaCedula;

        -- Update: replaces the cell content
        -- with the fixed one
        UPDATE HRM_Empleado
        SET EmplCed = @var_temp
        WHERE IDEmpleado = @var_1;

        FETCH NEXT FROM CUR_Cursor
        INTO @var_1, @var_2;

    END;

    CLOSE CUR_Cursor;
    DEALLOCATE CUR_Cursor;
END;

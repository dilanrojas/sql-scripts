-- This function checks
-- the length of a given cell.
-- Returns 0 or 1 accordingly
CREATE FUNCTION dbo.IsCedulaLengthValid
(
    @Cedula NVARCHAR(50)
)
RETURNS BIT
AS
BEGIN
    DECLARE @Result BIT = 0;

    IF LEN(@Cedula) BETWEEN 9 AND 10
        SET @Result = 1;

    RETURN @Result;
END;
GO

-- Usage:
SELECT
    EmplCed,
    dbo.IsCedulaLengthValid(EmplCed) AS IsValid
FROM HRM_Empleado;

-- Simple SELECT & JOIN query

DECLARE @Nombre as NVARCHAR(MAX) = 'Granados'
DECLARE @TempTBL TABLE (ID int, Nombre NVARCHAR(MAX), Depto NVARCHAR(MAX), Puesto NVARCHAR(MAX))

INSERT INTO @TempTBL

	SELECT
		IDEmpleado,
		EmplNombre as 'Empleado Empresa',
		D.Descripcion as 'Departamento',
		P.Descripcion as 'Puesto'

	FROM
		dbo.HRM_Empleado as E

	INNER JOIN
		HRM_Depto as D ON E.EmplDepto = D.IdDepto

	INNER JOIN
		HRM_Puestos as P ON E.EmplPuesto = P.IdPuesto

	WHERE
		EmplNombre LIKE '%' + @Nombre + '%'

	ORDER by
		EmplNombre

SELECT * FROM @TempTBL

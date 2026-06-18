Declare @var_1 int = 0
Declare @var_2 NVARCHAR(MAX) = 0
Declare @var_temp NVARCHAR(MAX) = 0

BEGIN --INICIO principal
	DECLARE CUR_Cursor CURSOR FOR
	--CONSULTA PARA EL CURSOR--
	SELECT IDEmpleado, EmplCed
	FROM HRM_Empleado
	WHERE (EmplCed LIKE '%-%')

	OPEN CUR_Cursor 
	FETCH NEXT FROM CUR_Cursor 
	INTO @var_1, @var_2

	WHILE @@FETCH_STATUS = 0
	BEGIN --Inicio del recorrido del CURSOR

	--CONSULTAS
	SET @var_temp = REPLACE(@var_2, '-', '0')
	SELECT @var_1, @var_2, @var_temp

	FETCH NEXT FROM CUR_Cursor 
	INTO @var_1, @var_2
	
	END --Fin del recorrido del CURSOR
	CLOSE CUR_Cursor 
	DEALLOCATE CUR_Cursor 
END	--FIN principal

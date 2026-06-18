CREATE FUNCTION dbo.fn_ResumenCliente
(
    @NoCliente INT,
    @Mes INT,
    @Anio INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        c.Nombre + ' ' + c.Apellido1 + ' ' + c.Apellido2 AS Cliente,

        lActual.Lectura AS Monto,

        lActual.Lectura - ISNULL(lAnterior.Lectura, 0) AS Gasto,

        DATENAME(MONTH, DATEFROMPARTS(@Anio, @Mes, 1)) AS MesActual

    FROM ASD_Paja p

    INNER JOIN GEN_Clientes c
        ON p.NoCliente = c.IdCliente

    INNER JOIN ASD_Lecturas lActual
        ON p.NoPaja = lActual.NoPaja
        AND lActual.Mes = @Mes
        AND lActual.Anio = @Anio

    LEFT JOIN ASD_Lecturas lAnterior
        ON p.NoPaja = lAnterior.NoPaja
        AND (
            ( @Mes > 1
              AND lAnterior.Mes = @Mes - 1
              AND lAnterior.Anio = @Anio
            )
            OR
            ( @Mes = 1
              AND lAnterior.Mes = 12
              AND lAnterior.Anio = @Anio - 1
            )
        )

    WHERE c.IdCliente = @NoCliente
)

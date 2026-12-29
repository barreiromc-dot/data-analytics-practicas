USE Ventas_Tech_DB;
GO

-- Consulta 1: Vista base del proyecto (INNER JOIN)
-- Propósito: integrar las ventas con los datos de clientes, productos y categorías para analizar la facturación del negocio

SELECT c.id_cliente, c.nombre, c.ciudad,
v.fecha_venta, v.id_venta, v.cantidad, v.precio_unitario,
p.id_producto, p.nombre_producto,
cat.id_categoria, cat.nombre_categoria,
(v.cantidad * v.precio_unitario) AS total_venta
FROM dbo.clientes c
INNER JOIN dbo.ventas v ON c.id_cliente = v.id_cliente
INNER JOIN dbo.productos p ON v.id_producto = p.id_producto
INNER JOIN dbo.categorias cat ON p.id_categoria = cat.id_categoria;

-- Hallazgo: En marzo de 2024 se registraron 10 ventas por un total de $6.444, distribuidas entre 5 clientes.
-- El ticket promedio por venta fue de $644,40, con un promedio de 2 compras por cliente.
-- Estos indicadores permiten establecer una línea base para evaluar la evolución de la facturación y la frecuencia de compra.

-- Consulta 2: Clientes sin ventas (LEFT JOIN)
-- Propósito: identificar clientes registrados sin compras para que CRM pueda evaluar acciones de activación

SELECT c.nombre, c.email, c.fecha_registro
FROM dbo.clientes c
LEFT JOIN dbo.ventas v ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL;

-- Hallazgo: Los 5 clientes registrados realizaron compras. CRM no tiene clientes pendientes de activación por falta de compras en este conjunto de datos

-- Consulta 3: Productos sin ventas (LEFT JOIN)
-- Propósito: detectar productos del catálogo sin ventas para que el área de Producto evalúe su desempeño

SELECT p.nombre_producto, p.precio, cat.nombre_categoria
FROM dbo.productos p
LEFT JOIN dbo.ventas v ON p.id_producto = v.id_producto
INNER JOIN dbo.categorias cat ON cat.id_categoria = p.id_categoria
WHERE v.id_venta IS NULL;

-- Hallazgo: Los 6 productos del catálogo registraron ventas. El área de Producto no identifica artículos sin movimiento en los datos analizados

-- Consulta 4: Consolidado por períodos (UNION ALL)
-- Propósito: comparar la facturación de dos períodos de marzo para identificar diferencias en los ingresos

SELECT periodo, SUM(total) AS total_periodo
FROM (
	SELECT fecha_venta, (cantidad * precio_unitario) AS total, 'Periodo 1' AS periodo
	FROM dbo.ventas
	WHERE fecha_venta BETWEEN '2024-03-01' AND '2024-03-10'
	UNION ALL
	SELECT fecha_venta, (cantidad * precio_unitario) AS total, 'Periodo 2' AS periodo
	FROM dbo.ventas
	WHERE fecha_venta BETWEEN '2024-03-11' AND '2024-03-31'
) AS consolidado
GROUP BY periodo;

-- Hallazgo: El Periodo 1 registró una facturación de $3.620, superando al Periodo 2 ($2.824) por $796.
-- El 56,18% de la facturación mensual se concentró en los primeros 10 días de marzo.
-- Considerando la diferente duración de los períodos, la facturación promedio diaria disminuyó de $362 a $134,48 (-62,85%).
-- Se recomienda profundizar el análisis por cliente, producto y categoría para identificar los factores asociados a esta disminución.

-- Consulta 5: Facturación por ciudad y categoría
-- Propósito: identificar la distribución geográfica de la facturación y las categorías de mayor aporte en cada ciudad.

SELECT c.ciudad, cat.nombre_categoria,
    SUM(v.cantidad * v.precio_unitario) AS total_facturacion
FROM dbo.clientes c
INNER JOIN dbo.ventas v ON c.id_cliente = v.id_cliente
INNER JOIN dbo.productos p ON v.id_producto = p.id_producto
INNER JOIN dbo.categorias cat ON p.id_categoria = cat.id_categoria
GROUP BY c.ciudad, cat.nombre_categoria
ORDER BY total_facturacion DESC;

-- Hallazgo: Buenos Aires y Tucumán concentran el 73,56% de la facturación total, con ingresos de $2.640 y $2.100 respectivamente.
-- Computación es la categoría de mayor aporte, representando el 76,82% de la facturación total ($4.950).
-- Los resultados evidencian una elevada concentración geográfica y por categoría de producto.
-- Se recomienda monitorear esta concentración y evaluar oportunidades de diversificación en otras ciudades y categorías.

-- Limitaciones del análisis y oportunidades de mejora:
-- La tabla ventas no dispone de un campo que identifique el canal de venta.
-- Se propone incorporar esta dimensión al modelo de datos para futuros análisis.
-- Esto permitiría evaluar la facturación, el volumen de ventas y el ticket promedio por canal, identificando oportunidades de mejora.
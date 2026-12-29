# RetailPro — Análisis de desempeño comercial

## Descripción del proyecto

Este proyecto forma parte del curso de Data Analytics de Coderhouse y tiene como objetivo analizar el desempeño comercial de RetailPro utilizando SQL Server y Power BI.

El análisis busca identificar oportunidades de mejora, comprender el comportamiento de compra de los clientes y generar información relevante para la toma de decisiones de negocio.

## Objetivo del proyecto

Analizar qué categorías de productos explican la caída de ventas de RetailPro durante el último trimestre en la **Región Norte** y qué factores comerciales y de comportamiento de compra podrían estar asociados a esta disminución.

El proyecto busca responder las siguientes preguntas de negocio:

- ¿Cómo evolucionan la facturación, las unidades vendidas, los clientes compradores activos y el ticket promedio?
- ¿Qué regiones, ciudades y segmentos de clientes presentan las mayores variaciones en ventas?
- ¿La caída de la facturación se relaciona con una menor cantidad de unidades vendidas, una reducción de clientes compradores o cambios en el valor de las compras?
- ¿Qué productos y categorías concentran los ingresos?
- ¿Qué oportunidades de mejora comercial pueden identificarse a partir del comportamiento de compra?

## Herramientas y tecnologías

- **Microsoft SQL Server:** gestión de bases de datos y consultas SQL.
- **SQL Server Management Studio (SSMS):** desarrollo y ejecución de scripts SQL.
- **Power Query:** preparación, limpieza y transformación de datos.
- **Microsoft Power BI:** modelado de datos, visualización y análisis interactivo.
- **DAX:** desarrollo de medidas e indicadores comerciales.
- **GitHub:** documentación, organización y control de versiones del proyecto.

## Base de datos

Para las prácticas de SQL se utiliza la siguiente base de datos:

- **Nombre:** `Ventas_Tech_DB`
- **Motor:** Microsoft SQL Server
- **Tablas:** `clientes`, `productos`, `categorias` y `ventas`

### Modelo relacional

| Tabla | Descripción | Campo de identificación |
| --- | --- | --- |
| `clientes` | Información de los clientes. | `id_cliente` |
| `productos` | Información del portafolio de productos. | `id_producto` |
| `categorias` | Clasificación de los productos. | `id_categoria` |
| `ventas` | Registros de ventas, fechas, cantidades y precios unitarios. | `id_venta` |

Las consultas integran la información mediante las siguientes relaciones lógicas:

```mermaid
erDiagram
    clientes ||--o{ ventas : id_cliente
    productos ||--o{ ventas : id_producto
    categorias ||--o{ productos : id_categoria
```

La tabla `ventas` constituye el eje del análisis comercial y se vincula con la información descriptiva de clientes, productos y categorías.

Las cardinalidades y restricciones físicas deben confirmarse mediante el script de creación de las tablas.

El modelo de cuatro tablas corresponde al entorno de prácticas SQL y debe diferenciarse del conjunto de datos utilizado para el desarrollo del modelo en Power BI.

## Indicadores clave de desempeño (KPIs)

| Indicador | Definición | Metodología de cálculo |
| --- | --- | --- |
| Facturación total | Importe total de las ventas del período analizado. | Suma de cantidad por precio unitario. |
| Unidades vendidas | Volumen total de productos vendidos. | Suma de cantidades. |
| Clientes compradores activos | Clientes únicos que realizaron compras durante el período. | Recuento distinto de clientes compradores. |
| Ticket promedio por compra | Importe promedio de cada compra. | Facturación total dividida por la cantidad de compras únicas. |

Los indicadores se complementarán con variaciones porcentuales respecto de períodos comparables para identificar cambios en el desempeño comercial.

Para calcular correctamente el ticket promedio es necesario validar la granularidad de los registros y confirmar que el identificador utilizado corresponda a una compra única.

## Metodología de trabajo

1. **Definición del problema:** identificación de los objetivos de negocio y preguntas de análisis.
2. **Modelado de datos:** diseño de tablas, relaciones, claves y normalización.
3. **Análisis exploratorio con SQL:** selección, filtrado, agregación e integración de información.
4. **Preparación de datos con Power Query:** revisión de calidad, tipos de datos y transformaciones.
5. **Desarrollo de medidas DAX:** construcción de indicadores comerciales y comparaciones temporales.
6. **Visualización en Power BI:** diseño de un dashboard interactivo orientado al negocio.
7. **Interpretación y documentación:** identificación de hallazgos, recomendaciones y limitaciones.
8. **Uso de inteligencia artificial:** optimización de consultas, generación de insights y documentación, con validación de los resultados.

## Estructura del repositorio

- [README.md](README.md): documentación general del proyecto.
- [ventas_tech_db.sql](ventas_tech_db.sql): script de la base de datos de prácticas.
- [m4_consultas_negocio.sql](m4_consultas_negocio.sql): consultas SQL de negocio.
- [m5_consultas_joins.sql](m5_consultas_joins.sql): consultas SQL con JOINs.

## Módulo 4 — Consultas SQL de negocio

**Archivo:** `m4_consultas_negocio.sql`

Contiene cuatro consultas:

1. **Resumen mensual:** facturación total, cantidad de pedidos y ticket promedio.
2. **Ranking de productos:** los cinco productos con mayor facturación.
3. **Clientes recurrentes:** clientes con más de una compra y su gasto total.
4. **Clasificación de productos:** comparación de la facturación de cada producto con el promedio, utilizando CTE y CASE WHEN.

Incluye tres hallazgos de negocio con recomendaciones basadas en los resultados.

## Módulo 5 — Consultas con JOINs

**Archivo:** `m5_consultas_joins.sql`

Contiene cinco consultas:

1. **Vista base (INNER JOIN):** integra ventas, clientes, productos y categorías, incorporando ciudad y facturación por venta.
2. **Clientes sin ventas (LEFT JOIN):** identifica clientes registrados que todavía no realizaron compras.
3. **Productos sin ventas (LEFT JOIN):** detecta artículos del catálogo sin movimientos comerciales.
4. **Consolidado por períodos (UNION ALL):** compara la facturación de dos períodos de marzo de 2024, considerando su diferente duración.
5. **Facturación por ciudad y categoría (INNER JOIN y GROUP BY):** analiza la distribución geográfica de los ingresos y la concentración de la facturación por categoría de producto.

Cada consulta incluye su propósito y un hallazgo basado en los resultados obtenidos.

### Mejoras y validaciones del script

- Identificación explícita de la base de datos mediante `USE Ventas_Tech_DB;` y `GO`.
- Utilización consistente del esquema `dbo`.
- Estandarización de alias y nomenclatura.
- Ampliación de los hallazgos desde una perspectiva de negocio.
- Incorporación del análisis por ciudad y categoría.
- Ejecución completa de las cinco consultas sin errores.
- Documentación de las limitaciones y oportunidades de mejora del modelo de datos.

## Resultados principales de las prácticas SQL

Durante marzo de 2024 se registraron los siguientes resultados, validados mediante consultas SQL:

| Indicador | Resultado |
| --- | ---: |
| Facturación total | $6.444 |
| Ventas únicas registradas | 10 |
| Unidades vendidas | 29 |
| Clientes compradores activos | 5 |
| Productos con ventas | 6 |
| Importe promedio por venta registrada | $644,40 |
| Promedio de ventas registradas por cliente | 2 |

El importe promedio por venta podrá interpretarse como ticket promedio por compra una vez confirmada la equivalencia entre los identificadores de venta y los pedidos únicos.

### Análisis temporal

| Indicador | Período 1 | Período 2 |
| --- | ---: | ---: |
| Fechas | 1 al 10 de marzo | 11 al 31 de marzo |
| Cantidad de días | 10 | 21 |
| Facturación | $3.620 | $2.824 |
| Participación en la facturación mensual | 56,18% | 43,82% |
| Facturación promedio diaria | $362,00 | $134,48 |

La facturación promedio diaria disminuyó un 62,85% entre ambos períodos.

Los subtotales fueron validados nuevamente durante la revisión y corrección del Módulo 5.

### Facturación por ciudad

| Ciudad | Facturación |
| --- | ---: |
| Buenos Aires | $2.640 |
| Tucumán | $2.100 |
| Rosario | $674 |
| Córdoba | $520 |
| Mendoza | $510 |
| **Total** | **$6.444** |

### Facturación por categoría

| Categoría | Facturación |
| --- | ---: |
| Computación | $4.950 |
| Accesorios | $744 |
| Almacenamiento | $390 |
| Audio | $360 |
| **Total** | **$6.444** |

### Hallazgos y oportunidades comerciales

- **Concentración de la facturación:** los productos 1 y 3 generan conjuntamente $4.950, equivalentes al 76,82% de la facturación total. Se recomienda monitorear su disponibilidad y evaluar posibles riesgos de dependencia.

- **Volumen versus facturación:** el producto 2 registra 13 unidades vendidas, equivalentes al 44,83% de las unidades totales, pero representa solamente el 5,65% de la facturación. Se recomienda evaluar el mix de productos, los márgenes y las oportunidades de venta complementaria.

- **Composición del ticket promedio:** el importe promedio por venta registrada es de $644,40, con un promedio de dos ventas registradas por cliente. Se recomienda profundizar el análisis por cliente, producto y compra para identificar oportunidades de mejora.

- **Comportamiento temporal:** el primer período concentra el 56,18% de la facturación mensual. Al considerar la diferente duración de los períodos, se observa una disminución del 62,85% en la facturación promedio diaria. Se recomienda profundizar el análisis para identificar los factores asociados a esta disminución.

- **Concentración geográfica:** Buenos Aires y Tucumán representan conjuntamente el 73,56% de la facturación total, con ingresos de $2.640 y $2.100 respectivamente. Se recomienda evaluar oportunidades de diversificación geográfica.

- **Concentración por categoría:** Computación representa el 76,82% de la facturación total ($4.950), siendo la categoría de mayor aporte. Se recomienda monitorear esta concentración y evaluar oportunidades de desarrollo en otras categorías.

- **Actividad comercial:** todos los clientes registrados realizaron compras y todos los productos del catálogo registraron ventas.

Estos resultados corresponden exclusivamente al conjunto de datos de las prácticas SQL. No permiten establecer tendencias históricas, niveles de rentabilidad ni causas de la caída de ventas en la Región Norte.

## Desarrollo del proyecto en Power BI

El dashboard tiene como objetivo facilitar el seguimiento de los indicadores comerciales y la identificación de los factores asociados al desempeño de las ventas.

### Modelo de datos

El modelo desarrollado en Power BI incluye:

- `Fact_Ventas`
- `Dim_Clientes`
- `Dim_Productos`
- `Dim_Categorias`
- `Dim_Fechas`

Se establecieron cuatro relaciones activas de uno a muchos, con dirección de filtro única.

La tabla calendario permite realizar análisis temporales y comparaciones entre períodos.

### Medidas DAX

Se desarrollaron medidas orientadas al cálculo de:

- Facturación total.
- Unidades vendidas.
- Clientes compradores activos.
- Ticket promedio.
- Ventas online.
- Ventas acumuladas del año (YTD).
- Ventas del año anterior (LY).
- Variaciones temporales de ventas.

Las medidas fueron revisadas mediante una matriz de validación.

### Diseño del dashboard

Las dimensiones de análisis previstas incluyen:

- Evolución mensual de los KPIs.
- Comparaciones entre períodos.
- Desempeño geográfico, con especial foco en la Región Norte.
- Comportamiento por segmento de cliente.
- Contribución de productos y categorías.
- Desempeño por canal de venta.
- Relación entre el ticket promedio por compra y el gasto promedio mensual por cliente comprador.

El dashboard final y las restantes medidas de variación de los KPIs se encuentran pendientes de desarrollo.

Los datos utilizados en Power BI deben analizarse de manera independiente del conjunto de datos de las prácticas SQL.

## Cómo ejecutar los archivos

### SQL Server

1. Abrir Microsoft SQL Server Management Studio (SSMS).
2. Revisar el contenido de `ventas_tech_db.sql` antes de ejecutarlo, especialmente si la base de datos ya existe.
3. Preparar el entorno de pruebas y verificar que las cuatro tablas estén creadas y tengan datos.
4. Seleccionar la base de datos:

```sql
USE Ventas_Tech_DB;
GO
```

5. Abrir y ejecutar `m4_consultas_negocio.sql`.
6. Revisar los resultados de las consultas de negocio.
7. Abrir y ejecutar `m5_consultas_joins.sql`.
8. Revisar los resultados de las cinco consultas con JOINs.

El script del Módulo 5 incorpora la selección explícita de la base de datos y la identificación consistente del esquema `dbo`.

La ejecución completa de las cinco consultas del Módulo 5 fue validada sin errores sobre la base de datos existente.

Este es el orden recomendado de trabajo. No se ha validado una instalación completa de la base de datos desde cero.

### Power BI

Una vez incorporado el archivo del informe al repositorio:

1. Abrir el archivo en Power BI Desktop.
2. Verificar las conexiones y los orígenes de datos.
3. Actualizar los datos, si se dispone de acceso a los orígenes.
4. Explorar los indicadores y las visualizaciones disponibles.

## Uso de inteligencia artificial — Pre-entrega 9

Se utilizó ChatGPT como herramienta de apoyo en tres actividades:

- Revisión y optimización de una consulta SQL.
- Generación de insights a partir de resultados comerciales.
- Elaboración y mejora de la documentación del proyecto.

### Validación de consultas SQL

La consulta original del Módulo 5 se comparó con la versión propuesta por la inteligencia artificial mediante:

- Verificación del esquema `dbo`.
- Comparación de la cantidad de registros.
- Comparación de ventas únicas.
- Validación de la facturación total.
- Validación de las unidades vendidas.
- Comparación de clientes y productos únicos.
- Comparación de resultados mediante `EXCEPT` en ambos sentidos.

Las validaciones confirmaron la equivalencia de los resultados de ambas consultas para el conjunto de datos analizado.

Se aceptaron las mejoras de legibilidad y mantenibilidad del código. No se establecieron mejoras de rendimiento, dado que no se realizaron mediciones de tiempos de ejecución, lecturas ni planes de ejecución.

### Validación de insights y documentación

Los hallazgos generados mediante inteligencia artificial fueron revisados y contrastados con los resultados obtenidos en SQL Server.

Se diferenciaron los hechos comprobables de las hipótesis comerciales y se identificaron las limitaciones de la información disponible.

La documentación generada fue revisada y modificada para garantizar su precisión técnica, coherencia con el proyecto y utilidad para otros analistas.

## Limitaciones del análisis

- El conjunto de datos de las prácticas SQL corresponde únicamente a marzo de 2024.
- La información disponible no permite establecer tendencias históricas ni analizar específicamente la Región Norte.
- La agrupación mensual mediante `MONTH()` deberá revisarse si se incorporan datos de diferentes años.
- No se dispone de información suficiente para determinar costos, márgenes o rentabilidad.
- La tabla `ventas` de la base de datos SQL no dispone de un campo que identifique el canal de venta.
- Los resultados de SQL y Power BI corresponden a conjuntos de datos diferentes.
- Las recomendaciones comerciales requieren validaciones adicionales antes de su implementación.

### Oportunidades de mejora del modelo SQL

Se propone incorporar la dimensión canal de venta al modelo de datos para ampliar las posibilidades de análisis comercial.

Esta incorporación permitiría evaluar:

- Facturación por canal.
- Volumen de ventas por canal.
- Ticket promedio por canal.
- Participación de cada canal en la facturación total.
- Diferencias en el comportamiento de compra.

La incorporación de esta dimensión requiere disponer de información de origen que permita identificar el canal correspondiente a cada venta.

## Próximos pasos

- Consolidar las medidas DAX y las variaciones porcentuales de los KPIs.
- Completar el desarrollo del dashboard interactivo en Power BI.
- Configurar y validar las interacciones entre visualizaciones.
- Incorporar comparaciones temporales y geográficas.
- Profundizar el análisis de clientes, productos, categorías y canales de venta.
- Identificar los factores asociados a la caída de ventas en la Región Norte.
- Elaborar conclusiones y recomendaciones comerciales basadas en los resultados finales.
- Consolidar la documentación integral del proyecto.

## Autora

**María Cecilia Barreiro**

Proyecto académico — Data Analytics | Coderhouse

Enfoque profesional: Data Analytics, Business Intelligence, Client Insights e indicadores de negocio.

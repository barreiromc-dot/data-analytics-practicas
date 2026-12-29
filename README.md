# Data Analytics | Coderhouse

Repositorio de prácticas y proyectos desarrollados durante mi formación en **Data Analytics en Coderhouse**.

Los trabajos incluyen diseño de bases de datos relacionales, normalización, implementación de scripts SQL, consultas de análisis de negocio, integración de información de múltiples tablas y desarrollo de procesos ETL mediante Power Query y lenguaje M.

---

## Módulo 2 — Diseño de bases de datos

- Diseño y definición de estructuras de datos.
- Aplicación de conceptos de modelado relacional y normalización.
- Identificación de claves primarias y foráneas.
- Creación de tablas mediante SQL.

**Archivo:** `Modulo-2/modulo2_unidad1_diseno.sql`

---

## Módulo 3 — SQL Server

### BodegaTech — Gestión de inventario

- Creación de una tabla de inventario.
- Inserción y actualización de registros.
- Gestión de productos, precios y stock.
- Validación de datos mediante consultas SQL.

**Archivo:** `Modulo-3/BodegaTech-Script-Inventario.sql`

### TechStore — Pre-entrega 3

Creación de una base de datos relacional para la gestión de ventas de una tienda de tecnología.

- Creación de la base de datos `Ventas_Tech_DB`.
- Diseño de cuatro tablas relacionadas: clientes, productos, categorías y ventas.
- Definición de claves primarias y foráneas.
- Carga y validación de 25 registros.
- Implementación de un script SQL reutilizable.

**Archivo:** `Modulo-3/ventas_tech_db.sql`

---

## Módulo 4 — Consultas SQL de negocio

### RetailPro — Análisis de ventas

Desarrollo de consultas SQL para analizar el desempeño comercial de una empresa de tecnología, utilizando la base de datos `Ventas_Tech_DB`.

**Consultas desarrolladas:**

1. **Resumen ejecutivo mensual:** cálculo de facturación total, cantidad de pedidos y ticket promedio.
2. **Ranking de productos:** identificación de los cinco productos con mayor facturación y sus unidades vendidas.
3. **Clientes recurrentes:** identificación de clientes con más de una compra y análisis de su gasto total.
4. **Clasificación de productos:** comparación de la facturación de cada producto con el promedio mediante CTE y `CASE WHEN`.

Las consultas incluyen hallazgos de negocio y recomendaciones basadas en los resultados obtenidos.

**Archivo:** `RetailPro/m4_consultas_negocio.sql`

---

## Módulo 5 — Consultas con JOINs

### RetailPro — Integración y análisis de datos

Desarrollo de consultas para combinar información de distintas tablas y generar una vista enriquecida de las ventas, que servirá como base para futuros análisis y visualizaciones en Power BI.

**Consultas desarrolladas:**

1. **Vista base del proyecto (`INNER JOIN`):** integración de ventas, clientes, productos y categorías, incorporando información geográfica y facturación por venta.
2. **Clientes sin ventas (`LEFT JOIN`):** identificación de clientes registrados que todavía no realizaron compras.
3. **Productos sin ventas (`LEFT JOIN`):** detección de artículos del catálogo sin movimientos comerciales.
4. **Consolidado por períodos (`UNION ALL`):** comparación de la facturación entre dos períodos de marzo de 2024, considerando su diferente duración.
5. **Facturación por ciudad y categoría (`INNER JOIN` y `GROUP BY`):** análisis de la distribución geográfica de los ingresos y la concentración de la facturación por categoría de producto.

Cada consulta incluye su propósito y un hallazgo que interpreta los resultados desde una perspectiva de negocio.

El script incorpora buenas prácticas de nomenclatura, identificación explícita de la base de datos mediante `USE` y `GO`, utilización consistente del esquema `dbo` y validación de su ejecución completa.

**Limitaciones y oportunidades de mejora:**

La tabla de ventas de la base de datos SQL no dispone de un campo que identifique el canal de venta. Se propone incorporar esta dimensión al modelo de datos para futuros análisis de facturación, volumen de ventas y ticket promedio por canal.

**Archivo:** `RetailPro/m5_consultas_joins.sql`

---

## Módulo 6 — Pipeline ETL con Power Query y M

### TechStore — Extracción, transformación y carga de datos

Desarrollo de un pipeline ETL reproducible mediante Power BI Desktop, Power Query y lenguaje M, utilizando como fuente un archivo Excel proporcionado por Coderhouse.

**Procesos desarrollados:**

- Extracción e importación de datos desde Excel.
- Perfilado y evaluación de la calidad de los datos.
- Identificación y tratamiento de valores nulos.
- Eliminación de registros duplicados.
- Validación y corrección de tipos de datos.
- Recuperación de información faltante mediante datos de referencia.
- Combinación de consultas mediante `LEFT OUTER JOIN`.
- Documentación de las transformaciones en lenguaje M.
- Actualización y validación de los resultados del pipeline.

**Tablas resultantes:**

| Tabla | Registros finales |
|---|---:|
| Dim_Clientes | 11 |
| Dim_Productos | 12 |
| Dim_Categorias | 4 |
| Fact_Ventas | 50 |

Se verificaron los tipos de datos monetarios y los descuentos, la conservación de las 50 ventas después de la combinación de consultas y la ausencia de errores en las columnas verificadas.

La tabla `Fact_Ventas` incorpora información sobre el canal de venta, permitiendo ampliar el alcance de futuros análisis comerciales.

**Limitaciones y oportunidades de mejora:**

Se documentó la recuperación del precio faltante del producto SSD Externo 1TB (ID 109), utilizando como referencia el precio unitario de 130 observado en las transacciones del mismo producto.

Se identificó el riesgo de aplicar este valor de manera generalizada a futuros registros con precios nulos. Como mejora, se propone implementar una recuperación de precios basada en el identificador del producto y su correspondencia temporal.

**Archivos del proyecto:**

- [Pipeline ETL — Power BI](./Modulo-6/Pipeline_ETL_Barreiro_Cecilia.pbix)
- [Documentación original de la pre-entrega](./Modulo-6/Pipeline_ETL_Barreiro_Cecilia.pdf)
- [Documentación técnica y validaciones](./Modulo-6/README.md)

---

## Resultados principales de RetailPro

A partir de los datos analizados mediante SQL correspondientes a marzo de 2024, se identificaron los siguientes resultados:

- **10 ventas**, con una facturación total de **$6.444**.
- **Ticket promedio por venta de $644,40**.
- **5 clientes registrados**, todos con compras realizadas y un promedio de 2 compras por cliente.
- **6 productos**, todos con ventas registradas.
- Facturación de **$3.620** entre el 1 y el 10 de marzo.
- Facturación de **$2.824** entre el 11 y el 31 de marzo.
- El primer período concentró el **56,18% de la facturación total**.
- Disminución del **62,85% en la facturación promedio diaria** entre ambos períodos.
- Buenos Aires y Tucumán concentran el **73,56% de la facturación total**, con ingresos de $2.640 y $2.100 respectivamente.
- Computación representa el **76,82% de la facturación total ($4.950)**, siendo la categoría de mayor aporte.

Estos resultados permiten analizar el desempeño comercial, identificar patrones de comportamiento de compra, evaluar la concentración geográfica y por categoría de producto, identificar oportunidades de diversificación y establecer una base de información para futuros dashboards.

Los resultados corresponden al conjunto de datos utilizado en los módulos de SQL y son independientes del dataset utilizado en el pipeline ETL del Módulo 6.

---

## Herramientas utilizadas

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Microsoft Power BI Desktop
- Power Query
- Lenguaje M
- Microsoft Excel
- GitHub

### Conocimientos SQL aplicados

- Modelado de bases de datos relacionales.
- Claves primarias y foráneas.
- Sentencias DDL y DML.
- Consultas `SELECT`, filtros y agrupaciones.
- Funciones de agregación: `SUM`, `COUNT` y `AVG`.
- `GROUP BY`, `HAVING` y `ORDER BY`.
- `INNER JOIN` y `LEFT JOIN`.
- `UNION ALL`.
- Subconsultas y expresiones de tabla comunes (CTE).
- Expresiones condicionales `CASE WHEN`.
- Utilización de esquemas y buenas prácticas de nomenclatura.
- Validación y ejecución de scripts SQL reutilizables.

### Conocimientos de ETL y Power Query aplicados

- Extracción, transformación y carga de datos.
- Perfilado y control de calidad de datos.
- Tratamiento de valores nulos y duplicados.
- Conversión y validación de tipos de datos.
- Configuración regional de campos de fecha.
- Combinación y expansión de consultas.
- Transformaciones mediante lenguaje M.
- Documentación y trazabilidad de procesos.
- Validación de registros y consistencia de datos.
- Identificación de riesgos asociados a la imputación de valores.

---

## Organización del repositorio

**Modulo-2/**

- `modulo2_unidad1_diseno.sql`

**Modulo-3/**

- `BodegaTech-Script-Inventario.sql`
- `ventas_tech_db.sql`
- `README.md`

**Modulo-6/**

- `Pipeline_ETL_Barreiro_Cecilia.pbix`
- `Pipeline_ETL_Barreiro_Cecilia.pdf`
- `README.md`

**RetailPro/**

- `ventas_tech_db.sql`
- `m4_consultas_negocio.sql`
- `m5_consultas_joins.sql`
- `README.md`

---

## Próximos pasos

Continuar desarrollando el proyecto RetailPro mediante la integración, transformación y modelado de datos para crear indicadores, visualizaciones y dashboards interactivos en **Power BI**.

- Desarrollo y validación del modelo de datos.
- Definición de relaciones entre tablas de dimensiones y hechos.
- Creación de medidas e indicadores de negocio mediante DAX.
- Análisis de la evolución temporal de las ventas.
- Análisis del desempeño por región, segmento, categoría y canal.
- Diseño de dashboards orientados a la toma de decisiones.

---

*Repositorio en desarrollo, actualizado progresivamente durante mi formación en Data Analytics en Coderhouse.*

*Última actualización: 29/12/2026.*

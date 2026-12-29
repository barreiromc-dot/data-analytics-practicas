# Módulo 6 - Pipeline ETL con Power Query y M

**Curso:** Data Analytics — Coderhouse  
**Proyecto:** TechStore | Pre-entrega 6  
**Estudiante:** Cecilia Barreiro  
**Herramientas:** Power BI Desktop, Power Query, lenguaje M y Excel

---

## 1. Objetivo del proyecto

Construir un pipeline ETL reproducible a partir del archivo `Pipeline_ETL_Dataset.xlsx`, identificando y resolviendo problemas de calidad de datos para preparar un conjunto de tablas limpias y estructuradas.

El objetivo es disponer de una base confiable para el desarrollo del modelo analítico y las visualizaciones en Power BI.

## 2. Extracción y conexión de datos

Se utilizó como fuente el archivo Excel proporcionado por Coderhouse, que contiene cuatro hojas:

- `clientes`
- `productos`
- `categorias`
- `ventas`

La importación se realizó mediante Power BI Desktop y las transformaciones se aplicaron en el Editor de Power Query.

## 3. Perfilado y limpieza de datos

Se analizaron los valores nulos, registros duplicados y tipos de datos para identificar problemas de calidad.

| Tabla | Transformación realizada | Justificación |
|---|---|---|
| Dim_Clientes | Eliminación de duplicados por id_cliente | Garantizar la unicidad de los clientes |
| Dim_Clientes | Reemplazo de email nulo por "Sin informar" | Conservar el registro sin inventar un correo |
| Dim_Clientes | Reemplazo de ciudad nula por "Sin datos" | Mantener el cliente e identificar la ausencia de información |
| Dim_Productos | Eliminación de duplicados por id_producto | Evitar duplicaciones en las relaciones |
| Dim_Productos | Asignación de categoría "Computación" al producto 111 | Clasificación respaldada por la subcategoría "Laptops" |
| Dim_Productos | Recuperación del precio del producto 109 con valor 130 | Utilizar el precio_unitario observado en ventas |
| Dim_Categorias | Filtrado de IDs nulos | Preservar la integridad de la tabla |
| Fact_Ventas | Filtrado de IDs de venta nulos | Conservar transacciones identificables |

### Justificación de la recuperación del precio

El producto SSD Externo 1TB (ID 109) presentaba un valor nulo en la columna `precio`.

Antes de aplicar la transformación, la columna registraba un 92% de valores válidos y un 8% de valores vacíos.

Se recuperó el precio utilizando el valor de 130, respaldado por los precios unitarios observados en las transacciones del mismo producto en `Fact_Ventas`.

La validación posterior permitió corroborar este importe dentro del propio conjunto de datos del proyecto.

### Riesgos y limitaciones de la imputación

La transformación actual utiliza `Table.ReplaceValue` para reemplazar los valores nulos de la columna `precio` por 130.

Si bien resuelve correctamente el caso identificado en el conjunto de datos actual, existe el riesgo de asignar ese mismo importe a otros productos con precios faltantes en futuras actualizaciones.

Esto podría afectar los análisis de precios, márgenes y rentabilidad.

Como oportunidad de mejora, se propone implementar una recuperación de precios basada en el identificador del producto y validar su correspondencia temporal con las transacciones de referencia.

## 4. Transformaciones y tipos de datos

Se verificaron y ajustaron los tipos de datos según la naturaleza de cada campo:

- **Número entero:** identificadores, cantidad, stock y activo.
- **Número decimal:** precio, costo, precio_unitario, descuento y total_venta.
- **Fecha:** fecha_registro y fecha_venta, utilizando configuración regional Español (Argentina).
- **Texto:** nombres, categorías, ciudades, países, segmentos, canales y correos electrónicos.

Las consultas fueron renombradas siguiendo una nomenclatura profesional de dimensiones y hechos.

### Validación de campos numéricos

Durante la revisión del 29/12/2026 se verificaron los siguientes tipos de datos en los pasos finales de Power Query:

| Tabla | Campo | Tipo de dato |
|---|---|---|
| Dim_Productos | precio | Número decimal |
| Dim_Productos | costo | Número decimal |
| Fact_Ventas | precio_unitario | Número decimal |
| Fact_Ventas | descuento | Número decimal |
| Fact_Ventas | total_venta | Número decimal |
| Fact_Ventas | cantidad | Número entero |

Se confirmó que los campos monetarios y los descuentos conservan la precisión decimal necesaria para los cálculos posteriores.

## 5. Merge de consultas

Se realizó una combinación de consultas entre `Fact_Ventas` y `Dim_Productos`, utilizando `id_producto` como campo común.

**Tipo de combinación:** LEFT OUTER JOIN.

Se incorporaron las columnas:

- `nombre_producto`
- `categoria`

La combinación permitió enriquecer la información transaccional conservando las 50 ventas originales.

## 6. Documentación en lenguaje M

Se incorporaron comentarios técnicos en el Editor avanzado de Power Query para documentar las transformaciones realizadas.

Los comentarios explican las decisiones de limpieza, tratamiento de valores nulos, eliminación de duplicados y combinación de consultas.

Esto permite mejorar la trazabilidad y facilitar el mantenimiento del proceso ETL.

## 7. Resultados finales

| Tabla | Registros finales |
|---|---:|
| Dim_Clientes | 11 |
| Dim_Productos | 12 |
| Dim_Categorias | 4 |
| Fact_Ventas | 50 |

### Validación posterior a la actualización

El 29/12/2026 se realizó una revisión del pipeline ETL mediante la actualización de las vistas previas y la verificación de los pasos finales de Power Query.

| Control | Resultado |
|---|---|
| Cantidad de clientes | 11 registros |
| Cantidad de productos | 12 registros |
| Cantidad de categorías | 4 registros |
| Cantidad de ventas | 50 registros |
| Tipos de datos monetarios | Número decimal |
| Precio recuperado del producto 109 | Corroborado en Fact_Ventas |
| Calidad de las columnas verificadas | 100% de valores válidos |
| Errores en las columnas verificadas | 0% |
| Conservación de registros después del merge | 50 ventas |

Los conteos obtenidos coinciden con los resultados documentados en la pre-entrega original.

La revisión permitió comprobar la consistencia de las transformaciones y la ausencia de errores en las columnas verificadas.

Los valores descriptivos "Sin informar" y "Sin datos" permiten conservar los registros, aunque representan información faltante en el origen.

## 8. Archivos del proyecto

**Proyecto Power BI:**

[Pipeline_ETL_Barreiro_Cecilia.pbix](./Pipeline_ETL_Barreiro_Cecilia.pbix)

**Documentación original de la pre-entrega:**

[Pipeline_ETL_Barreiro_Cecilia.pdf](./Pipeline_ETL_Barreiro_Cecilia.pdf)

### Instrucciones de acceso

1. Descargar el archivo PBIX desde el repositorio.
2. Abrirlo con Power BI Desktop.
3. Acceder a "Transformar datos" para consultar las transformaciones del pipeline.
4. En caso de actualizar los datos, verificar la ruta del archivo Excel de origen y configurar la conexión correspondiente.

El README incorpora las validaciones posteriores a la entrega original.

## 9. Conclusión

El proceso ETL permitió transformar un conjunto de datos con problemas de calidad en cuatro consultas estructuradas y documentadas.

La eliminación de duplicados, el tratamiento justificado de valores nulos, la corrección de tipos de datos y la combinación de consultas contribuyen a mejorar la integridad y confiabilidad de la información.

La revisión posterior permitió corroborar los tipos de datos, los conteos finales y la calidad de las columnas verificadas, así como identificar riesgos y oportunidades de mejora en las reglas de imputación.

Este trabajo constituye la base para continuar desarrollando el modelo analítico en Power BI durante los próximos módulos del curso.

---

*Documentación actualizada el 29/12/2026 a partir de las observaciones del docente y las validaciones realizadas en Power Query.*

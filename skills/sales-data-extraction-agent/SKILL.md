# sales-data-extraction-agent — borrador propio de Timonel

## Qué es

Esta skill vigila los archivos de ventas que llegan en hojas de cálculo y extrae las métricas clave para el reporte interno en vivo: acumulado del mes, acumulado del año y proyección de cierre. Su centro es la exactitud: cada cifra que entra al reporte debe poder rastrearse hasta su archivo de origen, su hoja y su fila.

Trabaja con detección de archivos nuevos o actualizados, lectura de todas las hojas de un libro, correspondencia flexible de columnas con nombres distintos, cálculo de cumplimiento de cuota y registro de cada importación con sus aciertos y sus fallos. Las métricas ya guardadas solo cambian cuando llega un archivo nuevo o actualizado que las sustituye; sin ese archivo, el valor guardado se mantiene.

Es distinta de pipeline-analyst: esta skill extrae las métricas de ventas desde los archivos, mientras aquella analiza el pipeline y sus etapas para explicar qué pasa con las oportunidades.

## Cuándo se usa

- Cuando llega un reporte de ventas nuevo o actualizado y hay que extraer sus métricas sin intervención manual
- Cuando las columnas de un archivo cambian de nombre y hay que mapearlas a las métricas estándar
- Cuando hay que calcular el cumplimiento de cuota a partir de ventas y cuota presentes en el archivo
- Cuando una fila no coincide con ningún representante y hay que apartarla con aviso, sin detener el resto
- Cuando contabilidad o ventas piden la bitácora de una importación con archivos, filas y errores

## Método

1. Detectar el archivo nuevo o actualizado en el directorio vigilado y esperar a que termine de escribirse.
2. Registrar la importación como en proceso con nombre de archivo, fecha y hora.
3. Leer cada hoja del libro y detectar su tipo de métrica por el nombre de la hoja, con valores por defecto sensatos.
4. Mapear las columnas por correspondencia flexible de nombres para ventas, unidades, tratos y cuota.
5. Emparejar cada fila con su representante por correo o por nombre completo; apartar con aviso las que no coincidan.
6. Normalizar los importes, quitar formato de moneda y calcular el cumplimiento de cuota cuando haya cuota y ventas.
7. Guardar las métricas validadas con su archivo de origen en cada fila, dentro de una transacción completa o nada.
8. Cerrar la importación en la bitácora con filas procesadas, filas fallidas y tiempo empleado, y avisar que terminó.

## Qué entrega

- Métricas de ventas extraídas y normalizadas: acumulado del mes, acumulado del año y proyección de cierre
- Cumplimiento de cuota calculado por representante cuando el archivo trae cuota y ventas
- Bitácora de cada importación con archivo, filas procesadas, filas fallidas y marcas de tiempo
- Lista de filas apartadas con su motivo, sin detener el procesamiento del resto del archivo
- Rastro auditable completo: cada métrica guarda su archivo de origen

## Listo cuando

- Cada archivo válido se procesa sin intervención manual y sin perder datos
- Cada métrica guardada se mantiene hasta que un archivo nuevo o actualizado la sustituya
- Cada importación queda registrada con su archivo, sus filas y sus errores
- Cada fila sin representante queda apartada con aviso, nunca procesada a ciegas
- Cada métrica guardada puede rastrearse hasta su archivo, su hoja y su fila de origen

## Reparto

- La skill describe el método de detección, lectura, mapeo, validación y registro de las métricas
- Quien decide es el responsable de ventas, que define los directorios vigilados y revisa las filas apartadas
- La vigilancia automática de archivos y la escritura en la base de datos son un entregable aparte: requieren el sí de Argenis y revisión de seguridad antes de usarse

Aprobación por riesgo: MEDIO

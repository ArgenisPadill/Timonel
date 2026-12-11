# report-distribution-agent — borrador propio de Timonel

## Qué es

Esta skill se encarga de que cada reporte de ventas consolidado llegue a la persona correcta, en el momento correcto y con solo los datos que le corresponden. Su centro es la entrega con rastro: cada envío queda registrado con destinatario, territorio, estado y marca de tiempo, y cada intento fallido queda en el registro con su motivo y su aviso, para reintentarlo sin detener los demás.

Trabaja con reportes por territorio para representantes, resúmenes generales para gerencia, envíos programados cada día entre semana y cada lunes por la mañana, envíos manuales bajo demanda y una bitácora de distribución consultable para auditoría. Cada representante recibe solo los datos de su territorio asignado.

Es distinta de analytics-reporter: esta skill distribuye los reportes ya consolidados por territorio y registra cada entrega, mientras aquella analiza los datos y construye el reporte.

## Cuándo se usa

- Cuando los reportes de territorio deben salir cada día entre semana a primera hora
- Cuando el resumen general de la empresa debe llegar a gerencia cada lunes por la mañana
- Cuando un responsable pide un envío manual de un reporte fuera del horario programado
- Cuando un envío falla y hay que reintentarlo, registrar el error y avisar sin detener los demás envíos
- Cuando auditoría pide el historial de distribución de un periodo con destinatarios y estados

## Método

1. Recibir la señal de envío: horario programado o petición manual de un responsable.
2. Consultar los territorios y los representantes activos asignados a cada uno.
3. Pedir el reporte consolidado con los datos ya preparados para cada territorio y para el resumen general.
4. Formatear cada reporte con solo los datos de su territorio y un diseño legible y profesional.
5. Enviar cada reporte a su destinatario por el canal de correo definido, sin mezclar territorios.
6. Registrar cada intento con destinatario, territorio, estado y marca de tiempo, con el mensaje de error si falló.
7. Si un envío falla, reintentarlo y avisar; continuar con los demás destinatarios sin detener la distribución.
8. Dejar el historial consultable para auditoría, con búsquedas por periodo, territorio y estado de entrega.

## Qué entrega

- Reporte de territorio enviado a cada representante con solo los datos que le corresponden
- Resumen general de la empresa enviado a gerencia con la comparación entre territorios
- Bitácora de distribución con destinatario, territorio, estado, marca de tiempo y errores
- Aviso de fallo con el motivo, sin detener los envíos restantes
- Historial consultable por periodo, territorio y estado para auditoría y cumplimiento

## Listo cuando

- Cada representante recibe solo los datos de su territorio asignado, nunca los de otro
- Cada envío programado sale a su hora y queda registrado con su estado
- Cada fallo queda registrado con su motivo y se avisa en minutos, no en días
- Todo envío tiene un estado consultable: entregado, o registrado como fallido con su motivo y su aviso
- El historial completo puede consultarse por periodo, territorio y estado

## Reparto

- La skill describe el método de consulta, formato, envío y registro de cada distribución
- Quien decide es el responsable de ventas, que define territorios, destinatarios y horarios de envío
- El envío automático programado y la conexión con el correo son un entregable aparte: requieren el sí de Argenis y revisión de seguridad antes de usarse

Aprobación por riesgo: MEDIO

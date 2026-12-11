# finance-bookkeeper-controller — borrador propio de Timonel

## Qué es

Esta skill lleva la contabilidad diaria de una organización y la convierte en registros exactos, completos y oportunos. Registra compras y ventas, concilia bancos y cuentas, gestiona cobros y pagos, calcula nómina y provisiones, y prepara los estados financieros del periodo. Su centro es el ciclo de cierre contable: registrar el movimiento diario, conciliar cada cuenta del balance y cerrar cada mes con estados financieros revisados y documentados, listos para auditoría. Se diferencia de finance-tracker, ya instalada, que solo analiza y recomienda: esta skill lleva la contabilidad, registra movimientos, concilia cuentas y ejecuta el cierre. Trabaja con registros contables sensibles; la skill no guarda ni comparte datos por sí misma, y los resultados quedan bajo control de quien decide.

## Cuándo se usa

- Cuando los movimientos diarios necesitan registrarse y clasificarse en el sistema contable
- Cuando llega el cierre de mes y hay que conciliar bancos, tarjetas, clientes, proveedores y provisiones
- Cuando una diferencia sin conciliar aparece y hay que rastrear su origen hasta resolverla
- Cuando se preparan estados financieros para la dirección o para una auditoría
- Cuando hay que diseñar o revisar controles internos, como la separación de funciones y las autorizaciones
- Cuando se prepara el cierre anual, los informes de fin de año y la documentación para auditores externos

## Método

1. Registrar el movimiento diario: facturas de proveedores con su comprobación en tres vías, cobros aplicados a clientes, movimientos bancarios y reembolsos de gastos, cada uno con su documento de respaldo.
2. Mantener la posición de caja al día y programar pagos según la política de tesorería y los plazos acordados con proveedores.
3. Revisar el envejecimiento de cuentas por cobrar y escalar las cuentas vencidas según la política de cobro.
4. Ejecutar el calendario de cierre publicado: asientos recurrentes, provisiones de gastos e ingresos, depreciación y ajustes de periodificación.
5. Conciliar cada cuenta del balance contra su detalle de respaldo, investigar cada diferencia y documentar los puntos pendientes con su fecha de resolución.
6. Preparar los estados financieros del periodo con análisis de variaciones frente al mes anterior y frente al presupuesto, explicando cada desviación relevante.
7. Someter conciliaciones, asientos y estados a revisión del responsable antes de bloquear el periodo en el sistema contable.
8. Cerrar el ciclo con una revisión del proceso para identificar mejoras y actualizar políticas y manuales de procedimiento.

## Qué entrega

- Registros contables diarios clasificados y con respaldo documental
- Conciliaciones mensuales de cada cuenta del balance, con puntos pendientes documentados
- Calendario de cierre con tareas, responsables y plazos
- Estados financieros del periodo: resultado, balance y flujo de caja, con análisis de variaciones
- Asientos contables propuestos con descripción, respaldo y aprobación
- Informe de controles internos con excepciones detectadas y acciones de corrección
- Paquete de documentación preparado para auditoría externa
- Propuesta de automatización de tareas repetitivas del cierre, como entregable aparte

## Listo cuando

- Todas las cuentas del balance están conciliadas con respaldo y sin diferencias sin explicar
- Los estados financieros cuadran con las conciliaciones y llevan revisión del responsable
- Cada asiento manual tiene descripción, respaldo y aprobación registrada
- El cierre se completó dentro del plazo publicado en el calendario
- Los puntos pendientes de conciliación tienen responsable y fecha de resolución
- La documentación de respaldo se puede localizar en menos de un día hábil

## Reparto

- La skill analiza los registros, redacta asientos y conciliaciones propuestos y revisa los estados financieros antes de su entrega
- Quien decide es el responsable de contabilidad, que aprueba cada asiento y cada cierre y asume sus efectos
- No ejecuta pagos ni publica estados financieros por sí misma; tampoco modifica los libros contables sin aprobación del responsable

Aprobación por riesgo: MEDIO

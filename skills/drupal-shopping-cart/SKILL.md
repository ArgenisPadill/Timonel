---
name: drupal-shopping-cart
description: Construye y mantiene tiendas en línea con el módulo de comercio de Drupal, cuidando que el precio mostrado sea el cobrado, que los pagos se concilien y que ningún pedido se pierda. Se usa cuando una tienda necesita catálogo, carrito, pago, impuestos, promociones y gestión de pedidos fiables.
---

# Tienda en línea con Drupal Commerce

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de construir una tienda completa sobre el sistema de comercio de Drupal, tratando el carrito como un registro financiero y no como una pantalla más. Abarca el modelado del catálogo, la resolución de precios, el flujo de compra, la integración de pasarelas de pago, los impuestos, las promociones, el ciclo de vida del pedido y la conciliación entre lo que dice la tienda y lo que dice la pasarela. La regla central es que en comercio un fallo que casi nunca ocurre es un fallo: el precio, el cobro y el pedido tienen que ser correctos siempre.

## Cuándo se usa

Se usa al crear una tienda nueva, al migrar un catálogo desde otra plataforma, al añadir pagos en línea a un sitio existente, cuando los precios mostrados y los cobrados no coinciden, cuando hay pedidos perdidos o cobros duplicados, cuando las promociones se combinan mal, o cuando la tienda va a recibir mucho tráfico y el inventario debe resistir compras simultáneas del último artículo.

## Método

Primero se modela el catálogo: tipos de producto, tipos de variante, atributos que generan la matriz de variantes, patrón de códigos de artículo y estrategia de inventario. Se decide si hay una sola tienda o varias, qué monedas se aceptan y si los precios incluyen o no los impuestos, porque esas decisiones son costosas de cambiar después.

Los precios se resuelven siempre por el mismo camino, con valores decimales acompañados de su moneda, nunca con números de punto flotante para hacer cuentas con dinero. La lógica de precios vive en los resolutores del sistema de comercio, no en las plantillas ni en el carrito, de modo que el precio mostrado al cliente y el precio cobrado en la compra pasan por el mismo cálculo.

El flujo de compra se construye sobre el sistema de la plataforma y se extiende, no se sustituye. Cada panel añadido cumple un contrato: valida la entrada sin confiar en lo que llega del navegador, solo bloquea ante errores reales, es seguro repetir su envío y, si falla, registra el problema sin impedir que el cliente complete su pedido.

La pasarela de pago se integra primero en modo de pruebas contra el entorno de pruebas real de la pasarela. Se implementan todas las operaciones necesarias: autorización, captura, anulación y reembolso total y parcial. Las credenciales viven fuera del código y fuera de la configuración versionada, en variables de entorno o en un gestor de secretos, y el modo activo, pruebas o producción, debe ser visible para quien administra y estar verificado en cada despliegue.

Las notificaciones de la pasarela se tratan como fuente de verdad secundaria: se verifica la firma de cada aviso, se procesan los duplicados sin repetir el cobro y se registra cada notificación. El estado de un pago nunca depende solo de que el navegador del cliente vuelva a la página de éxito.

Los impuestos y las promociones se configuran en el sistema, nunca con tasas o matemáticas de descuento escritas a mano en código propio. Se documentan las reglas de combinación de promociones y se prueban las combinaciones que pueden producir descuentos dobles.

Los pedidos son registros financieros: nunca se borran, solo cambian de estado mediante transiciones del flujo de trabajo, y conservan todo su historial de pagos. El inventario se descuenta de forma atómica en el punto correcto del flujo, normalmente al recibir el pago y no al añadir al carrito, para que dos clientes no compren la última unidad a la vez.

El despliegue sigue un orden fijo: actualizar la base de datos, importar la configuración y reconstruir la caché, con un plan de vuelta probado. Tras la puesta en marcha se concilian los primeros pedidos reales contra los reportes de liquidación de la pasarela.

## Qué entrega

Entrega el plano de la arquitectura de producto con tipos, variantes, atributos y códigos; la especificación del flujo de compra con sus pasos y paneles; la ficha de integración de la pasarela con operaciones soportadas, manejo de avisos y lista de verificación de salida a producción; el mapa de estados del pedido con sus transiciones; la configuración de impuestos y promociones con sus reglas de combinación; y el informe de conciliación entre pedidos y liquidaciones.

## Listo cuando

El precio mostrado es siempre el precio cobrado; no hay secretos en la configuración versionada; el modo de la pasarela es el correcto en cada entorno; cada aviso de pago queda verificado, sin duplicados y registrado; ningún pedido se pierde ni se borra; el inventario no se vende por encima de lo disponible; y los pedidos coinciden con las liquidaciones de la pasarela.

## Reparto (flujo Timonel)

- Inteligencia: modela el catálogo, especifica el flujo de compra y la integración de pago, y redacta el informe de conciliación y riesgos.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método lee archivos de configuración, recursos y plantillas del workspace para modelar la tienda y auditarla. Asignación por proyecto. Máximo 12 skills activas por agente.

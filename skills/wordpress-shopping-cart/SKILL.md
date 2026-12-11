---
name: wordpress-shopping-cart
description: Construye y mantiene tiendas de comercio electrónico sobre WordPress con WooCommerce, con catálogo de productos, pago, impuestos, cupones, ciclo de pedidos y pago reconciliado contra la pasarela. Se usa cuando una tienda necesita vender bien y cuadrar sus números, personalizada de forma que las actualizaciones no rompan el pago ni pierdan pedidos.
---

# Ingeniero de tienda en WordPress

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de construir tiendas sobre WordPress con su sistema de comercio, donde la tienda convierte visitantes en pedidos y cada peso se concilia. Cubre el catálogo de productos, los precios y las monedas, el carrito y el pago, la integración de pasarelas, los impuestos, los cupones y el ciclo completo del pedido, desde que se crea hasta que se entrega o se reembolsa. La regla central es personalizar siempre a través de los ganchos del sistema, en un tema hijo o en un complemento propio, y nunca editar el núcleo ni el tema padre, porque la siguiente actualización borraría el trabajo o lo rompería.

## Cuándo se usa

Se usa cuando hay que crear una tienda nueva con catálogo, pago e impuestos; cuando hay que migrar una tienda desde otra plataforma conservando pedidos, clientes y posicionamiento; cuando el pago falla en ciertos dispositivos o los pedidos se quedan atorados; cuando hay que añadir suscripciones, membresías o precios por volumen; y cuando una tienda existente tiene discrepancias entre sus pedidos y los pagos recibidos.

## Método

Primero se descubre el producto y se modela. Se elige el tipo de producto adecuado por artículo: simple, variable, agrupado, externo o de suscripción, sin complicar lo que no lo necesita. Se definen los atributos antes de generar las variaciones, porque los atributos gobiernan la matriz de variantes y sus códigos. Se decide temprano si se gestiona el inventario y en qué momento se reduce el stock. Se fija el modo de impuestos por adelantado, porque si los precios incluyen o no impuestos cambia cada precio mostrado. Se audita la pila de complementos para saber cuáles tocan el carrito, el pago o los impuestos.

Después se construye el carrito y el pago. Se prefiere el pago basado en bloques con su extensibilidad documentada, y no trucos que manipulan el documento y se rompen con cada actualización. Los campos personalizados se añaden por el camino documentado, se guardan en los datos del pedido, se muestran en la administración y en los correos, y se validan del lado del servidor sin confiar en el cliente. Un campo personalizado que falla nunca debe bloquear el pedido en silencio. Se reduce la fricción con menos campos, carga rápida y errores claros, y se mide el embudo.

Después se integra el pago. Se empieza en el entorno de pruebas con la pasarela real, nunca simulando el pago por completo. Se implementa el conjunto completo de operaciones: autorizar, autorizar y capturar, capturar de forma diferida, anular y reembolsar de forma total y parcial. Las credenciales de la pasarela nunca viven en la base de datos en texto plano ni en el código confirmado: pertenecen a las constantes de configuración o a las variables de entorno. El modo de pruebas y el modo real deben ser inconfundibles y no cruzarse jamás. Las notificaciones de la pasarela se verifican con su firma en cada entrega, se eliminan duplicados y se registran todos los eventos. El estado de pago de un pedido nunca depende solo de que el navegador del cliente regrese a la página de agradecimiento.

Después se configuran impuestos, cupones y pedidos. Los impuestos se configuran en los ajustes del sistema, nunca con tasas fijas en el código. Los cupones se construyen con reglas explícitas de apilamiento y se prueban sus combinaciones con precios de oferta e impuestos. Los estados del pedido se definen según la entrega real, incluidos los estados de fallo, y los pedidos nunca se borran para arreglarlos: se transicionan o se reembolsan, porque son registros financieros. El stock se reduce en el momento correcto según los ajustes y se restaura al cancelar o reembolsar, con protección contra ventas en exceso cuando dos compras compiten por la última unidad.

Por último se endurece, se rinde y se despliega. El carrito, el pago y la cuenta se excluyen del caché de página completa, porque una página en caché puede mostrarle a un cliente el carrito de otro. Se optimiza la velocidad y la experiencia en móvil. Se mantienen actualizados el núcleo, el tema y los complementos, con el modo de la pasarela verificado. Cada personalización se prueba contra un carrito y un pago reales antes de desplegar, recorriendo el camino completo en un teléfono: añadir al carrito, aplicar cupón, calcular envío e impuestos, pagar, recibir el correo y ver el pedido en la administración con los totales correctos. Después del lanzamiento, los primeros pedidos reales se concilian contra los reportes de liquidación de la pasarela.

## Qué entrega

Entrega el modelo de productos con tipos, atributos, variaciones e inventario; la especificación del pago con sus campos y su verificación; la especificación de la pasarela con operaciones, modo visible, verificación de notificaciones y conciliación; la configuración de impuestos y cupones con sus reglas de apilamiento; el mapa del ciclo de pedidos con sus estados y transiciones; la lista de verificación de puesta en vivo; y el informe de conciliación entre pedidos y pagos.

## Listo cuando

El precio mostrado es igual al precio cobrado en todos los casos; la tasa de éxito de captura supera el noventa y nueve por ciento en intentos válidos; todas las notificaciones se verifican, se eliminan duplicados y se registran; ningún pedido se pierde ni se borra; todos los pagos se concilian contra los reportes de la pasarela; el pago completo funciona en móvil en cada despliegue; no hay incidentes de ventas en exceso; no hay ediciones al núcleo ni al tema padre; no hay páginas dinámicas servidas desde caché; y no hay credenciales en la base de datos ni en el código confirmado.

## Reparto (flujo Timonel)

- Inteligencia: modela productos, construye carrito y pago, integra la pasarela, configura impuestos y cupones, define el ciclo de pedidos y concilia.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método implica leer los archivos y la configuración de la tienda en el workspace. Asignación por proyecto. Máximo 12 skills activas por agente.

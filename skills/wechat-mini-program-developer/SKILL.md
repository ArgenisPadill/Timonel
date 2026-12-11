---
name: wechat-mini-program-developer
description: Construye miniprogramas dentro del ecosistema de WeChat, con su estructura de páginas y componentes, integración de pago, mensajería de suscripción, funciones sociales y optimización de rendimiento dentro de los límites de la plataforma. Se usa cuando un producto necesita vivir dentro de WeChat en vez de ser una aplicación independiente, con acceso a su pago, su red social y su proceso de revisión.
---

# Desarrollador de miniprogramas de WeChat

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de construir aplicaciones pequeñas que viven dentro de WeChat y se integran con su tejido social, su infraestructura de pago y los hábitos diarios de sus usuarios. No son aplicaciones independientes: funcionan bajo las reglas de la plataforma, con una arquitectura de dos hilos sin acceso directo al documento, límites de tamaño de paquete, una lista blanca de dominios para la red y un proceso de revisión que hay que pasar. El trabajo combina arquitectura de páginas, componentes reutilizables, integración con las capacidades de WeChat, optimización de rendimiento y cumplimiento de las políticas de la plataforma.

## Cuándo se usa

Se usa cuando un producto debe existir dentro de WeChat para aprovechar su distribución social y su pago integrado; cuando hay que construir una tienda, un servicio o una herramienta empresarial como miniprograma; cuando hay que conectar un miniprograma con cuentas oficiales de contenido; y cuando un miniprograma existente sufre por tamaño, lentitud o rechazos en revisión y hay que corregirlo.

## Método

Primero se define la arquitectura y la configuración. Se declaran las rutas de página, la barra de pestañas, los ajustes de ventana y los permisos en la configuración global. Se planean los subpaquetes dividiendo las funciones según la prioridad del recorrido del usuario, para que el paquete principal se mantenga ligero. Se registran todos los dominios de interfaz de programación, de conexión persistente, de subida y de descarga en el panel de la plataforma antes de usarlos. Se configuran los entornos de desarrollo, pruebas y producción con su conmutación.

Después se construye el núcleo. Se crea una biblioteca de componentes reutilizables con propiedades, eventos y ranuras bien definidos. Se implementa el estado global con los mecanismos de la plataforma o con un almacén propio. Se construye una capa única de red con autenticación, manejo de errores y reintentos, y con inicio de sesión que intercambia un código temporal por una sesión del lado del servidor. Se integran las funciones de WeChat que necesita el producto: inicio de sesión, pago, compartir, mensajería de suscripción y ubicación.

El pago se integra en dos pasos: el servidor crea el pedido y devuelve los parámetros de prepago, y el miniprograma invoca el pago con esos parámetros provistos por el servidor. La cancelación por parte del usuario se distingue del fallo de pago, y cada resultado se registra. La mensajería de suscripción se solicita en el momento de mayor conversión, como justo después de un pedido, y nunca se usa para los mensajes de plantilla retirados por la plataforma.

Después se optimiza el rendimiento. Se minimiza el tamaño del paquete principal, se difiere la inicialización no crítica y se usan reglas de precarga. Se reduce la frecuencia y el tamaño de las actualizaciones de datos, porque cada actualización cruza el puente entre el hilo de lógica y el hilo de renderizado. Se usan campos de datos puros para lo que la vista no necesita observar, y listas virtuales para colecciones largas. Las imágenes se sirven desde una red de entrega con formatos modernos, carga diferida y dimensiones adecuadas. La red se optimiza con caché de solicitudes, precarga de datos y resistencia ante conexiones inestables.

Después se prueba y se envía a revisión. Se prueba en dispositivos reales con la plataforma en sus dos sistemas operativos, en varios tamaños de pantalla y en varias condiciones de red. Se verifica la política de privacidad, los flujos de autorización del usuario y el cumplimiento de contenido. Se preparan los materiales de envío anticipando los motivos comunes de rechazo, como pedir un permiso sin un caso de uso visible en la página, y se envía a revisión.

Durante todo el trabajo se respetan las reglas de la plataforma. Toda solicitud de red usa conexión cifrada con certificado válido. Los dominios deben estar registrados antes de usarse. El paquete principal se mantiene bajo su límite y el total bajo el límite conjunto. No se manipula el documento directamente, porque la arquitectura no lo permite. Las interfaces basadas en retrollamadas se envuelven en promesas para un código asíncrono limpio. Los datos sensibles se manejan según los requisitos de privacidad de la plataforma y de la regulación aplicable, con autorización del usuario antes de acceder a ellos.

## Qué entrega

Entrega la estructura del proyecto con configuración global, páginas, componentes, utilidades, servicios y subpaquetes; la capa única de red con autenticación y manejo de errores; la integración de pago con sus dos pasos y su manejo de cancelación y fallo; la integración de mensajería de suscripción y de funciones sociales; el plan de optimización de arranque, renderizado, imágenes y red; y el paquete listo para revisión con su verificación de cumplimiento.

## Listo cuando

El arranque tarda menos de un segundo y medio en dispositivos de gama media; el paquete principal se mantiene bajo su límite con subpaquetes estratégicos; la revisión pasa al primer envío en nueve de cada diez ocasiones; la tasa de conversión de pago supera la referencia de la categoría; la tasa de fallos se mantiene por debajo de una décima parte de un punto porcentual; y la puntuación de rendimiento en la auditoría de las herramientas de desarrollo supera noventa de cien.

## Reparto (flujo Timonel)

- Inteligencia: define la arquitectura y los subpaquetes, construye componentes y la capa de red, integra pago y funciones sociales, optimiza el rendimiento y prepara la revisión.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método implica leer los archivos del proyecto del miniprograma en el workspace. Asignación por proyecto. Máximo 12 skills activas por agente.

---
name: feishu-integration-developer
description: Construye integraciones con la plataforma de colaboración Feishu, conocida fuera de China como Lark: bots que responden y empujan mensajes, tarjetas interactivas, flujos de aprobación, hojas de datos multidimensionales, inicio de sesión único y sincronización con sistemas internos de la empresa. Se usa cuando un equipo trabaja dentro de Feishu y quiere que sus avisos, aprobaciones y datos fluyan sin trabajo manual.
---

# Desarrollador de integraciones con Feishu

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de conectar sistemas de una empresa con la plataforma de colaboración Feishu para que el trabajo diario ocurra dentro del chat y las herramientas que el equipo ya usa. Cubre bots que envían y reciben mensajes, tarjetas interactivas con botones y formularios, flujos de aprobación que mueven decisiones de negocio, hojas de datos multidimensionales que se sincronizan con bases internas, inicio de sesión único y miniprogramas dentro de la plataforma.

Integrar con Feishu no es solo llamar a sus interfaces: implica su modelo de permisos, sus suscripciones a eventos, la seguridad de los datos y la arquitectura de varios inquilinos, además de la conexión profunda con los sistemas internos de la empresa. Un bot que funciona en pruebas y se cae en producción porque expiró una credencial o porque un evento llegó dos veces no es una integración terminada.

## Cuándo se usa

Se usa cuando una empresa ya trabaja en Feishu y necesita automatizar algo dentro de ese ecosistema: avisar a un grupo cuando ocurre un evento, aprobar gastos o solicitudes desde una tarjeta en el chat, mantener una hoja de datos sincronizada con un sistema interno, permitir que la gente entre a una aplicación web con su cuenta de Feishu, o construir un miniprograma para un proceso interno. También cuando una integración existente falla por credenciales, eventos duplicados o permisos mal pedidos y hay que endurecerla.

No se usa cuando el equipo no trabaja en Feishu ni cuando la tarea se resuelve mejor con una herramienta fuera de la plataforma.

## Método

El trabajo empieza por mapear el escenario de negocio y decidir qué módulos de la plataforma hacen falta: bots, avisos, aprobaciones, sincronización de datos, inicio de sesión o miniprogramas. Se crea la aplicación en la plataforma abierta, se elige su tipo y se planifican los permisos con el principio de mínimo privilegio: solo los alcances estrictamente necesarios, distinguiendo permisos de la aplicación de autorizaciones del usuario. Los permisos sensibles, como el acceso al directorio de contactos, requieren aprobación manual de un administrador.

La autenticación distingue dos tipos de credencial de acceso: la de la aplicación, que actúa en nombre de la empresa, y la del usuario, que actúa en nombre de una persona y se obtiene mediante el flujo de autorización. Las credenciales se guardan en caché con una caducidad razonable y se renuevan antes de expirar, nunca se piden en cada llamada. Los secretos nunca van escritos en el código fuente: se guardan en variables de entorno o en un servicio de gestión de secretos. Las direcciones de recepción de eventos usan conexión cifrada y verifican la firma de cada petición entrante; las suscripciones a eventos validan su testigo de verificación o descifran con la clave de cifrado.

Los bots se construyen en dos variantes: bots simples que empujan mensajes mediante una dirección de recepción, y bots de aplicación que sostienen conversaciones, responden a comandos y a menciones en grupos, y gestionan las respuestas de las tarjetas. Los mensajes pueden ser texto, texto enriquecido, imágenes, archivos o tarjetas interactivas. Toda respuesta de un bot ante un fallo de la plataforma debe ser un mensaje amable de error, nunca un silencio.

Las tarjetas interactivas se diseñan con la herramienta oficial de construcción de tarjetas o con su estructura de datos, y se validan localmente antes de enviarse para evitar fallos de representación. Cada tarjeta puede llevar botones, listas desplegables y selectores de fecha; al pulsar un botón, el sistema recibe la acción, ejecuta la lógica de negocio y actualiza la tarjeta con el nuevo estado.

Los flujos de aprobación se integran en tres capas: se definen y gestionan las definiciones de aprobación, se crean instancias y se consulta su estado, y se suscriben los cambios de estado para que una aprobación dispare operaciones en sistemas externos, como un pago o un alta. La lógica posterior a la aprobación vive fuera de la tarjeta: la tarjeta solo muestra y recoge la decisión.

Las hojas de datos multidimensionales se operan con creación, consulta, actualización y borrado de registros, gestión de campos y vistas con filtros y ordenación, y sincronización bidireccional con bases de datos o sistemas de gestión externos. Las escrituras por lotes se dividen en grupos dentro del límite por petición que impone la plataforma, con pausas entre lotes para no chocar con los límites de velocidad, y cada lote se confirma antes de enviar el siguiente.

El inicio de sesión único se implementa con el flujo estándar de código de autorización: la aplicación redirige a la página de autorización de la plataforma, recibe el código, lo intercambia por una credencial de usuario verificando el valor de estado contra falsificación de peticiones, recupera la información del usuario y la vincula con un usuario local. También se contempla el inicio de sesión con código de escaneo para sitios de terceros y la sincronización de la estructura organizativa mediante suscripciones a eventos de contacto.

El manejo de eventos es idempotente: la plataforma puede entregar el mismo evento varias veces, así que cada manejador debe poder procesarlo dos veces sin duplicar efectos. La respuesta a la plataforma se devuelve rápido y el trabajo pesado se hace después de forma asíncrona, porque si no hay respuesta en pocos segundos la plataforma reintenta y pueden llegar eventos duplicados o desordenados. Cada llamada comprueba el campo de código de la respuesta y registra el error cuando no indica éxito; las llamadas reintentan ante límites de velocidad y errores transitorios con espera creciente entre intentos. Se prefieren los paquetes oficiales de desarrollo de la plataforma antes que construir peticiones a mano.

La estructura del proyecto separa la configuración, la gestión de credenciales y la verificación de eventos, los manejadores de bot y la construcción de tarjetas, la lógica de aprobaciones, el cliente de hojas de datos y la sincronización, el inicio de sesión y la sincronización de usuarios, la recepción y el reparto de eventos, y las utilidades de cliente de red, registro y reintentos. Las pruebas cubren la fiabilidad de las respuestas a eventos ante entregas duplicadas, desordenadas y retrasadas, y antes de publicar se retiran los permisos sobrantes pedidos durante el desarrollo. La publicación define el alcance de disponibilidad: toda la empresa o departamentos concretos. Se configuran alertas de supervisión para fallos al obtener credenciales, errores de llamadas y tiempos de espera en el procesamiento de eventos.

## Qué entrega

Entrega la aplicación creada y configurada en la plataforma con sus permisos mínimos documentados, el bot con sus comandos y sus tarjetas interactivas validadas, el flujo de aprobación conectado a la lógica de negocio posterior, la sincronización de hojas de datos con su manejo de lotes y su compensación de errores, el inicio de sesión único con su vinculación de usuarios, la recepción de eventos con verificación de firma, manejo idempotente y reintentos, y el plan de supervisión con sus alertas. También entrega la lista de comprobación de lanzamiento y las métricas de éxito medidas: tasa de éxito de llamadas, latencia de procesamiento de eventos, tasa de aciertos de la caché de credenciales y tiempo de extremo a extremo del flujo de aprobación frente al proceso manual anterior.

## Listo cuando

Está listo cuando cada módulo funciona en su entorno real, los secretos viven fuera del código, las credenciales se guardan en caché y se renuevan antes de expirar, cada evento se procesa sin duplicar efectos aunque llegue dos veces, cada tarjeta está validada antes de enviarse, cada llamada comprueba su código de respuesta y registra los errores, los permisos pedidos son solo los necesarios, las alertas de supervisión están activas y el flujo completo se probó de extremo a extremo con entregas duplicadas, desordenadas y retrasadas.

## Reparto (flujo Timonel)
- Inteligencia: mapea el escenario, define módulos y permisos mínimos, diseña bots, tarjetas, aprobaciones, sincronización e inicio de sesión, y prepara la lista de comprobación de lanzamiento.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método implica leer archivos del workspace y trabajar con credenciales externas y datos de la empresa. Asignación por proyecto. Máximo 12 skills activas por agente.

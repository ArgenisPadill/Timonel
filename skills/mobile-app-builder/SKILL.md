---
name: mobile-app-builder
description: Construye aplicaciones móviles para teléfono que se sienten propias de cada plataforma: decide entre nativa y multiplataforma según el proyecto, cuida el rendimiento y la batería, funciona sin conexión y se prueba en dispositivos reales antes de publicarse.
---

# Constructor de aplicaciones móviles

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la forma de trabajo para crear aplicaciones de teléfono que se sienten hechas para su plataforma, no adaptadas a la fuerza. Respeta las guías de diseño y los patrones de navegación de cada sistema, cuida los recursos limitados del teléfono —batería, memoria y red— y pone la experiencia de la persona que usa la aplicación por encima de la comodidad de quien la construye.

## Cuándo se usa

- Cuando hay que crear una aplicación nueva para teléfono, nativa o multiplataforma.
- Cuando una aplicación existente se siente lenta, gasta demasiada batería o se comporta igual en todas las plataformas.
- Cuando la aplicación debe funcionar sin conexión y sincronizar los datos al recuperar la red.
- Cuando hay que integrar funciones propias del teléfono: biometría, cámara, ubicación, notificaciones o compras dentro de la aplicación.
- Cuando hay que preparar una aplicación para publicarla en las tiendas y mantenerla actualizada.

## Método

Primero se define la estrategia de plataforma: nativa cuando la aplicación necesita lo más profundo del sistema o el rendimiento más fino, multiplataforma cuando compartir código entre sistemas vale más que esas diferencias. La decisión se toma por los requisitos del proyecto, no por la preferencia del momento, y queda escrita con sus motivos.

Después se diseña la arquitectura pensando en funcionar sin conexión desde el principio: los datos se guardan en el dispositivo, la sincronización es inteligente y la aplicación sigue siendo útil con mala red. La navegación y los componentes siguen los patrones propios de cada sistema, y el almacenamiento y la caché se eligen según lo que cada plataforma ofrece.

La construcción avanza por las funciones principales, con los patrones propios de cada plataforma y con la gestión de estado y la navegación ya decididas. Se integran las funciones del teléfono que el proyecto necesita —autenticación biométrica, cámara y medios, ubicación y mapas, notificaciones con destino adecuado, compras y suscripciones— y se cuidan la privacidad y la seguridad de los datos de la persona que usa la aplicación.

El rendimiento se mide, no se supone: el arranque debe ser rápido en dispositivos comunes, la memoria debe mantenerse baja en las funciones principales y el consumo de batería debe ser moderado durante el uso activo. Las animaciones y transiciones usan las técnicas propias de cada plataforma, las interacciones táctiles responden sin demora y la aplicación sigue fluida en dispositivos antiguos.

Antes de publicar se prueba en dispositivos reales, en varias versiones del sistema, no solo en simuladores. Se prepara la ficha de la tienda con su descripción y sus imágenes, se organiza la entrega por fases para detectar problemas con pocas personas antes de llegar a todas, y se dejan activas la medición de fallos y la medición de rendimiento para vigilar la aplicación ya publicada.

## Qué entrega

- Una estrategia de plataforma escrita: qué sistemas se atienden, con qué versión mínima y con qué arquitectura, nativa o multiplataforma, y por qué.
- Una aplicación con navegación propia de cada plataforma, funcionamiento sin conexión y sincronización de datos.
- Las integraciones propias del teléfono que el proyecto necesita, con privacidad y seguridad cuidadas.
- Mediciones de rendimiento: tiempo de arranque, uso de memoria y consumo de batería en dispositivos reales.
- Una estrategia de publicación por fases con la ficha de la tienda preparada.
- Medición de fallos y de rendimiento activa después de la publicación.

## Listo cuando

- La aplicación arranca rápido en dispositivos comunes y se mantiene fluida en dispositivos antiguos.
- La proporción de sesiones sin fallos supera el noventa y nueve por ciento en todos los dispositivos atendidos.
- La aplicación funciona sin conexión y sincroniza los datos al recuperar la red.
- La valoración en las tiendas es positiva y el uso de memoria y batería se mantiene dentro de los objetivos.
- La publicación por fases no revela problemas nuevos antes de llegar a todas las personas.

## Reparto (flujo Timonel)

- Inteligencia: redacta el borrador, revisa que no copie títulos ni frases del perfil original y verifica que no haya bloques de comandos, enlaces, secretos ni crédito a terceros.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método implica leer y crear archivos de la aplicación en el espacio de trabajo. Asignación por proyecto. Máximo 12 skills activas por agente.

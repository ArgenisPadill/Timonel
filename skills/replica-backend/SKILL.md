# replica-backend — borrador propio de Timonel

## Qué es

Esta skill construye el servidor de la reconstrucción: autenticación, migraciones de base de datos y reglas de acceso, pagos, correo, trabajos en segundo plano e integraciones por interfaces oficiales. Su centro es la confianza: claves propias, modo de pruebas primero y verificación en el servidor, nunca en el cliente.

## Cuándo se usa

- Cuando el usuario quiere añadir inicio de sesión, configurar la autenticación o conectar la base de datos
- Cuando pide pagos, envío de correo o una integración con un servicio externo
- Cuando la construcción corre sobre datos falsos y hay que poner la capa real

## Método

1. Autenticación: registro por correo con verificación, restablecimiento de contraseña y enlace mágico si la original lo tiene; inicio con proveedores externos usando las aplicaciones propias del usuario; sesiones con cookies seguras de solo lectura por el servidor; cierre de sesión en todas partes; roles y equipos si el mapa los tiene (propietario, administrador, miembro), con una sola función que responde si un usuario puede hacer algo sobre un registro; y borrado de cuenta que borra de verdad.
2. Base de datos: migraciones desde la arquitectura, guardadas y ejecutadas por el procedimiento de despliegue; reglas de acceso en cada tabla (seguridad a nivel de fila donde el alojamiento lo dé, o la función de autorización llamada en cada consulta); comprobarlo con un segundo usuario que no debe recibir nada; datos de ejemplo realistas, sin personas reales; respaldos activados.
3. Pagos: pago alojado para suscribirse a un plan y portal del cliente para cambios y cancelaciones, sin construir formularios de tarjeta. Notificaciones de pago con firma verificada, identificador guardado y cada manejador idempotente (las notificaciones se reintentan). El estado de la suscripción vive en la base de datos, actualizado por las notificaciones y leído por la aplicación, nunca confiando en el cliente. Cancelar es un clic.
4. Correo y trabajos: correo transaccional desde el dominio propio, con plantillas escritas de cero; trabajos para todo lo que depende del tiempo (recordatorios, resúmenes, sincronización, limpieza), con reintentos y registro de fallos. Horas en tiempo universal, mostradas en la zona del usuario.
5. Integraciones: por cada integración de la matriz, la interfaz oficial, los permisos mínimos necesarios, el proceso de revisión del proveedor y sus límites. Los permisos que exigen verificación del proveedor antes del lanzamiento público se empiezan pronto y se anotan.
6. Aplicar la lista de seguridad: secretos solo en variables de entorno, archivos de entorno ignorados, nada en los paquetes del cliente; entradas validadas en el servidor en cada ruta; autorización comprobada en cada lectura y escritura, probada con un segundo usuario; límites de uso en autenticación, registro y todo lo que envía correo o mensajes; firmas de notificaciones verificadas; subidas con límite de tamaño y tipo, servidas desde otro dominio o contenedor; sin datos de usuario en direcciones ni registros; dependencias auditadas; y política de privacidad que liste cada procesador (pagos, correo, alojamiento, analítica).

## Qué entrega

- Autenticación, base de datos, pagos en modo de pruebas, correo e integraciones funcionando
- Archivo de ejemplo con los nombres de todas las variables de entorno, sin valores
- Documento de servidor con la lista de seguridad marcada y las filas de la matriz actualizadas

## Listo cuando

- Un segundo usuario no recibe nada que no sea suyo
- Los pagos están en modo de pruebas y las notificaciones se verifican y son idempotentes
- Cada tabla tiene su regla de acceso y cada ruta valida entradas y autorización en el servidor
- Los secretos están solo en variables de entorno y la política de privacidad lista cada procesador

## Reparto

- La skill construye el servidor, escribe las migraciones y aplica la lista de seguridad
- El usuario crea las cuentas y las claves de cada servicio y las pone en su archivo de entorno; la skill nunca se registra en servicios, ni escribe contraseñas, tarjetas ni claves en vivo
- La skill solo usa interfaces oficiales y públicas con las claves propias del usuario; nunca llama a los puntos privados de la aplicación original, nunca reutiliza su cliente de autorización y nunca pasa por ella como intermediaria

Aprobación por riesgo: ALTO

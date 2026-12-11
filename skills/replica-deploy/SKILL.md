# replica-deploy — borrador propio de Timonel

## Qué es

Esta skill pone el clon en vivo en el dominio propio del usuario: una puerta de salida con comprobaciones (pruebas en verde, imprescindibles de paridad hechos, barrido de marca limpio, ficha revisada y páginas legales en su lugar), base de datos y variables de producción, alojamiento, registros de dominio y de correo, pagos en vivo, redirecciones de inicio de sesión, vigilancia y builds móviles a pruebas. Su centro es la puerta de salida: nada sale sin que todo pase, y cualquier fallo detiene el despliegue.

## Cuándo se usa

- Cuando el usuario quiere poner el clon en vivo, conectarlo a su dominio o publicarlo
- Cuando pide pasar a producción o publicar la aplicación
- Después del lanzamiento

## Método

1. Pasar el pre-vuelo y anotar cada resultado en el documento de despliegue: suite de pruebas en verde; ningún error abierto de los dos niveles más altos; paridad con todos los imprescindibles hechos y su puntuación; barrido de cambio de marca limpio; ficha de tienda revisada si se publica en tiendas; build de producción en verde; y a mano: política de privacidad y términos en vivo con cada procesador listado, aviso de cookies si se usan cookies no esenciales en Europa o Reino Unido, borrado de cuenta funcionando, y favicón, títulos, imagen social, correos e icono de aplicación propios. Cualquier fallo detiene el despliegue: decir cuál y por qué.
2. Preparar los servicios de producción: un proyecto de base de datos separado para producción (nunca el de desarrollo), respaldos activados y migraciones corridas por el despliegue, no a mano; variables de entorno en el alojamiento para producción, que coincidan con el archivo de ejemplo, con las claves en vivo solo aquí; pagos en vivo (recrear productos y precios, añadir el punto de notificaciones de producción con su secreto, probar una compra real y reembolsarla); inicio de sesión con el dominio de producción añadido a las direcciones de retorno y orígenes autorizados de cada proveedor (los permisos que exigen verificación deben estar aprobados o solo podrán entrar usuarios de prueba); y dominio de envío de correo verificado.
3. Conectar alojamiento y dominio: conectar el repositorio para que la rama principal despliegue y las propuestas tengan vistas previas. El dominio, después de que el usuario lo compre en cualquier registrador: registro A para el ápice con la dirección del alojamiento, registro de nombre canónico para el subdominio web con el destino del alojamiento, y registro de texto de verificación si lo piden. Correo con sus registros: remitente autorizado, firma de dominio y política de correo que empieza permisiva y se endurece cuando los informes salen limpios. Sin estos, los correos de confirmación van al spam. Elegir un anfitrión canónico (ápice o web) y redirigir el otro. El cifrado es automático en los alojamientos habituales; comprobarlo.
4. Vigilar: seguimiento de errores, comprobaciones de disponibilidad en la página principal y en la interfaz del ciclo central, registros guardados, analítica (una que respete la privacidad evita el aviso de cookies) y una alerta al correo o teléfono del usuario. Luego hacer el ciclo central en el sitio en vivo, y pedir al usuario que lo haga en su teléfono.
5. Móvil, si hay aplicación: builds a pruebas internas en ambas tiendas con la plataforma de builds móviles, o archivo en el entorno de desarrollo de cada sistema. El usuario es dueño de las cuentas de desarrollador. Primero beta, luego revisión con la ficha de la skill de lanzamiento.

## Qué entrega

- Documento de despliegue con cada comprobación y su resultado, la dirección en vivo, los registros fijados y qué vigilar la primera semana
- El clon en vivo con el nombre propio del usuario

## Listo cuando

- El pre-vuelo pasó completo y ningún fallo quedó sin resolver
- La base de datos de producción es separada, con respaldos y migraciones por despliegue
- Los pagos en vivo tienen su compra real probada y reembolsada, y el correo verificado
- El dominio resuelve con cifrado y el ciclo central funciona en vivo, en escritorio y en teléfono

## Reparto

- La skill corre las comprobaciones, prepara los servicios, conecta el dominio y vigila
- El usuario da el sí para salir en vivo, compra el dominio y entra en sus cuentas; la skill nunca compra un dominio, ni escribe tarjetas, contraseñas ni claves en vivo: escribe los registros exactos, los nombres de variables y los comandos, y el usuario hace los pasos de cuenta
- La skill no publica nada sin el cambio de marca limpio, sin excepciones

Aprobación por riesgo: ALTO

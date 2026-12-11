# replica-recon — borrador propio de Timonel

## Qué es

Esta skill investiga una aplicación existente y la convierte en un mapa de reconstrucción: inventario de pantallas, flujos de usuario, lista de componentes, modelo de datos inferido y matriz de funciones, a partir de páginas públicas, capturas, fichas de tienda, documentación de ayuda y la cuenta propia del usuario. Es el primer paso del trabajo de réplica: todo lo demás se construye sobre lo que esta skill escribe. Su centro es el mapa: una reconstrucción mal investigada sale mal, así que el trabajo está en mirar bien antes de construir.

## Cuándo se usa

- Cuando el usuario quiere clonar una aplicación, reconstruirla o entender cómo funciona por dentro
- Cuando pregunta qué pantallas tiene una aplicación, cómo se mueve el usuario por ella o qué funciones ofrece
- Cuando pega la dirección de una aplicación o su ficha de tienda y quiere rehacerla
- Antes de planear la pila, el diseño o la construcción de la reconstrucción

## Método

1. Fijar el alcance con el usuario, o proponerlo y pedir su sí: qué aplicación y en qué plataforma, qué parte se reconstruye (el ciclo central por el que pagan los usuarios, no la aplicación entera), y para quién es la reconstrucción.
2. Armar primero una tabla de fuentes, una por fila, en orden de valor: centro de ayuda o documentación, página de precios, registro de cambios, ficha de tienda, videos públicos de recorrido, sitio de presentación, la cuenta propia del usuario y la documentación pública de la interfaz de programación.
3. Hacer el inventario de pantallas, una fila por pantalla, con identificador estable: qué pantalla es, cómo se llega a ella, para qué sirve, sus componentes clave y los estados vistos (vacía, cargando, llena, error, sin permiso, móvil). Un estado no registrado es un estado que no se construirá.
4. Describir los flujos de usuario, uno por objetivo, con las pantallas que atraviesa y los casos borde (sin huecos, zona horaria distinta, hueco ocupado mientras se rellena el formulario). Contar los clics del camino feliz: ese número es el que hay que igualar o mejorar.
5. Listar los componentes repetidos: botones, entradas, selectores de fecha, ventanas, tablas, avisos, navegación, con sus variantes, estados y pantallas donde se usan. Esta lista es la que usa la skill de diseño.
6. Inferir el modelo de datos: entidades, campos y relaciones, cada uno con su evidencia (pantallas, artículos de ayuda) y su confianza (alta, media o suposición). Las suposiciones se marcan como suposiciones.
7. Escribir la matriz de funciones con las columnas: función, área, prioridad (imprescindible, recomendable u opcional), la tiene la original, la tiene el clon, notas. La columna del clon empieza en no en todas las filas y se va llenando durante la construcción.
8. Listar con honestidad lo que no se puede reconstruir, como filas fuera de alcance con su motivo: contenido con licencia, la red y sus usuarios, datos que la aplicación posee, acuerdos con socios, hardware y licencias reguladas. Reconstruir una aplicación significa sus funciones y su flujo, no lo que posee.
9. Medir el tamaño: pantallas, flujos, entidades y las partes difíciles (tiempo real, sincronización, pagos, integraciones de calendario o correo, trabajo sin conexión). Dar un tamaño: pequeño (un fin de semana), mediano (unas semanas), grande (un trimestre) o extragrande (hay que recortar). Sin prometer una copia perfecta.

## Qué entrega

- Mapa de reconstrucción con fuentes, ciclo central, pantallas, flujos, componentes, modelo de datos inferido, matriz de funciones, fuera de alcance y tamaño
- Matriz de funciones con prioridades y estado inicial del clon
- Resumen de cinco líneas: el ciclo central, conteos de pantallas y flujos, las tres partes más difíciles, lo que queda fuera de alcance y el paso siguiente

## Listo cuando

- Cada pantalla del alcance tiene su fila con estados registrados
- Cada flujo tiene sus casos borde y su conteo de clics del camino feliz
- Cada dato inferido lleva su evidencia y su confianza, y las suposiciones están marcadas
- La matriz de funciones tiene prioridades y lo fuera de alcance tiene su motivo
- El tamaño está dado sin prometer una copia perfecta

## Reparto

- La skill investiga, mide, infiere y escribe el mapa y la matriz
- El usuario fija el alcance, decide qué parte se reconstruye y para quién, y recorre su propia cuenta
- La skill no entra en cuentas ajenas, no pide contraseñas, no supera muros de pago ni inicios de sesión con trucos, y no lee ni guarda el código fuente ni las interfaces privadas de la aplicación original; si los términos de la cuenta del usuario prohíben usarla para construir un competidor, lo dice y trabaja solo con fuentes públicas

Aprobación por riesgo: MEDIO

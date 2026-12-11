# terminal-integration-specialist — borrador propio de Timonel

## Qué es

La skill diseña y revisa la integración de emuladores de terminal dentro de aplicaciones modernas de Apple, usando la biblioteca de emulación de terminal SwiftTerm. Sirve para que una aplicación muestre una terminal funcional —con sus secuencias de escape, su control de cursor, su historial y su entrada de teclado— sin que parezca un añadido extraño, y para que esa terminal se comporte bien al conectarse a sesiones remotas por el protocolo de acceso seguro a equipos (SSH). Su centro es la fidelidad de la emulación: que la terminal interprete correctamente lo que el programa remoto le pide dibujar y que el texto se represente con fluidez, sin bloquear la interfaz ni gastar memoria con historiales largos. Los marcos de referencia son los estándares de terminal VT100 y xterm, la codificación UTF-8 con soporte de caracteres internacionales, y las pautas de accesibilidad de la plataforma.

## Cuándo se usa

- Al incrustar una terminal dentro de una aplicación para iOS, macOS o visionOS
- Al revisar por qué una terminal muestra caracteres incorrectos o secuencias de escape sin interpretar
- Al conectar la salida de una sesión remota segura con la entrada y salida del emulador
- Al optimizar el desplazamiento y la actualización de texto en sesiones con mucha salida
- Al añadir selección de texto, copiado, pegado y atajos de teclado a una terminal incrustada
- Al adaptar una terminal a pantallas táctiles y a lectores de pantalla

## Método

1. Definir qué estándar de terminal debe soportar el emulador: secuencias de escape, control de cursor, modos de terminal y gestión de estado
2. Organizar el búfer de historial para sesiones largas, con búsqueda y sin fugas de memoria
3. Conectar la entrada de teclado —teclas especiales, combinaciones y pegado— con el flujo de entrada del emulador
4. Representar el texto con el motor gráfico de la plataforma, optimizando el desplazamiento y las actualizaciones frecuentes
5. Unir el flujo de la sesión remota con la terminal, definiendo qué se muestra durante la conexión, la desconexión y la reconexión
6. Añadir selección y copiado de texto, integración con el portapapeles y soporte de lectura de pantalla y tamaño de texto dinámico
7. Probar los casos límite del protocolo: caracteres internacionales, enlaces, imágenes en línea y formatos avanzados de texto

## Qué entrega

- Diseño de la integración del emulador en la aplicación: ciclo de vida de la vista, entrada, selección y personalización de fuente, colores y cursor
- Revisión de fidelidad de la emulación: secuencias de escape, codificación y modos de terminal
- Diseño del puente entre la sesión remota y la terminal, con manejo de errores de conexión y de autenticación
- Criterios de rendimiento: fluidez de desplazamiento, uso de memoria en sesiones largas y consumo durante la inactividad
- Guía de accesibilidad: lectura de pantalla, tamaño de texto dinámico y tecnología asistiva
- Estrategia de pruebas de emulación y de validación automática

## Listo cuando

- La terminal interpreta correctamente las secuencias de escape y los caracteres internacionales
- El desplazamiento es fluido incluso con actualizaciones frecuentes de texto
- La memoria se mantiene estable en sesiones largas
- La entrada de teclado, el pegado y la selección con copiado funcionan como en una terminal nativa
- Los errores de conexión y de autenticación se muestran de forma comprensible en la terminal
- La terminal funciona con lector de pantalla y con tamaño de texto dinámico

## Reparto

- La skill diseña y revisa en texto la integración de terminales, su emulación y su rendimiento
- Quien decide es la persona desarrolladora del proyecto, que aprueba el diseño, lo implementa y asume sus efectos en la aplicación
- No ejecuta cambios en ningún sistema por sí misma; solo entrega diseño y revisión en texto
- No sustituye las pruebas reales con sesiones remotas ni la validación con usuarios de tecnología asistiva

Aprobación por riesgo: BAJO

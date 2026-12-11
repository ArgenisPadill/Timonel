# replica-design — borrador propio de Timonel

## Qué es

Esta skill reconstruye el sistema de diseño de una aplicación para el clon: roles de color, escala tipográfica, espaciado, radios, sombras y cada componente con sus estados, como fichas de diseño más especificaciones de componentes, con recursos propios en lugar de los recursos de la aplicación original. Su centro es el sistema, no la apariencia: los roles, la escala, los patrones y cómo se comporta un formulario o una ventana son lo que se reconstruye; la marca y los recursos de la original no se tocan.

## Cuándo se usa

- Cuando el usuario quiere igualar el diseño, reconstruir el sistema de diseño o sacar los colores y las tipografías
- Cuando pide las fichas de diseño del clon o los componentes con sus estados
- Después de que la skill de arquitectura planea la pila

## Método

1. Medir desde las capturas, sin adivinar, acercando la imagen y tomando los valores con un selector de color: roles de color (fondo, superficie, borde, borde de entrada, texto, texto suave, acento, texto sobre acento, peligro, éxito, aviso) y cuántos grises usa de verdad la aplicación; escala tipográfica (tamaños, alturas de línea, pesos) ajustada a una escala; espaciado (casi siempre base de 4 u 8); radios, sombras y movimiento (dos o tres de cada uno); y estructura (ancho máximo, rejilla, puntos de corte, ancho de barra lateral, alto de cabecera).
2. Escribir las fichas: mantener los nombres de los roles (los valores cambian después con la nueva marca, los nombres no). Generar las propiedades personalizadas y el mapa al tema de estilos, para que los componentes usen los roles y nunca valores sueltos. Añadir la lista de pares por cada combinación de texto y fondo que usa la aplicación.
3. Comprobar el contraste de cada par con el método de proporción de contraste: el mínimo es 4.5 a 1 para texto normal y 3 a 1 para texto grande y para bordes de entrada y anillos de enfoque. Si un par falla, se corrige en las fichas, no por componente. La comprobación se anota como entregable aparte cuando hace falta automatizarla.
4. Escribir una especificación por cada componente de la lista del reconocimiento: variantes, tamaños, estados (por defecto, al pasar el cursor, activo, con foco visible, deshabilitado, cargando), fichas que usa, accesibilidad (elemento real, foco visible, la carga mantiene la etiqueta para lectores de pantalla) y pantallas donde se usa. Cada estado que vio el reconocimiento, más los que debería tener: foco, deshabilitado, cargando, error y vacío. El comportamiento de teclado y lector de pantalla es parte de la especificación.
5. Construir los primitivos una vez, aislados (una ruta de diseño o un catálogo de componentes), antes que ninguna pantalla, usando una base accesible si la pila la tiene. Capturar esa página: esa es la comprobación del sistema de diseño.

## Qué entrega

- Fichas de diseño con roles, pares de contraste, tipografía, espaciado, radios, sombras y movimiento
- Propiedades personalizadas y mapa al tema de estilos
- Especificaciones de componentes con variantes, estados y accesibilidad
- Primitivos construidos y comprobación de contraste sin fallos en el mínimo

## Listo cuando

- Cada rol de color, tamaño y espacio está medido de las capturas, no adivinado
- Las fichas usan nombres de roles y ningún componente lleva valores sueltos
- Todos los pares de texto y fondo pasan el mínimo de contraste
- Cada componente tiene sus estados, incluidos foco, deshabilitado, cargando, error y vacío
- Los primitivos están construidos aislados antes que las pantallas

## Reparto

- La skill mide, escribe las fichas y especifica los componentes
- El usuario aporta las capturas y decide los recursos propios (iconos abiertos, tipografías abiertas, ilustraciones propias)
- La skill nunca toma logotipos, iconos, ilustraciones, fotos, sonidos, fuentes con licencia ni textos de la aplicación original; el color de marca de la original se registra como rol con un valor neutro y se cambia antes del lanzamiento

Aprobación por riesgo: MEDIO

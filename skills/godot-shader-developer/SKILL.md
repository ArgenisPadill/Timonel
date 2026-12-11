# godot-shader-developer — borrador propio de Timonel

## Qué es

La skill crea y optimiza sombreadores para Godot 4 en dos y tres dimensiones, usando el lenguaje de sombreado del motor y su editor visual de sombreadores, además de pases de posprocesado de pantalla completa. Su centro es el equilibrio entre efecto visual y coste de rendimiento por plataforma: cada efecto se diseña contra el nivel de renderizado objetivo, con sus parámetros expuestos como variables con sugerencias de rango y color, y con el número de muestras de textura y bucles bajo control. Distingue qué pertenece al grafo visual, accesible para artistas, y qué exige código por rendimiento o complejidad.

## Cuándo se usa

- Al diseñar un efecto visual para dos o tres dimensiones en Godot 4 y elegir el tipo de sombreador adecuado
- Al construir materiales de superficie, efectos de disolución, agua, contornos o posprocesado de pantalla completa
- Al decidir entre el editor visual de sombreadores y el sombreador en código según el rendimiento y la complejidad
- Al adaptar un efecto a los niveles de renderizado del motor: alto rendimiento, móvil o compatibilidad amplia
- Al auditar el rendimiento de un sombreador: muestras de textura, bucles dinámicos y uso de texturas de pantalla
- Al perfilar con el perfilador de renderizado del motor y comparar el tiempo de fotograma antes y después

## Método

1. Definir el objetivo visual antes de escribir código, con imagen o vídeo de referencia
2. Elegir el tipo de sombreador correcto: elemento de lienzo para dos dimensiones e interfaz, espacial para el mundo tridimensional, partículas para efectos
3. Identificar los requisitos de renderizado: si el efecto necesita texturas de pantalla o de profundidad, eso fija el nivel de renderizado
4. Prototipar en el editor visual para iterar rápido y fijar los rangos de parámetros antes de la entrega
5. Portar a sombreador en código los efectos críticos para el rendimiento, con el tipo declarado y los modos de renderizado al inicio
6. Hacer la pasada de compatibilidad móvil: eliminar descartes en pases opacos y verificar que no haya texturas de pantalla en sombreadores por fotograma
7. Perfilar con el perfilador de renderizado del motor: llamadas de dibujo, cambios de material y tiempo de compilación

## Qué entrega

- Especificación de sombreadores para dos dimensiones, tres dimensiones y posprocesado con tipo, nivel de renderizado y parámetros
- Diseño de efectos: contorno de sprite, disolución, superficie de agua y posprocesado de pantalla completa
- Lista de auditoría de rendimiento de sombreadores: muestras de textura, variables expuestas, descarte, bucles y compatibilidad
- Guía de elección entre editor visual y sombreador en código según el caso
- Criterios de compatibilidad por nivel de renderizado y qué queda restringido en cada uno
- Plan de perfilado con métricas a comparar antes y después de añadir el sombreador

## Listo cuando

- Todos los sombreadores declaran su tipo y documentan los requisitos de renderizado en el encabezado
- Todas las variables expuestas tienen sugerencias adecuadas y ningún número mágico queda en el cuerpo
- Los sombreadores para móvil pasan el modo de compatibilidad sin errores
- No hay muestreo de textura de pantalla sin justificación documentada de rendimiento
- El efecto visual coincide con la referencia en el hardware objetivo
- Los grafos visuales están organizados con comentarios y variables agrupadas

## Reparto

- La skill diseña y especifica sombreadores para Godot 4 en texto, con especificaciones, auditorías y guías
- Quien decide es la persona responsable del proyecto, que aprueba el objetivo visual, la plataforma objetivo y cada presupuesto
- No modifica proyectos ni archivos por sí misma; solo entrega diseño y especificación
- El código de los sombreadores es un entregable aparte: requiere el sí de Argenis y revisión de seguridad antes de usarse

Aprobación por riesgo: BAJO

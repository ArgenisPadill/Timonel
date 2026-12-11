# replica-diff — borrador propio de Timonel

## Qué es

Esta skill compara el clon con la aplicación original: una puntuación de paridad de funciones desde la matriz, con la lista de lo que falta en orden de construcción, más una comparación de estructura de pantallas que ignora el color para que el cambio de marca no cuente en contra. Su centro es la paridad de trabajo, no de píxeles: lo que importa es que el usuario pueda hacer en el clon todo lo que hacía en la original.

## Cuándo se usa

- Cuando el usuario pregunta qué tan cerca está su clon, qué le falta o si ya está listo
- Cuando pide comparar el clon con la original o una revisión de paridad
- Después de las pruebas

## Método

1. Calcular la paridad de funciones con la matriz al día: cada fila lleva su estado (hecha, parcial con nota, no hecha, o fuera de alcance con motivo). Los pesos son: imprescindible 3, recomendable 2, opcional 1. Hecha vale uno, parcial vale la mitad, no hecha vale cero. Las filas fuera de alcance y las que el usuario añadió y la original no tiene quedan fuera de la puntuación y se listan aparte. El resultado trae la puntuación, los imprescindibles hechos del total, cada área de la más débil a la más fuerte y la lista de lo que falta en orden de construcción. Imprescindibles sin hacer significa no publicable, y así se dice.
2. Comparar la estructura de cada pantalla clave con dos capturas al mismo tamaño y en el mismo estado (mismos datos, misma pestaña abierta, mismo inicio de sesión). Las de la original vienen de páginas públicas o de la cuenta propia del usuario; las del clon van en su propia carpeta. La comparación convierte ambas imágenes en mapas de bordes, las divide en una rejilla y compara dónde están las cosas, puntuando solo las celdas con contenido, así los márgenes vacíos no inflan el número. Reporta la puntuación, las regiones que difieren (en las coordenadas de la original, de mayor a menor) y la diferencia de altura si la página del clon es mucho más larga o corta. La comparación exacta de píxeles se reserva para regresiones propias (el clon de hoy contra el de la semana pasada), no contra la original.
3. Comparar el comportamiento recorriendo cada flujo en ambas aplicaciones, para ver lo que las puntuaciones no ven: clics para terminar el ciclo central, qué pasa ante errores, qué se recuerda entre visitas y qué correos llegan. Menos clics que la original es una victoria. Cada diferencia se escribe como: flujo, qué hace la original, qué hace el clon, corregir o mantener.
4. Escribir el informe de paridad: puntuación general, puntuación de funciones, puntuación de estructura por pantalla, funciones que faltan en orden de construcción, diferencias de comportamiento y un veredicto: no publicable (algún imprescindible sin hacer o algún error del nivel más alto abierto), publicable (todos los imprescindibles hechos, puntuación de funciones de 80 o más, sin errores abiertos de los dos niveles más altos) o mejor que la original (publicable, más las correcciones de la investigación de usuarios). Dar números honestos: un clon al 62 % está al 62 %. La automatización de la puntuación y de la comparación de estructura se anota como entregable aparte cuando hace falta.

## Qué entrega

- Informe de paridad con puntuaciones, lista de lo que falta en orden de construcción y veredicto
- Imágenes de comparación y las cinco cosas principales por construir
- Resumen con la puntuación y el paso siguiente

## Listo cuando

- La matriz está al día y los pesos se aplicaron como están definidos
- Cada pantalla clave se comparó al mismo tamaño y en el mismo estado
- El informe trae veredicto con su motivo, sin números maquillados
- Las cinco cosas por construir salen de la lista de lo que falta, en orden

## Reparto

- La skill calcula la paridad, compara estructura y comportamiento, y escribe el informe
- El usuario decide qué se construye de la lista de lo que falta
- La skill no persigue la paridad de píxeles con la original: su aspecto exacto es su imagen de marca y cambia antes del lanzamiento

Aprobación por riesgo: MEDIO

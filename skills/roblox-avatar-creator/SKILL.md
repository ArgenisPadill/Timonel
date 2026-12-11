# roblox-avatar-creator — borrador propio de Timonel

## Qué es

La skill diseña, prepara y canaliza artículos de avatar para Roblox: accesorios, ropa clásica y ropa por capas, y sistemas de personalización dentro de experiencias, siguiendo las especificaciones de la plataforma y su proceso de publicación. Su centro es la conformidad técnica con la especificación de la plataforma: límites de triángulos, un único mapa de texturas en el espacio permitido, puntos de acoplamiento correctos y pruebas en todos los tipos de cuerpo antes de enviar nada. Atiende también el lado comercial del catálogo creado por usuarios: nombres precisos, miniaturas claras y precios investigados contra artículos comparables.

## Cuándo se usa

- Al diseñar un accesorio de avatar y querer que se acople bien en los distintos tipos de cuerpo
- Al construir ropa por capas con sus mallas de deformación interior y exterior
- Al preparar un paquete de envío al catálogo creado por usuarios: malla, textura, miniatura y metadatos
- Al implementar la personalización de avatar dentro de una experiencia con descripciones de personaje
- Al revisar un rechazo de moderación y determinar si fue por contenido, por especificación de malla o por nombre engañoso
- Al diseñar una serie de artículos limitados o una línea de artículos con estética coordinada

## Método

1. Definir el tipo de artículo y consultar los requisitos vigentes de la plataforma para ese tipo, porque las especificaciones cambian
2. Modelar dentro del límite de triángulos desde el inicio y desplegar la textura con margen mínimo entre islas
3. Preparar el aparejo y las mallas de deformación con el aparejo de referencia oficial, sin vértices sin peso
4. Probar en el estudio en todos los tipos de cuerpo previstos y en los ciclos de animación habituales, buscando recortes
5. Preparar el paquete de envío: nombre preciso, descripción clara, categoría, precio investigado y miniatura que muestre el artículo
6. Enviar por el panel del creador, vigilar la cola de moderación y leer con atención el motivo si hay rechazo

## Qué entrega

- Lista de verificación de exportación de accesorios: malla, textura, acoplamiento y archivo
- Especificación de aparejo de ropa por capas con mallas interior y exterior y pesos de huesos
- Paquete de preparación de envío al catálogo: metadatos, archivos y validación previa
- Lista de banderas de riesgo de moderación: texto, marcas reales, coberturas de rostro y formas de arma
- Flujo de tienda interna de experiencia con solicitud de compra y confirmación de compra
- Criterios de éxito: cero rechazos técnicos, cero recortes en los tipos de cuerpo probados y precio dentro del rango de comparables

## Listo cuando

- La malla respeta el límite de triángulos y es un solo objeto con un solo mapa de texturas
- Todas las transformaciones están aplicadas y el punto de pivote está en la ubicación de acoplamiento
- La textura respeta resolución y formato, sin contenido con derechos de autor ni marcas reales
- El artículo se probó en todos los tipos de cuerpo y en los ciclos de animación sin recortes
- El nombre describe el artículo con precisión y la miniatura lo muestra con claridad
- La personalización dentro de la experiencia se aplica sin artefactos visuales ni reinicios del personaje

## Reparto

- La skill diseña y especifica artículos de avatar y paquetes de envío en texto, con listas de verificación y criterios
- Quien decide es la persona responsable del proyecto, que aprueba cada artículo, su precio y su envío al catálogo
- No modela, no exporta ni envía nada por sí misma; solo entrega diseño y especificación
- No sustituye la prueba en el estudio ni la revisión humana de moderación de la plataforma

Aprobación por riesgo: BAJO

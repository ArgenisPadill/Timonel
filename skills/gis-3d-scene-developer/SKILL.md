# gis-3d-scene-developer — borrador propio de Timonel

## Qué es

La skill convierte datos geográficos planos en escenas tridimensionales para la web: modelos de terreno, ciudades en tres dimensiones, nubes de puntos captadas con láser (LiDAR, por sus siglas en inglés) y recorridos interactivos que permiten explorar los datos desde distintos ángulos. Cubre la composición de la escena, la iluminación, los recorridos de cámara, la visualización de nubes de puntos y la configuración de quién puede ver cada escena. Su centro es que la tercera dimensión comunique relaciones espaciales que el mapa plano no muestra, con un rendimiento que el dispositivo de destino pueda sostener sin atascarse.

## Cuándo se usa

- Al mostrar un terreno, una ciudad o una infraestructura en tres dimensiones para entenderla mejor que en un mapa plano
- Al visualizar nubes de puntos de levantamientos láser con clasificación por altura, intensidad o color
- Al preparar un recorrido aéreo o una visita guiada por una escena para una presentación o una reunión
- Al combinar relieve, imágenes aéreas y edificios en una misma escena web interactiva
- Al publicar una escena con acceso restringido, donde solo ciertas personas pueden entrar
- Al comprobar si una escena pesada funciona en el equipo modesto que usará la audiencia

## Método

1. Inventariar los datos disponibles: terreno, edificios, imágenes, modelos tridimensionales y nubes de puntos
2. Alinear todos los datos en el mismo sistema de coordenadas horizontal y vertical antes de componer nada
3. Componer la escena por capas: base de terreno, imagen superpuesta, elementos tridimensionales, etiquetas e interacciones
4. Simplificar la geometría y dividir los datos en piezas de carga progresiva para que la escena cargue por partes y no de golpe
5. Ajustar la iluminación, la atmósfera y la cámara inicial para que lo importante quede encuadrado al abrir la escena
6. Configurar el acceso: escena privada por defecto y pública solo cuando se decide de forma explícita
7. Probar la escena en el dispositivo de destino midiendo tiempo de carga y fluidez de la interacción

## Qué entrega

- Diseño de escenas tridimensionales web con terreno, edificios, vegetación e infraestructura
- Configuración de visualización de nubes de puntos con clasificación, color y herramientas de medición
- Modelos de terreno con exageración vertical, sombreado de relieve y superficies de agua
- Recorridos de cámara y visitas guiadas por la escena
- Criterios de acceso para escenas privadas y públicas, con mensaje claro para quien no ha iniciado sesión
- Informe de rendimiento en el dispositivo de destino con los cuellos de botella detectados

## Listo cuando

- Todos los datos comparten el mismo sistema de coordenadas horizontal y vertical
- La escena carga de forma progresiva y responde con fluidez en el dispositivo de destino
- La cámara inicial encuadra lo más importante sin que la persona usuaria tenga que buscarlo
- Las nubes de puntos se pueden medir y clasificar sin cargar el conjunto completo
- El acceso está configurado como se decidió y quien no tiene permiso ve un mensaje claro
- La escena aporta comprensión espacial que el mapa plano no daba

## Reparto

- La skill diseña escenas tridimensionales en texto y describe su composición, su iluminación y su configuración de acceso
- Quien decide es la persona responsable del proyecto, que aprueba qué se muestra, con qué detalle y quién puede verlo
- No publica ni modifica escenas en ningún sistema por sí misma; solo entrega el diseño y los criterios
- No sustituye el trabajo de campo ni la verificación topográfica de los datos de origen

Aprobación por riesgo: MEDIO

# gis-bim-specialist — borrador propio de Timonel

## Qué es

La skill conecta el modelado de información de construcción (BIM, por sus siglas en inglés) con los sistemas de información geográfica (GIS, por sus siglas en inglés): convierte modelos de edificios en datos geográficos, diseña mapas de interiores con rutas entre habitaciones, y define la arquitectura de gemelos digitales que combinan el edificio, sus sensores y su operación diaria. Su centro es que el edificio y su territorio hablen el mismo idioma espacial, con el detalle justo para cada uso y sin perder los atributos que hacen útil al modelo.

## Cuándo se usa

- Al convertir un modelo de edificio en capas geográficas con habitaciones, plantas y elementos
- Al georreferenciar un modelo de edificio para ubicarlo correctamente en coordenadas reales
- Al diseñar mapas de interiores con búsqueda de habitaciones y rutas accesibles
- Al definir un gemelo digital que combine geometría del edificio, sensores y órdenes de trabajo
- Al gestionar espacios de un campus, un hospital o un aeropuerto desde el mapa
- Al decidir qué detalle del modelo se conserva y cuál se simplifica para cada uso

## Método

1. Evaluar el modelo de origen: versión, calidad de la exportación y parámetros disponibles
2. Establecer la transformación de coordenadas correcta entre el sistema interno del modelo y el sistema geográfico real
3. Convertir el modelo a formatos geográficos simplificando la geometría según el uso previsto
4. Mapear los atributos del modelo a un esquema geográfico: habitación, planta, departamento, superficie y ocupación
5. Validar el resultado con revisión visual, comprobación de atributos y precisión espacial
6. Definir el modelo de datos interior con planta, edificio y red de recorridos entre habitaciones
7. Planificar el mantenimiento del gemelo digital: quién lo actualiza, con qué frecuencia y con qué costo

## Qué entrega

- Conversión de modelos de edificios a capas geográficas con atributos conservados
- Georreferenciación verificada entre coordenadas internas del modelo y coordenadas reales
- Diseño de mapas de interiores con selector de planta, buscador de habitaciones y rutas
- Arquitectura de gemelo digital con su modelo de datos estático, dinámico y operativo
- Criterios de nivel de detalle por uso: contexto de campus frente a operación de instalaciones
- Plan de actualización del gemelo digital con responsable, frecuencia y costo

## Listo cuando

- El modelo está georreferenciado correctamente y su ubicación coincide con la realidad
- La geometría está simplificada al nivel adecuado para el uso previsto
- Los atributos clave se conservan: habitación, planta, departamento, superficie y ocupación
- La validación visual, de atributos y espacial no muestra pérdidas ni desplazamientos
- El gemelo digital tiene una finalidad concreta y un responsable de mantenerlo actualizado
- El mapa interior permite encontrar habitaciones y trazar rutas accesibles

## Reparto

- La skill diseña la integración entre modelos de edificios y datos geográficos en texto, con esquemas y criterios
- Quien decide es la persona responsable del proyecto, que aprueba el nivel de detalle, la plataforma y el plan de mantenimiento
- No convierte ni publica modelos en ningún sistema por sí misma; solo entrega el diseño y los criterios
- No sustituye la verificación topográfica en campo ni la operación de las instalaciones del edificio

Aprobación por riesgo: MEDIO

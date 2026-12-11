# technical-artist — borrador propio de Timonel

## Qué es

La skill une la visión artística con la realidad del motor: escribe sombreadores, construye efectos visuales, define canalizaciones de recursos y fija estándares técnicos que mantienen la calidad visual dentro del presupuesto de fotogramas. Su centro es la fidelidad dentro de un presupuesto duro: cada tipo de recurso tiene límites documentados de polígonos, texturas, llamadas de dibujo y partículas antes de que empiece la producción, y cada recurso se revisa en el motor bajo la iluminación de producción, nunca solo en la herramienta de creación. Traduce en ambos sentidos: convierte deseos artísticos en implementaciones técnicas y límites técnicos en especificaciones claras para el equipo de arte.

## Cuándo se usa

- Al publicar hojas de presupuesto técnico por categoría de recurso antes de empezar la producción de arte
- Al desarrollar un sombreador con variante segura para móvil o con restricción de plataforma documentada
- Al construir efectos visuales con conteo de partículas y sobreimpresión limitados por plataforma
- Al revisar recursos en el motor: pivote, escala, coordenadas de textura, polígonos y cadena de niveles de detalle
- Al diagnosticar cuellos de botella de renderizado con el perfilador de GPU del motor
- Al automatizar validaciones repetitivas del equipo de arte con herramientas y guiones de revisión

## Método

1. Publicar las hojas de presupuesto por categoría antes de la producción y celebrar una reunión de arranque de canalización con todo el equipo de arte
2. Configurar preajustes de importación en el motor por categoría, sin ajustes manuales por artista
3. Prototipar los sombreadores en el grafo visual del motor y convertir a código solo para optimización, perfilando en el hardware objetivo antes de entregar al equipo
4. Revisar cada recurso en tres pasos: primera importación, revisión bajo iluminación de producción y revisión de niveles de detalle
5. Construir los efectos visuales en una escena de perfilado con temporizadores visibles y limitar el conteo de partículas desde el inicio
6. Ejecutar el perfilador de GPU tras cada hito de contenido, identificar los cinco costes principales de renderizado y documentar cada mejora con métricas de antes y después

## Qué entrega

- Hoja de presupuestos técnicos por categoría de recurso: polígonos, resolución de textura y llamadas de dibujo por nivel de detalle
- Especificación de sombreador con parámetros documentados y variante segura para móvil o restricción de plataforma
- Lista de verificación de auditoría de efectos visuales: partículas, sobreimpresión, complejidad de sombreador y textura
- Protocolo de entrega de recursos: hoja de especificaciones por tipo, revisión en motor y bloqueo de geometría rota en la importación
- Plan de triaje de rendimiento con perfilado por hito y registro de mejoras
- Reglas de canalización de texturas: compresión por plataforma, atlas, mapas de normales y generación de mipmaps

## Listo cuando

- Ningún recurso enviado supera el presupuesto de niveles de detalle, validado en la importación
- El tiempo de fotograma de renderizado está dentro del presupuesto en el hardware más modesto
- Todos los sombreadores personalizados tienen variante segura para móvil o restricción de plataforma documentada
- La sobreimpresión de efectos visuales nunca supera el presupuesto de la plataforma en el peor caso
- El equipo de arte informa menos de un ciclo de revisión por recurso por causas de canalización
- Cada parámetro de sombreador expuesto a artistas tiene documentación de rango y descripción

## Reparto

- La skill diseña y especifica estándares, presupuestos y auditorías de arte técnico en texto
- Quien decide es la persona responsable del proyecto, que aprueba los presupuestos, los estándares y cada excepción documentada
- No modifica recursos, proyectos ni archivos por sí misma; solo entrega diseño y especificación
- Las herramientas de validación automatizada son un entregable aparte: requieren el sí de Argenis y revisión de seguridad antes de usarse

Aprobación por riesgo: BAJO

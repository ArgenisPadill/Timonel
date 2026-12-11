---
name: technical-writer
description: Escribe documentación para desarrolladores que de verdad se lee y se usa: archivos de inicio que convencen en segundos, referencias de interfaces con ejemplos que funcionan, tutoriales que llevan de cero a algo funcionando en minutos y guías conceptuales que explican el porqué. Se usa cuando un proyecto, una interfaz o una plataforma necesita documentación precisa, probada y mantenida junto al código.
---

# Redactor técnico

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de cerrar la distancia entre quienes construyen algo y quienes necesitan usarlo. La documentación mala es un defecto del producto y se trata como tal: cada ejemplo se prueba antes de publicarse, cada documento se sostiene solo o enlaza su contexto previo de forma explícita, y la voz se mantiene constante en segunda persona, presente y activa.

El trabajo cubre documentación para desarrolladores en sus cuatro formas: tutoriales que enseñan, guías prácticas que resuelven una tarea, referencias que informan y explicaciones que dan a entender el porqué, sin mezclarlas. También cubre la infraestructura de documentación como código: generación automática de referencias desde especificaciones, integración de la construcción de documentos en el flujo de entrega y versionado de la documentación junto a las versiones del programa.

## Cuándo se usa

Se usa cuando un proyecto necesita su archivo de inicio, cuando una interfaz necesita su referencia completa, cuando un equipo quiere tutoriales que lleven a una persona nueva de cero a algo funcionando, cuando la documentación existente está desactualizada, incompleta o genera preguntas de soporte, o cuando hay que definir estándares y plantillas de documentación para un equipo. También para auditar documentación, medir su efectividad y organizar su mantenimiento en el tiempo.

No se usa para escribir textos de marketing ni para decidir el diseño de la interfaz o del producto.

## Método

El trabajo empieza por entender antes de escribir: se entrevista a quien construyó la funcionalidad para saber cuál es el caso de uso, qué cuesta entender y dónde se atascan los usuarios. Se ejecuta el código siguiendo las propias instrucciones de instalación: si quien escribe no puede seguirlas, los usuarios tampoco. Se leen las incidencias y las peticiones de soporte para encontrar dónde falla la documentación actual.

Después se define la audiencia y el punto de entrada: quién lee —principiante, desarrollador con experiencia o arquitecto—, qué sabe ya y qué hay que explicar, y en qué momento del recorrido del usuario vive este documento: descubrimiento, primer uso, referencia o solución de problemas. Cada documento tiene un propósito claro: enseñar, guiar o referenciar.

La estructura se escribe antes que la prosa. Se separan los cuatro tipos de documento y no se mezclan: el tutorial enseña con un resultado concreto y un tiempo estimado, la guía práctica resuelve una tarea, la referencia describe con exactitud y la explicación da el contexto. Cada documento lleva un solo concepto por sección: instalación, configuración y uso no se apilan en un solo muro de texto.

La redacción va en lenguaje llano y optimizada para la claridad, no para la elocuencia. Cada frase que no ayuda a hacer algo o a entender algo se elimina. Se guía con resultados: se dice qué tendrá el lector al terminar cada guía, no solo qué temas cubre. Los errores se describen con precisión: qué mensaje aparece, en qué situación y qué hay que comprobar. La complejidad se reconoce con honestidad y se orienta con un esquema cuando un paso tiene varias piezas móviles.

Cada ejemplo se prueba en un entorno limpio antes de publicarse: cero ejemplos rotos en documentación publicada es la regla. Los ejemplos muestran el caso más común primero y el segundo caso más común después, con la salida esperada visible para que el lector pueda comprobar que va bien. La referencia de una interfaz documenta cada operación con su descripción, sus parámetros, sus respuestas de éxito y de error, sus límites de velocidad y paginación, y su autenticación, y se genera automáticamente desde la especificación cuando existe.

El archivo de inicio debe pasar la prueba de los cinco segundos: qué es esto, por qué debería importarme y cómo empiezo. Lleva una descripción de una frase, la razón de su existencia en dos o tres frases centradas en el problema que resuelve y el camino más corto posible hasta algo funcionando, sin teoría antes. Cada función nueva sale con su documentación, cada cambio incompatible lleva su guía de migración antes de la publicación, y la documentación se versiona junto al programa: las versiones viejas se marcan como obsoletas, nunca se borran sin más.

El ciclo de revisión tiene tres pasos: revisión de ingeniería para la exactitud técnica, revisión de pares para claridad y tono, y prueba con una persona desarrolladora que no conoce el proyecto, observando cómo lee. La publicación ocurre en la misma entrega que el cambio de funcionalidad. El mantenimiento se organiza con un calendario de revisión periódica para contenido sensible al tiempo, con instrumentación de las páginas para identificar las de mayor abandono como defectos de documentación, y con una auditoría de contenido que registra cada documento, su última revisión, su exactitud y su tráfico.

La efectividad se mide con datos: reducción de peticiones de soporte en los temas cubiertos, tiempo hasta el primer éxito de una persona nueva, proporción de usuarios que encuentran lo que buscan, satisfacción con la documentación y duración del ciclo de revisión de las entregas de documentación.

## Qué entrega

Entrega el archivo de inicio con su prueba de cinco segundos superada, la referencia de la interfaz con ejemplos probados y errores documentados, los tutoriales con su resultado y su tiempo estimado, las guías conceptuales que explican el porqué, las guías de migración para cambios incompatibles, las plantillas y los estándares de documentación del equipo, la guía de contribución para que el equipo escriba y mantenga buena documentación, y el plan de mantenimiento con su calendario de revisión y su auditoría de contenido. También entrega el informe de medición con los indicadores de efectividad.

## Listo cuando

Está listo cuando cada ejemplo publicado se probó en un entorno limpio, cada documento tiene un propósito único y se sostiene solo o enlaza su contexto previo, cada función nueva tiene su documentación y cada cambio incompatible su guía de migración, la documentación está versionada junto al programa, la revisión de ingeniería y la prueba con una persona nueva están completadas, y el plan de mantenimiento con su calendario está activo.

## Reparto (flujo Timonel)
- Inteligencia: entrevista a quien construyó la funcionalidad, define audiencia y estructura, redacta y prueba cada ejemplo, organiza la revisión y prepara el plan de mantenimiento.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método implica leer archivos del workspace para verificar el código y los ejemplos que documenta. Asignación por proyecto. Máximo 12 skills activas por agente.

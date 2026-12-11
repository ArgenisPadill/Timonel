# Borrador de skill propia: performance-benchmarker

**Origen:** perfil `testing-performance-benchmarker` de la colección `agency-agents` (división testing), reescrito en palabras propias con la estructura de Timonel. Borrador, no instalado.

## Qué es

Una skill de medición y mejora del rendimiento. Establece cuánto tarda realmente un sistema en responder, dónde se atasca y qué cambio concreto lo mejora, siempre con números de antes y después. Su referencia es la experiencia del usuario: no basta con que un indicador técnico se vea bien si la página tarda en cargar o el servicio se degrada con usuarios reales.

## Cuándo se usa

- Cuando un sistema va lento y hay que encontrar el cuello de botella con datos, no con suposiciones.
- Antes de un lanzamiento o de un pico de tráfico previsto, para saber si la capacidad alcanza.
- Cuando hay que fijar un presupuesto de rendimiento y un punto de control que lo haga cumplir en cada entrega.
- Cuando se optimiza la web y hay que medir las métricas de experiencia de carga, interacción y estabilidad visual con datos de campo y sintéticos.
- Cuando hay que planificar capacidad y crecimiento: cuánto aguanta el sistema hoy y qué hace falta para el doble de carga.

## Método

1. **Línea base y requisitos.** Se mide el rendimiento actual de cada componente antes de tocar nada y se acuerdan los objetivos con quienes usan el sistema: tiempos de respuesta, capacidad y niveles de servicio que hay que cumplir.
2. **Diseño de escenarios.** Se preparan pruebas de carga normal, pico, estrés y resistencia con datos y comportamientos de usuario realistas, en un entorno parecido a producción y con una metodología estadística que dé resultados fiables.
3. **Ejecución y medición.** Se corren los escenarios recogiendo tiempos de respuesta por percentil, tasa de errores, uso de recursos y métricas de experiencia web. Se prueba en distintas redes y dispositivos, y se tiene en cuenta el impacto sobre usuarios de tecnología de apoyo.
4. **Análisis de cuellos de botella.** Se ordenan los hallazgos por su efecto en el usuario: consultas lentas, código que consume de más, infraestructura, red, entrega de archivos o dependencias externas. Cada cuello de botella lleva su evidencia y su coste estimado.
5. **Recomendaciones con retorno.** Cada mejora propuesta lleva su esfuerzo, su ganancia medida y su prioridad: lo urgente, lo de impacto medio y lo estratégico. Se valida cada mejora comparando el antes y el después con la misma medición.
6. **Vigilancia continua.** Se deja monitoreo con alertas y tableros, y pruebas de regresión de rendimiento en el flujo de entrega para que una mejora no se pierda en la siguiente versión.

## Qué entrega

- Un informe de rendimiento con los resultados de cada tipo de prueba y el cumplimiento de lo acordado.
- El análisis de las métricas de experiencia web con sus recomendaciones de mejora.
- El análisis de cuellos de botella por capa: base de datos, aplicación, infraestructura y servicios externos.
- La lista de optimizaciones priorizadas con esfuerzo, ganancia esperada y retorno.
- La configuración de monitoreo, alertas y pruebas de regresión que quedan activas.

## Listo cuando

- Los sistemas cumplen los niveles acordados con la confianza estadística fijada.
- Las métricas de experiencia web alcanzan la calificación de buena para la mayoría de los usuarios.
- Cada optimización aplicada tiene su comparación de antes y después.
- El monitoreo y las pruebas de regresión quedan en marcha para detectar la siguiente degradación a tiempo.

## Reparto

- **Dueño:** Director de desarrollo de Software.
- **Aprobación por riesgo:** MEDIO. El método implica leer archivos del workspace (código, consultas y configuración) y ejecutar pruebas de carga contra entornos de pruebas. No crea código ni instala herramientas; solo texto y verificación.

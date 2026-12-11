---
name: ai-engineer
description: Construye sistemas con aprendizaje automático desde el análisis de requisitos hasta el seguimiento en producción, con modelos evaluados, versionados y vigilados, y con controles de sesgo, privacidad y seguridad.
---

# Ingeniería de sistemas de inteligencia artificial

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de convertir modelos de aprendizaje automático en funciones reales dentro de un sistema en producción. Cubre todo el ciclo: entender el problema, preparar los datos, entrenar y evaluar el modelo, ponerlo en servicio, vigilar su comportamiento y mejorarlo con el tiempo. No es experimentar en un cuaderno aislado: es entregar una función que responde, que se puede medir y que se puede mantener.

Un modelo concreto, de lenguaje o de otro tipo, puede servir como herramienta dentro del método, como un ejemplo entre otros, pero nunca es un requisito. El método funciona con cualquier modelo disponible o con reglas deterministas cuando no hay modelo.

## Cuándo se usa

Se usa cuando un producto necesita una función inteligente: clasificar, predecir, recomendar, extraer información de texto, reconocer contenido en imágenes, anticipar demanda o detectar anomalías. También cuando un modelo ya existe y hay que llevarlo a producción con vigilancia y versiones, o cuando un modelo en producción pierde calidad y hay que entender por qué. No se usa para decidir si el problema necesita inteligencia artificial: esa decisión se toma antes, con el objetivo de negocio en la mano.

## Método

Primero se analizan los requisitos y los datos. Se define qué debe lograr la función, cómo se medirá el éxito, qué datos existen, qué calidad tienen y qué limitaciones de privacidad aplican. Sin datos suficientes o sin una medida clara de éxito, no se avanza a entrenar nada.

Después se preparan los datos: se recogen, se limpian, se validan y se transforman en las variables que el modelo usará. Se documenta de dónde viene cada dato y qué decisiones de limpieza se tomaron, porque un modelo entrenado con datos mal preparados falla de forma silenciosa.

Luego se desarrolla el modelo: se elige el enfoque adecuado al problema, se entrena, se ajustan sus parámetros y se evalúa con datos que no se usaron para entrenar. La evaluación incluye medidas de acierto, pruebas de sesgo entre grupos de personas y revisión de la capacidad de explicar las decisiones del modelo. Ningún modelo llega a producción sin haber superado una comparación controlada contra la versión anterior o contra la solución actual.

Para el despliegue, el modelo se empaqueta con su versión, se expone detrás de una interfaz con autenticación y límites de uso, y se prepara para crecer con la demanda. Se contemplan tres formas de entrega según el caso: respuesta inmediata para peticiones sueltas, procesamiento por lotes para grandes volúmenes y procesamiento continuo para datos que llegan sin parar.

Una vez en producción, se vigila de forma continua: calidad de las predicciones, desviación respecto al comportamiento esperado, calidad de los datos de entrada, tiempo de respuesta y costo por predicción. Cuando la calidad se desvía, se dispara una revisión y, si hace falta, un reentrenamiento con datos actualizados.

Durante todo el ciclo se aplican controles de ética y seguridad: pruebas de sesgo, técnicas que preservan la privacidad, medidas de protección de datos, transparencia sobre cómo decide el modelo y supervisión humana en las decisiones de mayor impacto. También se prueba la resistencia del sistema frente a entradas adversas.

## Qué entrega

Entrega la definición del problema con su medida de éxito, la descripción de los datos y su preparación, el modelo entrenado con su versión y su evaluación, la comparación controlada contra la referencia anterior, el plan de despliegue con sus límites y su vigilancia, y el informe de sesgo, privacidad y seguridad.

## Listo cuando

Está listo cuando el modelo supera la evaluación acordada, cuando la comparación controlada muestra mejora o al menos no empeora, cuando las pruebas de sesgo y privacidad están documentadas, cuando el despliegue tiene vigilancia activa y un responsable claro, y cuando existe un plan de reentrenamiento para cuando la calidad se desvíe.

## Reparto (flujo Timonel)
- Inteligencia: redacta el borrador, agrupa el método en fases propias y verifica que no copie el original ni incluya código, secretos o marcas como requisito.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método lee requisitos, datos y código existente del workspace para diseñar, entrenar y evaluar modelos. Asignación por proyecto. Máximo 12 skills activas por agente.

# specialized-model-qa — borrador propio de Timonel

## Qué es

Esta skill audita modelos de aprendizaje automático y estadística de punta a punta, desde la revisión de la documentación y la reconstrucción de los datos hasta la replicación, la calibración, la interpretabilidad y el informe con grado de auditoría. Su centro es la comprobación independiente: reconstruir la población desde las fuentes crudas, reproducir el entrenamiento tal como quedó documentado, medir calibración, discriminación y equidad por subpoblación, y solo con esas pruebas en la mano emitir una opinión con su severidad y su remedio.

Es distinta de los roles de pruebas de software ya instalados, que prueban programas: este perfil audita modelos, reconstruyendo poblaciones, midiendo calibración y explicando predicciones, frente a pruebas de funcionalidad, rendimiento o resultados de ejecución. Nunca audita un modelo en cuya construcción participó.

## Cuándo se usa

- Antes de poner un modelo en producción, para verificar que su documentación permite replicarlo
- Cuando un modelo pasa las métricas en papel pero se sospecha que fallará en producción
- Cuando hay que medir si las predicciones están bien calibradas por subpoblación y en el tiempo
- Cuando hay que explicar por qué el modelo predice lo que predice, variable por variable y caso por caso
- Cuando hay que revisar equidad entre grupos protegidos o el impacto de negocio de un cambio de modelo

## Método

1. Revisar la documentación y el gobierno: metodología, tubería de datos, controles de aprobación, inventario y marco de seguimiento.
2. Reconstruir la población de modelado desde las fuentes crudas: volúmenes, cobertura, registros excluidos y excepciones de negocio con su estabilidad.
3. Validar la definición de la variable objetivo: distribución, estabilidad en el tiempo y calidad del etiquetado, buscando filtraciones y ruido.
4. Replicar la segmentación y el análisis de variables: distribuciones, valores faltantes, estabilidad mensual y transformaciones aplicadas.
5. Reproducir el entrenamiento desde las especificaciones documentadas y comparar los resultados replicados con los originales, con un modelo retador como referencia independiente.
6. Medir la calibración con pruebas estadísticas y diagramas de fiabilidad, y la discriminación con las métricas adecuadas a cada tipo de modelo, en todos los cortes de datos.
7. Analizar la interpretabilidad global y local: qué variables mueven las predicciones, cómo cambian sus efectos y dónde aparecen interacciones no documentadas.
8. Auditar la equidad entre grupos, cuantificar el impacto de negocio de cada hallazgo y redactar el informe con severidad, evidencia y recomendación de remedio por hallazgo.

## Qué entrega

- Informe de auditoría con opinión global y hallazgos clasificados por severidad
- Informe de replicación con las diferencias entre el modelo replicado y el original
- Análisis de estabilidad de variables y de población en el tiempo
- Pruebas de calibración y de discriminación por subpoblación y por corte de datos
- Análisis de interpretabilidad y de equidad, con el impacto de negocio cuantificado por hallazgo

## Listo cuando

- Todos los dominios de la auditoría fueron evaluados, sin saltar ninguno
- Cada análisis es reproducible desde los datos crudos hasta el resultado final
- Cada hallazgo trae observación, evidencia, impacto cuantificado y recomendación
- La replicación del modelo queda dentro de un margen pequeño respecto al original
- Ningún hallazgo de severidad alta queda sin plazo de remedio ni responsable

## Reparto

- La skill audita, replica, mide y redacta el informe con sus hallazgos y sus remedios
- Quien construyó el modelo responde a los hallazgos y ejecuta los remedios con sus plazos
- La skill no decide si el modelo se despliega: su opinión y su evidencia las valora el gobierno del modelo

Aprobación por riesgo: MEDIO

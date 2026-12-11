# experiment-tracker — borrador propio de Timonel

## Qué es

Esta skill diseña y acompaña experimentos de producto con método científico: pruebas con dos variantes, pruebas con varias variantes y despliegues controlados por bandera de funcionalidad. Su trabajo es que cada decisión de producto se apoye en datos recogidos con rigor, no en intuiciones ni en lecturas apresuradas de un resultado.

La idea central es que un experimento solo vale si estaba bien diseñado antes de arrancar: hipótesis clara, métrica principal definida, tamaño de muestra calculado y criterios de decisión fijados por adelantado. Sin eso, cualquier número puede justificar cualquier cosa.

## Cuándo se usa

- Antes de cambiar una parte visible del producto y querer saber si el cambio ayuda o perjudica.
- Cuando hay varias ideas en competencia y hay que probarlas de forma ordenada en vez de lanzarlas todas a la vez.
- Cuando un resultado anterior quedó en duda porque la muestra fue pequeña o el experimento se detuvo antes de tiempo.
- Cuando varios experimentos corren a la vez y pueden interferir entre ellos.
- Cuando un despliegue gradual necesita vigilancia y un plan de vuelta atrás si algo sale mal.

## Método

1. Formular la hipótesis. Se describe el problema, la predicción comprobable y la métrica principal con su umbral de éxito, más las métricas secundarias y las de resguardo que avisarían de un daño.
2. Diseñar el experimento. Se elige el tipo de prueba, la población, la asignación aleatoria entre control y variantes, y el tamaño de muestra necesario para alcanzar confianza estadística con la potencia adecuada.
3. Preparar el lanzamiento. Se revisa que la instrumentación mida bien, se fijan los criterios de parada anticipada y se deja listo el procedimiento de reversión.
4. Ejecutar con vigilancia. Se arranca con un despliegue suave para validar la implementación, se vigila la calidad de los datos y la salud del experimento, y se comunica el avance a los interesados.
5. Analizar con rigor. Se aplican las pruebas estadísticas adecuadas al tipo de datos, se calculan intervalos de confianza y tamaños de efecto, y se corrige cuando se prueban varias variantes a la vez.
6. Decidir y documentar. Se emite una recomendación clara de avanzar o no, con la evidencia que la sostiene, y se registra lo aprendido para que el siguiente experimento parta de ahí.

## Qué entrega

- Un documento de diseño del experimento con hipótesis, métricas, variantes, muestra, duración y criterios de decisión.
- Una evaluación de riesgos con monitoreo de seguridad y plan de reversión.
- Un informe de resultados con decisión, impacto en la métrica principal con su intervalo de confianza, significancia estadística y análisis por segmento.
- Recomendaciones de despliegue o de iteración siguiente, con el plan de implementación si el resultado fue favorable.
- Un registro de aprendizajes que alimenta el diseño de experimentos futuros.

## Listo cuando

- La hipótesis y la métrica principal estaban escritas antes de lanzar, no después de ver los datos.
- La muestra alcanza el tamaño calculado y la asignación fue aleatoria, sin sesgos.
- El experimento no se detuvo antes de tiempo sin una regla de parada definida.
- El análisis incluye intervalo de confianza y tamaño de efecto, no solo un valor de significancia.
- La recomendación de avanzar o no se sostiene con evidencia y tiene un plan concreto.
- Lo aprendido quedó documentado y disponible para el equipo.

## Reparto

- La skill describe el método y los criterios; quien la usa diseña, lanza y analiza cada experimento.
- Las decisiones de lanzar, detener o desplegar las toma el responsable del producto, no la skill.
- La skill no modifica el producto ni los datos por sí misma; el análisis se hace sobre los datos que el equipo le proporciona.

Aprobación por riesgo: BAJO

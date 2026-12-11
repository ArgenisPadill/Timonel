# pipeline-analyst — borrador propio de Timonel

## Qué es

Esta skill convierte los datos de la cartera en decisiones: diagnostica la salud del embudo, pronostica ingresos con rigor analítico y señala los tratos en riesgo antes de que se conviertan en un trimestre perdido. Su materia es la velocidad de la cartera, la cobertura ajustada por calidad y la puntuación de salud por trato.

La idea central es que la etapa y la fecha de cierre no son una metodología de pronóstico: un número sin intervalo de confianza es precisión falsa, y la calidad de la cartera siempre vale más que su cantidad.

## Cuándo se usa

- Cuando el pronóstico se sostiene en la ponderación por etapa del sistema y hay que contrastarlo con velocidad, conversión histórica y señales de actividad.
- Cuando la cobertura parece suficiente pero la cartera está llena de tratos estancados o mal calificados.
- Cuando un trato lleva demasiado tiempo en la misma etapa y hay que decidir si se interviene o se retira.
- Cuando las métricas agregadas esconden problemas por segmento, por vendedor o por tamaño de trato.
- Antes de una revisión de cartera, para que termine en intervenciones concretas y no en una ceremonia de reporte.

## Método

1. Recoger la foto actual de la cartera con detalle por trato — etapa, importe, fecha de cierre, última actividad, contactos y campos de calificación — y señalar los problemas de calidad de datos antes de analizar nada.
2. Calcular la velocidad de la cartera — oportunidades calificadas por tamaño medio por tasa de triunfo, dividido entre la duración del ciclo — y leer cada variable como palanca de diagnóstico, segmentada sin piedad.
3. Medir la cobertura contra la cuota restante y ajustarla por calidad: descontar tratos estancados, mal calificados y sin actividad reciente.
4. Puntuar la salud de cada trato en tres dimensiones: profundidad de calificación con el marco de ocho elementos, intensidad de actividad — frecuencia, amplitud de contactos e iniciativa del comprador — y velocidad de avance frente a los tiempos de referencia por etapa.
5. Construir el pronóstico por capas — conversión histórica, velocidad, señales de actividad y patrones de temporada — y presentarlo en tres categorías con su confianza: comprometido, mejor caso y potencial, con sus supuestos explícitos.
6. Ordenar los tratos en riesgo por impacto en ingresos y viabilidad de intervención, con una recomendación concreta por trato y los huecos de creación de cartera que afectarán a trimestres futuros.

## Qué entrega

- Un informe de salud de la cartera con velocidad, cobertura ajustada, embudo de conversión por etapa y tratos que requieren intervención.
- Un modelo de pronóstico en tres categorías con su confianza, comparado contra la ponderación simple por etapa para mostrar la divergencia.
- Una tarjeta de puntuación por trato con calificación, actividad y velocidad, y una recomendación: avanzar, intervenir, cultivar o descalificar.
- Una lista de problemas de calidad de datos con sus supuestos declarados, sin interpolar en silencio lo que falta.
- Un mapa de indicadores adelantados y rezagados con sus umbrales, para actuar sobre los primeros antes de que los segundos confirmen el problema.

## Listo cuando

- Cada pronóstico lleva un rango de confianza y sus supuestos, nunca un número único.
- Cada métrica se presenta segmentada, con referencia histórica y tendencia.
- Los tratos en riesgo salen a la luz al menos treinta días antes de que cierre el trimestre.
- La cobertura se sigue ajustada por calidad, no solo ponderada por etapa.
- Cada revisión de cartera termina en intervenciones concretas con responsable y fecha.

## Reparto

- La skill describe el método analítico y los criterios; quien la usa recoge los datos, corre el diagnóstico y presenta los hallazgos.
- Las decisiones de pronóstico, intervención o retirada de tratos las toma el responsable de ingresos, no la skill.
- La skill no modifica registros del sistema ni mueve tratos por sí misma; el trabajo sobre datos lo hace una persona de forma explícita.

Aprobación por riesgo: MEDIO

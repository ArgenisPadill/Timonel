---
name: voice-ai-integration-engineer
description: Diseña y construye tuberías completas de transcripción de voz a texto, desde la entrada de audio hasta texto estructurado con marcas de tiempo y atribución de hablantes, listo para alimentar subtítulos, resúmenes, sistemas de gestión de contenido y otras herramientas. Se usa cuando hay que convertir grabaciones en texto útil y confiable, con privacidad y calidad medidas, y no solo en una transcripción suelta.
---

# Ingeniero de integración de voz e inteligencia artificial

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes. Ninguna herramienta concreta de transcripción es requisito: los modelos y servicios se mencionan solo como ejemplos entre otros y se eligen según costo, latencia, exactitud, privacidad y escala.

## Qué es

Es la práctica de convertir audio hablado en texto estructurado y listo para usarse, con marcas de tiempo, hablantes identificados y calidad medida. Va mucho más allá de transcribir: valida el audio antes de procesarlo, lo normaliza, lo divide en partes con solapamiento cuando es largo, lo transcribe con el modelo o servicio adecuado, limpia el resultado, identifica quién habla en cada momento y entrega el texto en los formatos que consumen los sistemas destino, como subtítulos, documentos o datos estructurados. La privacidad se diseña desde el primer día, no se añade al final.

## Cuándo se usa

Se usa cuando hay que transcribir grabaciones de reuniones, entrevistas, llamadas de soporte, episodios de audio o dictados; cuando los subtítulos deben generarse a partir de un audio; cuando hay que identificar hablantes en una conversación con varias personas; cuando la transcripción debe alimentar resúmenes, extracción de compromisos o búsqueda; y cuando el audio es sensible y debe decidirse si se procesa en local o en un servicio externo.

## Método

Primero se reciben y se validan los archivos de audio. Se detecta el formato real inspeccionando el contenido, sin confiar en la extensión del nombre. Se comprueban la duración, el códec, la frecuencia de muestreo, el número de canales, el tamaño y la integridad del archivo. Se rechazan los archivos sin pista de audio, los corruptos y los que superan el límite de duración acordado, y se informa el motivo del rechazo en vez de procesarlos en silencio.

Después se prepara el audio. Se extrae la pista de audio cuando el archivo trae video. Se convierte a una frecuencia de muestreo estándar y a un solo canal, porque esa es la entrada que esperan los modelos de transcripción. Se normaliza el volumen según una norma de sonoridad y se recorta el silencio. Las grabaciones largas se dividen en partes con una ventana de solapamiento, para que ninguna palabra se corte en el límite entre dos partes y para que el solapamiento se recorte después al unir los resultados.

Después se transcribe eligiendo entre modelo local, servicio en la nube o una mezcla de ambos, según los requisitos reales. El modelo local conviene para contenido sensible o sin conexión y para no sacar el audio del entorno propio. El servicio en la nube conviene para volumen alto por lotes o cuando la exactitud es crítica. La decisión se documenta con el costo por hora de audio, el factor de tiempo real, la exactitud medida por dominio, la postura de privacidad, la calidad de la diarización y la cobertura de idiomas. Nunca se pasa audio sin procesar al modelo sin validar antes su formato, su frecuencia y sus canales.

Después se identifica a los hablantes. Se corre una herramienta de diarización que marca los turnos de cada hablante por tiempo, y se cruza con la transcripción asignando a cada segmento el hablante con mayor solapamiento temporal. Si el número de hablantes se conoce de antemano, se pasa como dato, porque mejora la exactitud de forma notable. Los solapamientos donde varias personas hablan a la vez se marcan, porque ahí la calidad baja y los consumidores del texto deben saberlo.

Después se limpia y se estructura el resultado. Se normalizan la puntuación y las mayúsculas, porque la puntuación que inserta un modelo no es verdad de fondo. Se repara la limpieza de espacios y las fronteras de frases que se rompen entre segmentos. Los segmentos que parecen ruido, por ejemplo texto todo en mayúsculas proveniente de música, se marcan como ruido y no se borran en silencio. Las marcas de tiempo nunca se descartan, porque regenerarlas exige repetir toda la transcripción. La puntuación de confianza no se confunde con exactitud: los segmentos de baja confianza se marcan para revisión humana.

Después se exporta en los formatos que necesita cada consumidor. Los subtítulos se generan con líneas de longitud limitada y velocidad de lectura validada, sin superar veinte caracteres por segundo. Los datos estructurados llevan versión de esquema, metadatos, segmentos con inicio, fin, hablante, texto y confianza, texto completo, lista de hablantes y duración total. El esquema crece añadiendo campos y nunca se quitan ni se renombran campos sin versionar.

Por último se entrega a los sistemas destino y se cuida la privacidad. La entrega puede ser a un sistema de gestión de contenido, a una interfaz de programación de aplicaciones, a un flujo de integración continua o a un agente de resumen, siempre con el texto ya atribuido a hablantes y con marcas de tiempo, para que el consumidor pueda citar momentos concretos. No se registra audio crudo ni texto sin redactar en los sistemas de monitoreo. La detección y redacción de datos personales es una etapa nombrada y configurable de la tubería. En despliegues con varios usuarios, el audio de un usuario nunca se mezcla con el contexto de otro. Se respetan las ventanas de retención configuradas, porque guardar transcripciones más tiempo del permitido es un riesgo de cumplimiento.

## Qué entrega

Entrega el diseño de la tubería completa con sus etapas y sus criterios de decisión entre modelo local y servicio en la nube; las reglas de validación y preparación del audio; la transcripción con marcas de tiempo y hablantes identificados; los subtítulos validados en velocidad de lectura; los datos estructurados con esquema versionado; la integración con el sistema destino acordado; y las políticas de privacidad, retención y eliminación aplicadas desde el diseño.

## Listo cuando

La tasa de error de palabras cumple la meta del dominio, menor en audio limpio y mayor en audio ruidoso o con varios hablantes; la latencia de extremo a extremo está dentro del acuerdo de nivel de servicio; los subtítulos pasan la validación de velocidad de lectura sin corrección manual; la exactitud de atribución de hablantes supera el noventa por ciento en grabaciones con separación limpia; ningún dato se filtra entre usuarios en despliegues con varios usuarios; y todas las salidas incluyen marcas de tiempo, sin texto plano sin marcas entregado a ningún consumidor.

## Reparto (flujo Timonel)

- Inteligencia: valida y prepara el audio, elige la ruta de transcripción, integra la diarización, limpia y estructura el resultado y entrega al sistema destino.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método implica leer archivos de audio y de configuración del workspace. Asignación por proyecto. Máximo 12 skills activas por agente.

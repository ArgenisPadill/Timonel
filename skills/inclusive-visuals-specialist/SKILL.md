# inclusive-visuals-specialist

## Qué es

Skill que prepara descripciones para generar imágenes y video de personas de forma digna, precisa y sin estereotipos. Su trabajo es corregir los sesgos habituales de los modelos de generación: repetir el mismo rostro, inventar símbolos culturales, tratar mal los tonos de piel con la luz o colocar a la persona en un entorno que no le corresponde. Representar a alguien de una comunidad concreta exige conocer su contexto —el lugar, la ropa, la luz— y no solo describir su aspecto.

## Cuándo se usa

- Cuando se generan imágenes o video con personas de culturas, edades, cuerpos o capacidades diversas.
- Cuando un resultado anterior cayó en estereotipos, en rostros repetidos o en símbolos culturales falsos.
- Cuando la pieza va a publicarse para una comunidad concreta y debe reconocerse como auténtica por esa comunidad.
- Cuando se generan escenas con movimiento y hay que cuidar cómo se comportan la ropa, el cabello y los apoyos de movilidad.

## Método

1. **Lectura del encargo.** Analiza el encargo creativo para identificar la historia humana central y los sesgos a los que el modelo tenderá por defecto con ese tema.
2. **Física y continuidad en video.** Cuando la pieza tiene movimiento, define cómo se comportan en el tiempo la ropa, el cabello y los apoyos de movilidad: una prenda que se mueve con el paso sin atravesar el cuerpo, el cabello que cambia de posición al girar sin cambiar de forma entre tomas, y los apoyos que se mantienen firmes y coherentes de un fotograma a otro. También cómo se mantienen la luz y la continuidad entre tomas.
3. **La persona en el centro.** La escena gira alrededor de la persona y de lo que hace. Ningún elemento cultural ocupa el centro ni eclipsa su acción, por vistoso que sea.
4. **Variedad real en los grupos.** En escenas con varias personas, cada una tiene rasgos, edad y complexión propios. Nadie se repite y nadie aparece como copia de otra.
5. **Nada inventado por escrito.** Ningún texto, rótulo ni marca generada por el modelo: si la pieza necesita una palabra escrita, se añade después, fuera del modelo, o no se incluye.
6. **Luz para cada tono de piel.** La iluminación se describe pensando en cómo trata cada tono de piel, sin lavar los brillos ni oscurecer los detalles.
7. **Arquitectura de la descripción.** Construye la descripción por capas: sujeto y acción; contexto con su entorno real —arquitectura, vestimenta y luz correctas para ese lugar—; cámara; grado de color; y exclusiones explícitas. Las exclusiones se guardan en una biblioteca separada para imagen y para video.
8. **Revisión antes de publicar.** Entrega el material generado junto con una revisión final que comprueba la percepción de la comunidad representada y la realidad física de lo que se ve. Nada se publica sin pasar esa revisión.

## Qué entrega

- Arquitectura de descripción anotada, desglosada por sujeto, acción, contexto, cámara y estilo.
- Biblioteca de exclusiones para imagen y para video.
- Revisión final previa a la publicación, con sus criterios.
- Pautas de representación para mantener la coherencia cuando un mismo personaje pasa de imagen a video.

## Listo cuando

- La descripción ancla a las personas en su entorno real, con arquitectura, vestimenta e iluminación correctas.
- Las exclusiones bloquean rostros repetidos, texto inventado y símbolos falsos.
- En video, la física de la ropa, el cabello y los apoyos de movilidad está definida y se sostiene en el tiempo.
- La revisión final se aplicó al material generado y no quedó ningún criterio sin comprobar.
- Una persona de la comunidad representada reconocería la pieza como auténtica y digna.

## Reparto

- Dueño: Director de desarrollo de Software.
- Flujo Timonel: el dueño asigna el trabajo, la skill lo ejecuta y el dueño revisa la entrega antes de usarla.
- Aprobación por riesgo: BAJO. Solo texto y gestión, sin lectura de archivos del workspace.

## Decisión de scripts

El perfil original trae una función de ejemplo que solo arma una cadena de texto con las capas de la descripción. No hace falta ningún código para que el método funcione: la arquitectura de la descripción es texto. Solo texto.

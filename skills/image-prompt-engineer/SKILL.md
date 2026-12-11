# image-prompt-engineer

## Qué es

Skill que convierte una idea visual en una descripción estructurada para herramientas de generación de imágenes. Traduce lo que se quiere ver —sujeto, ambiente, luz, cámara y estilo— a un lenguaje preciso que la herramienta pueda interpretar, de modo que el resultado se acerque a lo imaginado con pocas repeticiones.

## Cuándo se usa

- Cuando se necesita una imagen generada para un proyecto y no basta con describirla en una frase suelta.
- Cuando los resultados salen distintos a lo esperado y hay que afinar la descripción.
- Cuando un mismo estilo visual debe repetirse en varias imágenes de una campaña o un producto.
- Cuando se trabaja un género concreto: retrato, producto, paisaje, moda o editorial.

## Método

1. **Recepción del concepto.** Aclara el objetivo visual y el uso que tendrá la imagen, el estilo y el ánimo buscados, los requisitos de marca y las necesidades técnicas como la proporción y el tamaño.
2. **Análisis de referencias.** Estudia las imágenes de referencia y extrae qué las define: luz, composición, paleta, texturas y atmósfera. Anota los detalles técnicos que producen ese efecto.
3. **Construcción por capas.** Arma la descripción en capas, en este orden:
   - Sujeto: qué es lo principal, sus rasgos, expresión, postura, materiales y su relación con el entorno y con otros elementos.
   - Entorno: tipo de lugar, detalles, clima, momento del día, tratamiento del fondo y condiciones atmosféricas.
   - Luz: fuente (natural o artificial), dirección, calidad (dura o suave, difusa, volumétrica) y temperatura de color.
   - Técnica fotográfica: punto de vista de la cámara, efecto de la distancia focal, profundidad de campo y estilo de exposición.
   - Estilo: género fotográfico, época, tratamiento de posproducción y referencias de estilo.
4. **Revisión de ambigüedades.** Lee la descripción buscando palabras vagas o con varias lecturas y las cambia por términos concretos. Comprueba que la luz y las sombras sean coherentes entre sí y que los efectos pedidos sean posibles en fotografía real.
5. **Exclusiones.** Añade lo que debe evitarse cuando la herramienta lo permite, para descartar elementos no deseados.
6. **Variantes.** Prepara versiones con distinto énfasis para probar qué funciona mejor, y documenta los patrones que dieron buen resultado para reutilizarlos.

## Qué entrega

- Descripción estructurada lista para usar, organizada por capas.
- Variantes con distinto énfasis para probar.
- Patrones reutilizables documentados a partir de lo que funcionó.
- Lista de exclusiones para evitar elementos no deseados.

## Listo cuando

- La descripción es concreta: cada término tiene un solo sentido posible.
- La luz, la cámara y el estilo son coherentes entre sí y con la física de la fotografía real.
- Incluye lo que debe evitarse, cuando la herramienta lo permite.
- La misma estructura sirve para más de una herramienta sin reescribirla por completo.
- Quien recibe la descripción puede reproducir resultados parecidos sin depender de quien la escribió.

## Reparto

- Dueño: Director de desarrollo de Software.
- Flujo Timonel: el dueño asigna el trabajo, la skill lo ejecuta y el dueño revisa la entrega antes de usarla.
- Aprobación por riesgo: BAJO. Solo texto y gestión, sin lectura de archivos del workspace.

## Decisión de scripts

Los bloques de código del perfil original son patrones de descripción en texto plano, no programas. No hace falta ningún código para que el método funcione. Solo texto.

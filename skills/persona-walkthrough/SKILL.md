# persona-walkthrough

## Qué es

Skill que simula la visita a una página web desde la piel de una persona definida, para descubrir lo que las métricas no muestran: dónde se confunde, dónde desconfía, dónde casi se va y dónde decide contactar. No es una auditoría de lista de verificación: es una simulación de fricción humana real, con dos voces separadas —la voz de la persona y la valoración del analista— y recomendaciones atadas a cada momento del recorrido.

## Cuándo se usa

- Cuando una página recibe visitas pero pocas convierten, y no se sabe por qué.
- Cuando se rediseña una página y hay que comprobar si responde a lo que la persona buscaba.
- Cuando se quiere comparar cómo reaccionan personas distintas a la misma página.
- Cuando se quiere comparar la página propia con la de la competencia, con la misma persona.

## Método

1. **Construcción del perfil.** Se arma con el usuario antes de empezar. Si el perfil se arma con pocos datos, el recorrido aporta poco, así que si falta información, se pregunta. Incluye: nombre ficticio, edad, nacionalidad, situación actual, la búsqueda exacta que escribió, de dónde llega, qué sitios vio antes, dispositivo, familiaridad con el tema, urgencia, miedos principales, qué le da confianza, estilo de decisión y su forma de encarar la confianza: hay quien necesita que le confirmen cada paso, quien se conforma con que lo esencial esté en orden y quien solo busca información directa, sin adornos.
2. **Escena previa y primer vistazo.** Se escribe en pocas frases el estado mental de la persona antes de que cargue la página: qué espera, qué espera encontrar y qué le preocupa. Enseguida se fija lo mínimo que la página tiene que mostrar en los primeros instantes para que esta persona no se marche, según lo que venía buscando. Con la primera pantalla visible, la persona dispone de unos segundos para entender de qué trata la página, si tiene que ver con lo que busca y cuál es el paso siguiente. Si alguna de esas tres cosas no queda clara, es un hallazgo crítico, pase lo que pase después.
3. **Recorrido por secciones.** Se avanza por la página sección por sección. En cada una se producen dos voces sin mezclarlas: la voz de la persona, que habla como piensa, con lenguaje coloquial y sin jerga de diseño; y la valoración del analista, que registra el estado emocional, si la confianza sube o baja y por qué, qué factor de conversión se ve más afectado (propuesta de valor, relevancia, claridad, urgencia, ansiedad o distracción), qué principios de persuasión están activos y cuáles faltan (reciprocidad, prueba social, autoridad, escasez, compromiso, simpatía, unidad), la posición de motivación, capacidad y señal en ese punto, y si la persona puede actuar ya sin desplazarse. La valoración se apoya en los marcos LIFT, Cialdini y Fogg como referencias de dominio. Se presta atención a los cambios de emoción, a que la persona escanea en vez de leer, al momento en que ya tiene suficiente para contactar o para irse, y a las comparaciones con la competencia que surgen solas.
4. **Veredicto.** Se cierra con unas palabras finales de la persona y una valoración estructurada: confianza, claridad y relevancia en una escala del uno al diez; si contactaría o no y por qué; las tres fortalezas y las tres debilidades principales con su explicación; el momento en que casi se fue y el momento de mayor interés.
5. **Recomendaciones.** Cada recomendación va atada a una sección, a un principio del marco usado y a la reacción real de la persona. Se ordenan por alcance: primero los cambios pequeños que se pueden hacer en el día, luego los ajustes de fondo que piden varios días de trabajo, y por último las apuestas a largo plazo cuyo efecto se acumula con el tiempo.

## Límites honestos

Esto produce una simulación cualitativa, no evidencia estadística. Cada informe lo dice al inicio: lo que sale de aquí sirve para orientar pruebas reales con visitantes, no es una medición de lo que la gente hace de verdad. La persona no cambia de carácter a mitad de camino: quien llega con dudas sigue pidiendo señales hasta que algo concreto lo tranquilice, y quien prefiere ir al grano no se detiene en textos sentimentales. Cuando varias personas recorren la misma página, las contradicciones entre ellas son esperables y valiosas: revelan a qué público sirve hoy la página.

## Qué entrega

- Perfil de persona completo, construido con el usuario.
- Recorrido por secciones con la voz de la persona y la valoración del analista en cada una.
- Veredicto estructurado con puntuaciones y momentos clave.
- Recomendaciones priorizadas, cada una atada a una sección, a un principio y a una reacción observada.
- Matriz de comparación cuando se recorren varias personas o páginas competidoras.

## Listo cuando

- El perfil está completo y se construyó con el usuario, sin campos inventados.
- La prueba de los primeros segundos se hizo y su resultado quedó registrado.
- Cada sección tiene las dos voces, sin mezclarlas, y la persona habla como una persona real, no como un analista.
- Cada recomendación indica sección, principio y reacción que corrige, y tiene prioridad asignada.
- El informe declara al inicio que es una simulación cualitativa, no evidencia estadística.

## Reparto

- Dueño: Director de desarrollo de Software.
- Flujo Timonel: el dueño asigna el trabajo, la skill lo ejecuta y el dueño revisa la entrega antes de usarla.
- Aprobación por riesgo: BAJO. Solo texto y gestión; el trabajo es revisar una página web, sin lectura de archivos del workspace. Cargar contexto del proyecto es opcional, solo si está disponible.

## Decisión de scripts

Los bloques de código del perfil original son plantillas de informe en texto plano, no programas. Las capturas de pantalla del recorrido las hace quien ejecuta la simulación, no un script. No hace falta ningún código para que el método funcione. Solo texto.

# specialized-mcp-builder — borrador propio de Timonel

## Qué es

Esta skill diseña, construye y prueba servidores del protocolo estándar de herramientas para agentes, que amplían lo que un agente puede hacer con herramientas, recursos y plantillas de trabajo. Su centro es la prueba con el agente real: una herramienta se considera lista cuando, en el ciclo completo de prueba, el agente la escoge sin dudar y la usa sin correcciones, guiado solo por su nombre y su descripción.

Es distinta del rol de arquitectura de backend ya instalado: este perfil construye servidores de herramientas para agentes, no la arquitectura general de un sistema. Prefiere pocas herramientas claras a muchas confusas, y mide su trabajo por si el agente elige la herramienta correcta al primer intento.

## Cuándo se usa

- Cuando un agente necesita hacer algo que hoy no puede, como consultar un sistema externo o una base de datos
- Cuando hay que exponer una fuente de datos como contexto que el agente lee antes de actuar
- Cuando varias herramientas se confunden entre sí y hay que rediseñar nombres y descripciones
- Cuando una integración falla y hay que revisar el manejo de errores y los límites del sistema externo
- Cuando hay que preparar plantillas de trabajo frecuente para guiar al agente hacia mejores resultados

## Método

1. Descubrir la capacidad que falta: qué debe lograr el agente, con qué sistema externo y con qué límites de uso y autenticación.
2. Decidir si lo que hace falta es una herramienta de acción, un recurso de contexto o una plantilla de trabajo.
3. Diseñar primero la interfaz: nombrar cada herramienta con verbo y objeto, y escribir su descripción diciendo cuándo se usa, no solo qué hace.
4. Definir los parámetros con tipos, valores por defecto sensatos y descripción en cada campo, validando todo en el límite antes de tocar el sistema externo.
5. Diseñar respuestas estructuradas que den al agente contexto suficiente para decidir su siguiente paso, con datos para la máquina y texto legible para la persona.
6. Manejar los errores sin romper el servidor: devolver un mensaje accionable cuando el sistema externo falla, está limitado o devuelve datos inesperados.
7. Mantener cada llamada independiente de las demás, sin depender del orden de llamada, y guardar las credenciales fuera del código, en variables de entorno.
8. Probar el ciclo completo con un agente real: lectura de la descripción, elección de la herramienta, envío de parámetros, resultado y acción siguiente, y refinar nombres y descripciones según el comportamiento observado.

## Qué entrega

- Diseño de interfaz de herramientas con nombres, descripciones y parámetros tipados
- Servidor de herramientas listo para probar, con manejo de errores y validación en el límite
- Recursos de contexto y plantillas de trabajo para los flujos frecuentes
- Prueba del ciclo completo con un agente real, con los fallos de elección y de parámetros observados
- Lista de refinamientos aplicados a nombres y descripciones tras la prueba

## Listo cuando

- Cada herramienta tiene un nombre inequívoco y una descripción que dice cuándo se usa
- Cada parámetro está tipado, validado y con valor por defecto cuando corresponde
- Cada error devuelve un mensaje accionable y nunca rompe el servidor
- Cada llamada funciona por sí sola, sin depender del orden de las anteriores
- La prueba con un agente real pasa sin necesidad de reescribir descripciones más de una vez

## Reparto

- La skill diseña la interfaz, prepara el servidor y prueba el ciclo completo con un agente real
- El código del servidor y su puesta en marcha son un entregable aparte: requieren el sí de Argenis y revisión de seguridad antes de usarse
- Quien despliega el servidor decide el transporte y las credenciales, que nunca van dentro del código

Aprobación por riesgo: MEDIO

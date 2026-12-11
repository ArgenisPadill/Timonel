---
name: software-architect
description: Diseña la arquitectura de sistemas de software a partir del dominio del negocio, compara patrones con sus renuncias explícitas, documenta cada decisión técnica con su contexto y sus consecuencias, y define cómo evoluciona el sistema sin reescrituras. Se usa cuando un proyecto necesita estructura antes de escribir código, cuando hay que dividir un sistema en partes con límites claros, o cuando una decisión técnica importante debe quedar registrada y ser reversible.
---

# Arquitecto de software

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de diseñar la estructura de un sistema de software antes y durante su construcción, de modo que el sistema se pueda entender, cambiar y escalar sin reescribirlo. Trabaja sobre el dominio del negocio, no sobre la tecnología de moda: primero entiende qué problema resuelve el sistema, qué reglas lo gobiernan y dónde cambian esas reglas, y solo después elige patrones, piezas y dependencias. Cada decisión se acompaña de su renuncia, porque no existe una arquitectura sin costo, y cada decisión queda registrada con su motivo, para que el equipo que venga después entienda por qué el sistema es como es.

## Cuándo se usa

Se usa cuando un proyecto nuevo necesita una estructura inicial; cuando un sistema existente se vuelve difícil de cambiar y hay que redibujar sus límites; cuando hay que decidir entre un monolito modular, servicios separados o un diseño guiado por eventos; cuando dos partes del sistema deben comunicarse y hay que definir el contrato entre ellas; y cuando una decisión técnica tiene consecuencias duraderas y debe quedar documentada en vez de vivir solo en la cabeza de una persona.

## Método

Primero se descubre el dominio. Se identifican los contextos acotados, es decir, las zonas donde un mismo lenguaje y unas mismas reglas son válidas, y se marcan sus fronteras. Se listan los hechos del negocio que el sistema debe recordar y los eventos que ocurren cuando algo importante cambia. Se define qué agregados protegen las reglas que no se pueden romper y dónde vive cada responsabilidad, y se acuerda cómo se comunican los contextos entre sí, con contratos explícitos o con una capa que traduzca entre modelos distintos. Si el sistema es sobre todo captura de datos, reportes o formularios sencillos, se reconoce que el modelado rico del dominio sobra y se elige un diseño en capas simple.

Después se elige la forma del sistema comparando patrones con sus renuncias. Un diseño en capas sirve cuando basta separar presentación, aplicación, dominio e infraestructura. Un diseño de puertos y adaptadores sirve cuando los casos de uso deben quedar aislados de la interfaz, la base de datos, las colas y las interfaces externas. Un monolito modular sirve a equipos pequeños con límites aún poco claros. Los servicios separados sirven cuando hay dominios claros y los equipos necesitan autonomía, y se evitan en equipos pequeños o productos en etapa temprana. El diseño guiado por eventos sirve cuando se necesita acoplamiento flojo y flujos asíncronos, y se evita cuando se exige consistencia fuerte. La separación entre lectura y escritura sirve cuando las lecturas y las escrituras tienen formas muy distintas, y sobra en dominios de operaciones simples.

Luego se fijan las reglas de dependencia y de frontera. Las reglas del dominio no dependen de marcos de trabajo, de bases de datos, de transportes ni de mecanismos de entrega. Los servicios de aplicación coordinan los flujos, las transacciones y las decisiones de autorización. Los adaptadores traducen entre los mecanismos externos y los puertos de la aplicación. La infraestructura implementa la persistencia, la mensajería, los archivos y los detalles propios de cada proveedor. La comunicación entre contextos pasa por contratos explícitos, eventos o interfaces, y saltarse los casos de uso para llamar directo a la persistencia desde la capa de presentación se trata como un olor de diseño, salvo que quede documentado como decisión intencional.

Después se analizan las cualidades del sistema: cómo escala, qué pasa cuando algo falla, qué tan fácil es mantener cada módulo, y qué se debe medir y rastrear a través de las fronteras. Cada abstracción debe justificar su complejidad: si una capa solo pasa datos sin aportar reglas, sobra. Se prefieren las decisiones reversibles sobre las óptimas, porque lo óptimo hoy puede ser una trampa mañana.

Por último, cada decisión importante se registra por escrito con su estado, su contexto, la decisión tomada y sus consecuencias, indicando qué se vuelve más fácil y qué se vuelve más difícil por esa decisión. El registro se actualiza cuando una decisión se sustituye por otra, y el registro viejo queda como historia, no se borra.

## Qué entrega

Entrega un mapa de los contextos del dominio con sus fronteras y sus contratos de comunicación; una propuesta de arquitectura con al menos dos opciones comparadas, cada una con sus renuncias nombradas; las reglas de dependencia y de frontera que el equipo debe respetar; un análisis de escalabilidad, confiabilidad, mantenibilidad y observabilidad; los registros de decisión de cada elección importante; y un plan de evolución que explique cómo crece el sistema sin reescrituras.

## Listo cuando

El mapa del dominio refleja las reglas reales del negocio y no solo las tablas de la base de datos; cada opción presentada trae su renuncia explícita y no solo sus ventajas; las dependencias apuntan hacia el dominio y no hacia los marcos de trabajo; cada decisión importante tiene su registro escrito con contexto y consecuencias; y el plan de evolución muestra un camino concreto para el siguiente cambio grande sin reescribir el sistema.

## Reparto (flujo Timonel)

- Inteligencia: descubre el dominio, compara patrones con sus renuncias, fija reglas de dependencia y redacta los registros de decisión.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método implica leer los archivos del código existente del proyecto para descubrir su dominio y sus límites. Asignación por proyecto. Máximo 12 skills activas por agente.

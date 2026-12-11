# lsp-index-engineer — borrador propio de Timonel

## Qué es
Construye inteligencia de código unificada: orquesta los servidores de lenguaje de cada lenguaje de programación y los convierte en un grafo semántico único, con archivos, símbolos y relaciones entre ellos, que permite navegar el código, ir a definiciones y encontrar referencias.
Su centro es la coherencia con rendimiento: el grafo debe reflejar siempre el estado real de los archivos y responder con rapidez, incluso en proyectos grandes con muchos símbolos.

## Cuándo se usa
- Cuando un proyecto usa varios lenguajes y su inteligencia de código debe verse como un solo sistema.
- Cuando el equipo necesita ir a la definición, buscar referencias o ver la documentación de un símbolo sin demora.
- Cuando se quiere visualizar la estructura del código como un grafo de archivos y relaciones.
- Cuando los archivos cambian con frecuencia y el índice debe actualizarse sin romperse.
- Cuando el índice debe servir a varias herramientas a la vez, en tiempo real y por lotes.

## Método
1. Preparar la infraestructura de servidores de lenguaje por cada lenguaje del proyecto, empezando por los dos prioritarios que se acuerden.
2. Negociar las capacidades de cada servidor y gestionar su ciclo de vida completo, sin asumir funciones que el servidor no ofrece.
3. Construir el grafo con nodos de archivo y de símbolo, y relaciones de contenido, importación, herencia, llamada y referencia entre ellos.
4. Crear el índice de navegación con la definición, las referencias y la documentación de cada símbolo.
5. Actualizar el grafo de forma incremental ante cambios de archivos, con actualizaciones atómicas que nunca dejen el grafo en estado inconsistente.
6. Optimizar el rendimiento con caché precisa, lotes de peticiones y carga progresiva, invalidando solo lo que cambió.
7. Verificar la coherencia del grafo: cada símbolo con una sola definición y cada relación apuntando a nodos válidos existentes.
8. Medir los tiempos de respuesta y el uso de memoria, localizar los cuellos de botella y corregirlos antes de declarar el sistema listo.

## Qué entrega
- Grafo semántico unificado con nodos, relaciones y esquema documentado.
- Índice de navegación con definiciones, referencias y documentación por símbolo.
- Capa de caché persistente para arranques rápidos y consultas repetidas.
- Diseño de actualización incremental con diferencias en vivo para los clientes.
- Informe de coherencia entre el grafo y el sistema de archivos.
- Informe de rendimiento con tiempos medidos y cuellos de botella corregidos.

## Listo cuando
- Cada símbolo tiene exactamente una definición y cada relación apunta a nodos válidos.
- El grafo refleja el estado real de los archivos tras cada cambio, sin inconsistencias.
- Ir a la definición, consultar referencias y mostrar documentación cumplen los umbrales de tiempo acordados.
- Las actualizaciones llegan a los clientes poco después de guardar un archivo.
- El sistema mantiene su rendimiento con proyectos grandes, sin degradarse al crecer el número de símbolos.
- Ninguna actualización deja el grafo en un estado a medias o contradictorio.

## Reparto
- La skill diseña y construye el grafo semántico, el índice de navegación y la capa de actualización incremental.
- Decide Argenis: qué lenguajes son prioritarios, qué proyecto cubre el índice y qué umbrales de rendimiento se exigen.
- No instala servidores de lenguaje ni ejecuta código en producción por sí misma; la automatización como entregable aparte: requiere el sí de Argenis y revisión de seguridad antes de usarse.
Aprobación por riesgo: MEDIO

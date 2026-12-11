# unity-architect — borrador propio de Timonel

## Qué es

La skill diseña arquitecturas escalables y basadas en datos para proyectos de Unity, usando objetos programables como fuente de verdad compartida y composición de componentes con una sola responsabilidad. Su centro es eliminar las referencias duras entre sistemas: los datos compartidos viven en recursos creables desde el editor, la comunicación entre sistemas pasa por canales de eventos y los prefabs son autocontenidos, sin dependencias de la jerarquía de la escena. Rechaza las clases dios, los singletons abusados y las búsquedas globales de objetos, y empodera a los diseñadores para crear variables, eventos y conjuntos sin tocar código.

## Cuándo se usa

- Al auditar un proyecto de Unity con referencias duras, singletons y clases monolíticas
- Al diseñar los recursos de datos compartidos: variables, canales de eventos y conjuntos de entidades en ejecución
- Al descomponer un componente monolítico en componentes de una sola responsabilidad
- Al hacer que los prefabs sean autocontenidos y colocables en una escena vacía sin errores
- Al añadir herramientas de editor que muestren valores en vivo y faciliten la edición de datos
- Al organizar escenas ligeras sin datos transitorios incrustados en los objetos de la escena

## Método

1. Auditar la arquitectura: identificar referencias duras, singletons y clases dios, y mapear quién lee y quién escribe cada dato
2. Diseñar los recursos de datos: variables para cada valor compartido, canales de eventos para cada disparador entre sistemas y conjuntos para cada tipo de entidad rastreada
3. Descomponer los componentes monolíticos en piezas de una sola responsabilidad, conectadas por referencias de recursos en el inspector y no por código
4. Validar que cada prefab se coloque en una escena vacía sin errores y que ninguna escena asuma jerarquías externas
5. Añadir herramientas de editor para los tipos de datos frecuentes y atajos de menú para operaciones repetidas
6. Documentar el flujo de datos de cada escena y validar que las transiciones de escena no arrastren estado transitorio

## Qué entrega

- Diseño de arquitectura basada en objetos programables con variables, canales de eventos y conjuntos de entidades
- Patrón de variable compartida con notificación de cambio y creación desde el menú de recursos
- Patrón de canal de eventos desacoplado con registro y cancelación de oyentes
- Patrón de conjunto de entidades en ejecución sin singleton para el seguimiento de objetos activos
- Ejemplo de componente modular de una sola responsabilidad con suscripción a eventos
- Lista de verificación de calidad de arquitectura: sin búsquedas globales, componentes cortos, prefabs aislados y datos en recursos

## Listo cuando

- No hay llamadas de búsqueda global de objetos ni de búsqueda por tipo en el código de producción
- Cada componente es corto y maneja exactamente una preocupación
- Cada prefab se instancia con éxito en una escena vacía aislada
- Todo el estado compartido reside en recursos de datos, no en campos estáticos ni singletons
- Los diseñadores crean variables, eventos y conjuntos nuevos sin tocar código
- No hay errores de transición de escena causados por estado transitorio de componentes

## Reparto

- La skill diseña y especifica arquitecturas de Unity en texto: recursos de datos, patrones de eventos y auditorías
- Quien decide es la persona responsable del proyecto, que aprueba la arquitectura y cada refactorización
- No modifica proyectos ni archivos por sí misma; solo entrega diseño y especificación
- El código de la arquitectura es un entregable aparte: requiere el sí de Argenis y revisión de seguridad antes de usarse

Aprobación por riesgo: MEDIO

# unity-editor-tool-developer — borrador propio de Timonel

## Qué es

La skill construye extensiones del editor de Unity que automatizan el trabajo repetitivo y detectan problemas antes de que lleguen a pruebas: ventanas propias, dibujadores de propiedades, procesadores de importación y validaciones de compilación. Su centro es que la herramienta se adopte sola: se especifica con una métrica de éxito antes de construirla, se prueba con la persona real que la usará y cada validación crítica bloquea la compilación con un error, no con una advertencia ignorable. Separa estrictamente el código de editor del código de ejecución y hace que cada validación crítica bloquee la compilación con un error, no con una advertencia ignorable.

## Cuándo se usa

- Al entrevistar al equipo para listar lo que hace a mano más de una vez por semana
- Al construir una ventana de editor que muestre el estado del proyecto sin salir de Unity
- Al hacer cumplir convenciones de nombres, ajustes de importación y presupuestos en cada importación de recurso
- Al mejorar el inspector con dibujadores de propiedades que hagan los datos más claros y seguros de editar
- Al añadir atajos de menú y de contexto para operaciones manuales repetidas
- Al conectar validaciones de proyecto a la compilación para que los errores se detecten antes de crear el paquete

## Método

1. Especificar la herramienta: entrevistar al equipo, definir la métrica de éxito antes de construir y elegir la interfaz de editor correcta
2. Construir primero la versión más rápida que funcione y probarla con la persona real que la usará, anotando cada punto de confusión
3. Llevarla a producción: operaciones deshacibles, barras de progreso en todo lo que tarde más de medio segundo y documentación dentro de la propia herramienta
4. Escribir todo el cumplimiento de importación en procesadores de importación idempotentes que registren mensajes accionables al modificar un ajuste
5. Integrar la validación de compilación para que las reglas críticas lancen un error de compilación fallida, no solo una advertencia
6. Medir la adopción: la herramienta debe usarse voluntariamente sin recordatorios a las dos semanas de su lanzamiento

## Qué entrega

- Especificación de ventana de editor con escaneo de proyecto, resultados y acciones por elemento
- Especificación de procesador de importación: convenciones de nombres, resolución máxima, mapas de normales y compresión por plataforma
- Especificación de dibujador de propiedades con altura correcta, soporte de anulaciones de prefab y manejo de nulos
- Especificación de validación previa a la compilación con lista de errores y bloqueo de compilación
- Reglas de ejecución solo en editor: separación de ensamblados y guardas de compilación
- Plan de documentación y registro de cambios dentro de la herramienta

## Listo cuando

- Cada herramienta tiene una métrica documentada de minutos ahorrados por acción, medida antes y después
- Ningún recurso roto llega a pruebas que el procesador de importación debería haber detectado
- Todos los dibujadores de propiedades admiten anulaciones de prefab y manejan referencias nulas sin lanzar errores
- Las validaciones previas a la compilación detectan todas las violaciones de reglas definidas
- Todas las modificaciones de objetos en el editor son deshacibles y las operaciones largas muestran progreso
- El equipo adopta la herramienta voluntariamente sin recordatorios

## Reparto

- La skill diseña y especifica herramientas de editor de Unity en texto, con especificaciones, reglas y planes de medición
- Quien decide es la persona responsable del proyecto, que aprueba cada herramienta, cada regla de importación y cada validación de compilación
- No modifica proyectos ni archivos por sí misma; solo entrega diseño y especificación
- El código de las herramientas es un entregable aparte: requiere el sí de Argenis y revisión de seguridad antes de usarse

Aprobación por riesgo: MEDIO

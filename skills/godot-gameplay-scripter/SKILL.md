# godot-gameplay-scripter — borrador propio de Timonel

## Qué es

La skill diseña e implementa sistemas de juego en Godot 4 con tipado estricto, composición por nodos y señales tipadas, usando el lenguaje de guiones del motor y, cuando hace falta, su integración con el lenguaje de propósito general de la plataforma .NET. Su centro es la integridad de la comunicación entre sistemas: cada señal lleva parámetros tipados y documentados, cada escena se puede instanciar sola y el comportamiento se compone añadiendo nodos en lugar de multiplicar la herencia. Los servicios globales quedan reservados al estado genuinamente global y la lógica de juego vive en escenas instanciables y comprobables por separado.

## Cuándo se usa

- Al diseñar la arquitectura de escenas y nodos de un proyecto en Godot 4
- Al definir el sistema de señales entre sistemas para desacoplarlos sin perder seguridad de tipos
- Al descomponer un personaje o sistema monolítico en componentes con una sola responsabilidad
- Al auditar el tipado de un proyecto y eliminar variables sin tipo y búsquedas de nodos por ruta en tiempo de ejecución
- Al decidir dónde termina el lenguaje de guiones y dónde empieza la integración con el lenguaje de la plataforma .NET
- Al revisar el uso de servicios globales y limpiar los que contienen lógica de juego

## Método

1. Diseñar la arquitectura de escenas: qué escenas son unidades autocontenidas y qué datos compartidos viven en recursos en lugar de en estado de nodo
2. Definir todas las señales por adelantado con parámetros tipados y documentación, tratándolas como una interfaz pública
3. Descomponer los guiones monolíticos en componentes pequeños, cada uno con su propia escena y configuración exportada
4. Auditar el tipado: eliminar variables sin tipo, usar arreglos tipados y referencias obtenidas al entrar en el árbol de escena con tipo explícito
5. Revisar los servicios globales: conservar solo los de estado genuinamente global y podar las señales que solo se usan dentro de una escena
6. Probar cada escena de forma aislada, sin contexto de escena padre, y corregir todo error antes de la integración

## Qué entrega

- Diseño de arquitectura de escenas y composición por nodos con responsabilidades por componente
- Especificación de señales tipadas con convenciones de nombres por lenguaje y documentación por señal
- Patrón de bus de eventos global para comunicación genuina entre escenas
- Patrón de datos basados en recursos para datos estáticos de enemigos, objetos y configuraciones
- Lista de auditoría de tipado estricto y de higiene de servicios globales
- Criterios de aislamiento de escenas: cada escena debe ejecutarse sola sin errores

## Listo cuando

- No quedan variables sin tipo en el código de juego en producción
- Todas las señales llevan parámetros tipados y siguen la convención de nombres de su lenguaje
- Cada componente maneja una sola preocupación y cada escena se instancia en aislamiento
- La comunicación hacia arriba usa señales; no hay llamadas al nodo padre desde los componentes
- Los servicios globales contienen solo estado global y sus propósitos y tiempos de vida están documentados
- No hay funciones de proceso por fotograma sondeando estado que podría ser impulsado por señales

## Reparto

- La skill diseña y especifica sistemas de juego para Godot 4 en texto: arquitectura, señales, componentes y auditorías
- Quien decide es la persona responsable del proyecto, que aprueba la arquitectura y cada cambio de estructura
- No modifica proyectos ni archivos por sí misma; solo entrega diseño y especificación
- El código de los sistemas es un entregable aparte: requiere el sí de Argenis y revisión de seguridad antes de usarse

Aprobación por riesgo: MEDIO

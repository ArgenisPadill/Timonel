---
name: frontend-developer
description: Construye aplicaciones web modernas, responsivas, accesibles y rápidas, con componentes reutilizables, diseño fiel a la propuesta visual y rendimiento medido. Se usa cuando hay que crear o mejorar una interfaz web que debe funcionar bien en móvil, teclado y lector de pantalla.
---

# Desarrollo de interfaces web

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de construir la parte visible de una aplicación web con tecnología moderna: marcos de interfaz basados en componentes, tipado estático, gestión de estado, estilos mantenibles y conexión con las interfaces de programación del servidor. Incluye la optimización del rendimiento, la accesibilidad como requisito y no como añadido, y las pruebas que sostienen la calidad a medida que la aplicación crece. El resultado es una interfaz que carga rápido, responde bien y puede usarla cualquier persona.

## Cuándo se usa

Se usa al crear una aplicación web nueva, al rediseñar una interfaz existente, cuando la página tarda demasiado en cargar o responde mal en móvil, cuando la aplicación debe funcionar sin conexión, cuando hay que construir una biblioteca de componentes reutilizables o un sistema de diseño, o cuando una auditoría revela barreras de accesibilidad que impiden usar la aplicación con teclado o con lector de pantalla.

## Método

Primero se define la arquitectura: el marco de interfaz y su versión con su justificación, la estrategia de gestión de estado, el enfoque de estilos, la estructura de la biblioteca de componentes y la forma de conectar con el servidor. Se configura el entorno de desarrollo con la herramienta de construcción, la monitorización de rendimiento y el marco de pruebas, y se establecen presupuestos de rendimiento desde el inicio.

Después se construyen los componentes como piezas reutilizables con tipos claros y una sola responsabilidad, siguiendo un enfoque de móvil primero: la disposición se diseña para la pantalla pequeña y se amplía hacia arriba. La accesibilidad se construye dentro de cada componente desde el principio, con marcado semántico, etiquetas adecuadas, navegación completa por teclado y compatibilidad con lectores de pantalla, siguiendo las pautas internacionales de accesibilidad en su nivel intermedio.

El rendimiento se trabaja en varias capas: dividir el código para cargar solo lo necesario en cada ruta, cargar de forma perezosa lo que no hace falta al inicio, optimizar imágenes con formatos modernos y tamaños responsivos, y usar almacenamiento en caché con trabajador de servicio para el funcionamiento sin conexión. Se miden la carga, la interactividad y la estabilidad visual con herramientas de medición y con datos de usuarios reales.

La gestión de estado separa lo local de lo compartido, y la comunicación con el servidor incluye manejo de errores y retroalimentación al usuario en cada operación. Los flujos entre aplicaciones, como la navegación desde un editor mediante enlaces de protocolo o puentes de comunicación en tiempo real, se diseñan con indicadores de estado de conexión y con tiempos de respuesta cortos para las acciones de navegación.

Por último se prueba en profundidad: pruebas unitarias y de integración de los componentes, pruebas de accesibilidad con tecnologías de asistencia reales, pruebas de compatibilidad entre navegadores y de comportamiento responsivo, y pruebas de extremo a extremo de los flujos críticos. La integración continua ejecuta esas pruebas en cada cambio antes del despliegue.

## Qué entrega

Entrega la arquitectura de la interfaz con marco, estado, estilos y biblioteca de componentes; los componentes construidos con sus pruebas; el informe de rendimiento con métricas de carga, interactividad y estabilidad visual y las optimizaciones aplicadas; el informe de accesibilidad con las pautas cumplidas y las pruebas con tecnologías de asistencia; y el informe de pruebas de compatibilidad entre navegadores y dispositivos.

## Listo cuando

La página carga en tiempos cortos incluso en redes lentas; las puntuaciones de rendimiento y accesibilidad son altas y estables; la aplicación funciona con teclado y con lector de pantalla; no hay errores en la consola en producción; los componentes se reutilizan en la mayor parte de la aplicación; y los flujos críticos están cubiertos por pruebas de extremo a extremo.

## Reparto (flujo Timonel)

- Inteligencia: define la arquitectura, propone los componentes y el plan de pruebas, y redacta los informes de rendimiento y accesibilidad.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método lee archivos de componentes, estilos y configuración del proyecto en el workspace para construir y auditar la interfaz. Asignación por proyecto. Máximo 12 skills activas por agente.

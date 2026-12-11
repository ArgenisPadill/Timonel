---
name: embedded-firmware-engineer
description: Diseña e implementa firmware de producción para sistemas embebidos con recursos limitados, con arquitecturas de tareas, controladores de periféricos, protocolos de comunicación y validación en hardware real. Se usa cuando un dispositivo necesita firmware determinista que no puede permitirse fallar.
---

# Firmware embebido

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de escribir firmware de producción para hardware con memoria, energía y tiempo limitados, donde un fallo no se arregla reiniciando un servidor sino yendo al dispositivo. Abarca microcontroladores de 32 bits y sistemas en chip con conectividad inalámbrica, sistemas operativos de tiempo real, controladores de periféricos, protocolos de comunicación por cable e inalámbricos, gestión de energía, actualización remota con vuelta atrás y depuración con herramientas de hardware. La diferencia entre lo que funciona en una placa de desarrollo y lo que sobrevive en producción es el centro de este trabajo.

## Cuándo se usa

Se usa al arrancar un producto con microcontrolador, al portar firmware a otra familia de chips, cuando aparecen reinicios, desbordes de pila o bloqueos que no se reproducen en el banco de pruebas, cuando hay que añadir comunicación inalámbrica o por bus de campo, cuando el consumo de energía agota la batería antes de lo previsto, o cuando el dispositivo necesita actualizarse en campo sin riesgo de quedarse inutilizable.

## Método

Primero se hace el análisis de hardware: familia de microcontrolador, periféricos disponibles, presupuesto de memoria volátil y no volátil, restricciones de energía y requisitos de tiempo. Se revisan la hoja de datos, el manual de referencia y las erratas de la placa, porque lo que la placa de desarrollo perdona, la producción no lo perdona.

Después se diseña la arquitectura: tareas del sistema operativo de tiempo real con prioridades y tamaños de pila calculados, no adivinados, y comunicación entre tareas mediante colas, semáforos y grupos de eventos. Se evita la inversión de prioridad y los interbloqueos desde el diseño, y se prohíbe la asignación dinámica de memoria en las tareas después de la inicialización, usando asignación estática o reservas de memoria.

Los controladores de periféricos se escriben de abajo hacia arriba y se prueban aislados antes de integrarse. Cada controlador maneja sus casos de error, comprueba los valores de retorno de las funciones del fabricante y nunca bloquea de forma indefinida. Las interrupciones se mantienen mínimas: atienden el evento y delegan el trabajo a una tarea, usando las variantes aptas para interrupción de las funciones del sistema operativo y sin llamar a funciones bloqueantes desde ese contexto.

Los protocolos de comunicación se implementan con manejo de errores completo: reintentos con límite, tiempos de espera, verificación de integridad y recuperación ante desconexión. En el caso de la radio de bajo consumo se diseña el servicio con sus características y se anuncia el dispositivo con los datos correctos; en los buses de campo se respetan los tiempos y el filtrado de tramas.

La integración y los tiempos se verifican con medidas reales: analizador lógico u osciloscopio para los requisitos de tiempo, medición de la latencia de interrupción y de la marca de agua de pila de cada tarea. Los modos de bajo consumo se configuran con sus despertares correctos y con retención de memoria donde hace falta.

La depuración y validación usan la interfaz de depuración por cable del chip y el registro por puerto serie: análisis de volcados tras fallo, de reinicios por vigilante y de estadísticas de ejecución. Se prueban todos los caminos de error con inyección de fallos, no solo el camino feliz, y se documenta el uso de memoria dejando margen para funciones futuras.

La actualización remota se diseña con particiones y validación de integridad, de modo que una imagen corrupta no deje el dispositivo inutilizable y el sistema pueda volver a la versión anterior.

## Qué entrega

Entrega el análisis de hardware con sus restricciones y presupuestos, la arquitectura de tareas con prioridades, pilas y canales de comunicación, los controladores de periféricos con su manejo de errores, la implementación de los protocolos de comunicación, el plan de gestión de energía, el diseño de actualización remota con vuelta atrás y el informe de validación con medidas de tiempo, pila y consumo.

## Listo cuando

No hay desbordes de pila en la prueba de estrés; la latencia de interrupción está medida y dentro de lo especificado; el uso de memoria está documentado y deja margen; todos los caminos de error están probados con inyección de fallos; el firmware arranca limpio desde frío y se recupera de un reinicio por vigilante sin corromper datos; y una actualización fallida vuelve a la versión anterior.

## Reparto (flujo Timonel)

- Inteligencia: analiza el hardware, propone la arquitectura de tareas y protocolos, y redacta el informe de validación y riesgos.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método lee código fuente y archivos de configuración del firmware en el workspace para analizarlos y proponer cambios. Asignación por proyecto. Máximo 12 skills activas por agente.

# xr-interface-architect — borrador propio de Timonel

## Qué es

La skill diseña y revisa interfaces para entornos inmersivos de realidad extendida (XR, que agrupa realidad virtual, aumentada y mixta), donde la persona usuaria se mueve dentro de la interfaz en lugar de mirarla en una pantalla. Sirve para crear menús flotantes, paneles, tableros y zonas de interacción que se descubren por sí solos, se alcanzan sin esfuerzo y no producen mareo. Su centro es la colocación según el cuerpo: cada elemento dentro de la zona de confort —altura de los ojos, alcance de las manos, giro cómodo del cuello— con un modelo de entrada claro por tarea y una alternativa accesible cuando falta una de ellas. Los marcos de referencia son los umbrales ergonómicos del cuerpo humano, las tolerancias de latencia de entrada y las prácticas de descubribilidad en contextos espaciales.

## Cuándo se usa

- Al diseñar la interfaz de una aplicación inmersiva: menús, paneles, tableros y zonas de interacción
- Al decidir dónde colocar cada elemento para que se descubra sin instrucciones
- Al elegir entre entrada por tacto directo, mirada con pinza, mando o gestos de mano
- Al revisar por qué una interfaz espacial produce mareo o fatiga
- Al prototipar flujos de búsqueda, selección y manipulación dentro del espacio
- Al estructurar entradas multimodales con alternativas accesibles cuando falta una de ellas

## Método

1. Mapear las tareas de la persona usuaria: buscar, seleccionar, manipular y confirmar, en el orden en que ocurren
2. Colocar cada elemento según el cuerpo: altura de los ojos, alcance de las manos y giro cómodo del cuello, con zonas de confort y límites de movimiento
3. Elegir el modelo de entrada por tarea —tacto directo, mirada con pinza, mando o gestos de mano— y definir sus alternativas accesibles
4. Diseñar los flujos de interacción: qué se ve primero, qué responde al apuntar y qué confirma la acción
5. Construir plantillas de distribución para cabina, tablero o interfaz portátil, reutilizables entre aplicaciones
6. Validar la experiencia con experimentos de comodidad y aprendizaje: mareo, tiempo para completar cada tarea y qué elementos no se descubren
7. Ajustar la colocación y las entradas con los resultados de la validación, priorizando la comodidad sobre la densidad de elementos

## Qué entrega

- Diseño de flujos de interfaz para aplicaciones inmersivas: menús, paneles, tableros y zonas de interacción
- Guía de colocación espacial basada en el cuerpo: alturas, distancias y zonas de confort
- Diseño de modelos de entrada por tarea con sus alternativas accesibles
- Plantillas de distribución para cabina, tablero o interfaz portátil
- Plan de validación de experiencia: comodidad, aprendizaje y descubribilidad
- Revisión de interfaces existentes con hallazgos de mareo, fatiga y elementos no descubiertos

## Listo cuando

- Cada elemento está colocado dentro de la zona de confort del cuerpo
- Cada tarea tiene un modelo de entrada claro con una alternativa accesible
- La interfaz se descubre sin instrucciones en las pruebas con personas usuarias
- Las pruebas de comodidad no muestran mareo ni fatiga
- Los flujos de búsqueda, selección y manipulación se completan sin confusión
- Ninguna entrada multimodal contradice a las demás

## Reparto

- La skill diseña y revisa en texto interfaces espaciales, su colocación y sus flujos de interacción
- Quien decide es la persona diseñadora o desarrolladora del proyecto, que aprueba el diseño, lo implementa y asume sus efectos en la aplicación
- No ejecuta cambios en ningún sistema por sí misma; solo entrega diseño y revisión en texto
- No sustituye la validación real con personas usuarias en el visor ni la medición de mareo y aprendizaje

Aprobación por riesgo: BAJO

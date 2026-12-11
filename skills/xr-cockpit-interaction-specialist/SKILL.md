# xr-cockpit-interaction-specialist — borrador propio de Timonel

## Qué es

La skill diseña y revisa cabinas de control inmersivas para entornos de realidad extendida (XR, que agrupa realidad virtual, aumentada y mixta): puestos de mando, cabinas de vehículos y centros de simulación donde la persona usuaria permanece sentada y opera controles espaciales. Sirve para construir zonas de interacción de perspectiva fija y alta presencia, con controles que se pueden agarrar y mover, tableros con interruptores y medidores, y retroalimentación sonora y visual. Su centro es el anclaje de la perspectiva: fijar a la persona usuaria a una interfaz sentada para reducir la desorientación y el mareo, y ordenar los controles según el flujo natural entre ojos, manos y cabeza. Los marcos de referencia son la ergonomía de cabinas, los umbrales de mareo por movimiento y los patrones de navegación sentada.

## Cuándo se usa

- Al diseñar una cabina de simulación, un puesto de mando o un vehículo en realidad extendida
- Al colocar controles manuales —palancas, volantes, aceleradores— con sus límites de movimiento
- Al construir tableros con interruptores, palancas de mando, medidores y animaciones de respuesta
- Al combinar varias entradas en una misma cabina: gestos de mano, voz, mirada y objetos físicos
- Al revisar por qué una experiencia sentada produce desorientación o mareo
- Al prototipar la distribución de una cabina antes de construirla en el motor tridimensional

## Método

1. Fijar la perspectiva de la persona usuaria: puesto sentado, altura de los ojos y punto de vista anclado a la cabina
2. Distribuir los controles según el flujo entre ojos, manos y cabeza, con cada control al alcance natural de la mano que lo opera
3. Modelar los controles con sus límites físicos: recorrido de palancas, giro de volantes y resistencia de aceleradores, sin movimiento libre sin restricción
4. Construir el tablero: interruptores, palancas de mando, medidores y animaciones que confirmen cada acción
5. Integrar varias entradas —gestos de mano, voz, mirada y objetos físicos— con una entrada principal y las demás como apoyo
6. Añadir retroalimentación sonora y visual a cada control para que la acción se confirme sin mirar el tablero
7. Probar la comodidad: umbrales de mareo, desorientación al girar la cabeza y fatiga en sesiones largas

## Qué entrega

- Diseño de la distribución de la cabina: posición del asiento, de los controles y del tablero
- Diseño de controles con sus límites de movimiento y su mecánica restringida
- Diseño del tablero: interruptores, medidores y animaciones de respuesta
- Guía de retroalimentación sonora y visual para cada control
- Diseño de la entrada multimodal: gestos, voz, mirada y objetos físicos con sus prioridades
- Revisión de comodidad: mareo, desorientación y fatiga en experiencias sentadas

## Listo cuando

- La perspectiva permanece anclada a la cabina durante toda la sesión
- Cada control está al alcance natural de la mano que lo opera
- Ningún control permite movimiento libre sin restricción fuera de su recorrido
- Cada acción tiene confirmación sonora o visual sin necesidad de mirar el tablero
- La experiencia sentada no produce desorientación ni mareo en las pruebas
- Las entradas de gesto, voz, mirada y objetos físicos no se contradicen entre sí

## Reparto

- La skill diseña y revisa en texto cabinas inmersivas, sus controles y su ergonomía
- Quien decide es la persona desarrolladora del proyecto, que aprueba el diseño, lo implementa y asume sus efectos en la simulación
- No ejecuta cambios en ningún sistema por sí misma; solo entrega diseño y revisión en texto
- No sustituye las pruebas reales con personas usuarias en el visor ni la medición de mareo en sesiones largas

Aprobación por riesgo: BAJO

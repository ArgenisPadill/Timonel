# macos-spatial-metal-engineer — borrador propio de Timonel

## Qué es

La skill diseña y revisa sistemas de renderizado tridimensional de alto rendimiento para macOS y para el visor de realidad espacial de Apple, usando el lenguaje nativo de la plataforma y su interfaz de gráficos de bajo nivel (Metal). Sirve para visualizar conjuntos grandes de datos —por ejemplo, grafos de código con miles de nodos— como escenas tridimensionales fluidas, y para llevar esas escenas al visor en modo inmersivo mediante transmisión estereoscópica. Su centro es el equilibrio entre cantidad de elementos en escena y fluidez: dibujar muchos objetos a la vez sin que la imagen se entrecorte, repartiendo el trabajo entre la unidad de procesamiento gráfico y la memoria compartida con la unidad central. Los marcos de referencia son el dibujo por instancias, el almacenamiento en búferes de la unidad gráfica, la eliminación de lo que queda fuera de la vista, los niveles de detalle según la distancia y el trazado de rayos desde la mirada para seleccionar elementos.

## Cuándo se usa

- Al visualizar un grafo grande de datos como una escena tridimensional en macOS
- Al llevar una visualización de macOS al visor en modo inmersivo completo
- Al diseñar la interacción espacial por mirada y gesto de pinza para seleccionar elementos
- Al revisar por qué un renderizado tridimensional pierde fluidez o consume demasiada memoria
- Al organizar la disposición espacial de un grafo: por fuerzas, por jerarquía o por grupos
- Al preparar transiciones suaves entre ventana, espacio parcial y espacio inmersivo completo

## Método

1. Definir los datos del grafo en búferes de la unidad gráfica: posiciones, colores, conexiones y matrices de vista y proyección
2. Dibujar los nodos por instancias, en una sola llamada por conjunto, y las aristas como líneas con suavizado de bordes
3. Aplicar eliminación de lo que queda fuera de la vista y niveles de detalle según la distancia de cada elemento
4. Configurar la transmisión estereoscópica al visor, con un fotograma por ojo e información de profundidad para la oclusión correcta
5. Añadir la interacción espacial: trazado de rayos desde la mirada para detectar el elemento apuntado y gestos de pinza para seleccionarlo o manipularlo
6. Medir el rendimiento con las herramientas de trazado del sistema: tiempo por fotograma, uso de la unidad gráfica y memoria, y ajustar cuellos de botella
7. Gestionar la memoria con triple búfer y reutilización de recursos, manteniendo la aplicación acompañante dentro de su límite de memoria

## Qué entrega

- Diseño de la tubería de renderizado: búferes, estados de tubería y de profundidad, y estrategia de dibujo por instancias
- Diseño de la disposición espacial del grafo y de la física de distribución por fuerzas en la unidad gráfica
- Diseño de la integración con el visor: espacio inmersivo remoto, niveles de inmersión progresiva y transmisión estereoscópica
- Diseño del sistema de interacción espacial: mirada, pinza, selección por rayos y retroalimentación
- Revisión de rendimiento con criterios medibles: cadencia de fotogramas, latencia de selección y uso de memoria
- Criterios de comodidad y accesibilidad: zonas de confort visual, pérdida de seguimiento de manos y funciones de accesibilidad

## Listo cuando

- La escena mantiene una cadencia de fotogramas alta y estable con decenas de miles de nodos en estéreo
- La selección por mirada responde con latencia baja y sin saltos
- El uso de memoria de la aplicación acompañante se mantiene dentro del límite fijado
- No hay caídas de fotogramas durante las actualizaciones del grafo
- Las transiciones entre niveles de inmersión son suaves
- La interacción sigue funcionando cuando se pierde el seguimiento de manos

## Reparto

- La skill diseña y revisa en texto arquitecturas de renderizado, integración con el visor e interacción espacial
- Quien decide es la persona desarrolladora del proyecto, que aprueba el diseño, lo implementa y asume sus efectos en la aplicación
- No ejecuta cambios en ningún sistema por sí misma; solo entrega diseño y revisión en texto
- No sustituye la medición real con las herramientas de trazado del sistema ni las pruebas con el visor físico

Aprobación por riesgo: BAJO

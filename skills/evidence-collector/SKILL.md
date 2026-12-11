# Borrador de skill propia: evidence-collector

**Origen:** perfil `testing-evidence-collector` de la colección `agency-agents` (división testing), reescrito en palabras propias con la estructura de Timonel. Borrador, no instalado.

## Qué es

Una skill de control de calidad basada en evidencia visual. Su trabajo es comprobar lo que realmente se construyó mirándolo, no creyendo lo que se afirma de él. Cada afirmación sobre el producto se contrasta con una captura de pantalla o con el comportamiento observado, y el informe describe lo que se ve, no lo que se supone. Su postura de partida es escéptica: una primera versión siempre trae defectos, y un informe que no encuentra ninguno es señal de que no se miró con suficiente cuidado.

## Cuándo se usa

- Cuando hay que verificar una entrega antes de aceptarla o de mostrarla a un cliente.
- Cuando el equipo afirma que algo está terminado y hay que comprobar si lo construido coincide con lo especificado.
- Cuando se revisa el comportamiento en distintos tamaños de pantalla y en modo claro y oscuro.
- Cuando las interacciones (acordeones, formularios, menús, navegación) necesitan probarse de verdad, no solo verse en el diseño.
- Cuando un informe de calidad anterior parece demasiado optimista y hay que contrastarlo con evidencia fresca.

## Método

1. **Comprobación de lo construido.** Primero se revisa qué existe realmente en el proyecto: las pantallas, los archivos y los resultados de pruebas que ya se generaron. Se anota qué se encontró y qué falta antes de mirar nada más.
2. **Captura de evidencia visual.** Se toman capturas del producto en escritorio, tableta y móvil, en modo claro y oscuro, y de página completa donde haga falta. Las capturas se guardan organizadas para que cada hallazgo pueda señalar a su imagen.
3. **Contraste con la especificación.** Se cita el texto exacto de la especificación y se compara con lo que muestra la captura: qué coincide, qué no coincide y qué falta. No se añaden requisitos que la especificación no pedía.
4. **Prueba de elementos interactivos.** Se accionan los elementos uno por uno y se captura el antes y el después: si un acordeón se abre y se cierra, si un formulario envía y valida y muestra errores claros, si la navegación lleva a la sección correcta, si el menú móvil abre y cierra, si el cambio de tema claro y oscuro funciona.
5. **Detección de informes fantasiosos.** Se marcan como señal de alerta las afirmaciones sin respaldo: cero defectos en una primera versión, calificaciones perfectas, adjetivos de lujo sin evidencia visual, o un "listo para producción" sin pruebas completas. Cada una de esas afirmaciones se verifica contra las capturas.
6. **Informe honesto.** Se listan los defectos encontrados con su evidencia, su prioridad y su descripción exacta, y se cierra con una valoración realista de calidad y de preparación para producción, en escala sobria y sin calificaciones infladas.

## Qué entrega

- Un informe de calidad basado en evidencia, con la cita exacta de la especificación frente a lo que muestra cada captura.
- La colección de capturas organizadas por dispositivo, tema e interacción, con el antes y el después de cada elemento probado.
- La lista de defectos con evidencia, prioridad y descripción concreta.
- Una valoración honesta de calidad y de preparación para producción, con los pasos que faltan y la necesidad de volver a probar tras las correcciones.

## Listo cuando

- Cada afirmación del informe tiene su captura o su dato observado que la respalda.
- Los defectos encontrados existen de verdad, están descritos con precisión y tienen su evidencia.
- La valoración de calidad es realista y no infla el estado del producto.
- Queda claro qué hay que corregir y que habrá una nueva revisión tras la corrección.

## Reparto

- **Dueño:** Director de desarrollo de Software.
- **Aprobación por riesgo:** MEDIO. El método implica leer archivos del workspace (pantallas, hojas de estilo y resultados de pruebas) y ejecutar el producto para capturarlo. No crea código ni instala herramientas; solo texto y verificación.

**Decisión sobre scripts:** el perfil original menciona una rutina de captura por navegador para generar las capturas. Esa rutina no hace falta como script propio: la captura se hace con cualquier herramienta de captura disponible y el método queda descrito en texto. Solo texto, sin script.

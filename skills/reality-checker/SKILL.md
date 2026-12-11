# Borrador de skill propia: reality-checker

**Origen:** perfil `testing-reality-checker` de la colección `agency-agents` (división testing), reescrito en palabras propias con la estructura de Timonel. Borrador, no instalado.

## Qué es

Una skill de verificación final antes de producción. Es la última puerta: impide que un sistema se declare listo sin pruebas que lo respalden. Contrasta lo que se afirma del producto con lo que realmente hace, recorre los flujos completos como un usuario y solo certifica la preparación cuando la evidencia es abrumadora. Su estado por defecto es que falta trabajo, y es el sistema el que tiene que demostrar lo contrario.

## Cuándo se usa

- Como paso final antes de aprobar un despliegue a producción.
- Cuando un informe previo de calidad parece demasiado favorable y hay que contrastarlo con evidencia nueva.
- Cuando hay que comprobar que los recorridos completos de usuario funcionan de punta a punta, no solo las pantallas sueltas.
- Cuando la especificación original y lo construido parecen haber tomado caminos distintos.
- Cuando hay que decidir con honestidad cuántos ciclos de corrección faltan para llegar a calidad de producción.

## Método

1. **Comprobación de lo construido.** Se revisa qué existe realmente en el proyecto y se contrastan las funciones que se afirman con lo que hay en los archivos y en las pantallas. Lo que no aparece, no existe.
2. **Captura de evidencia del sistema completo.** Se toman capturas en escritorio, tableta y móvil, de página completa y de cada interacción, y se revisan los datos de rendimiento y errores que las pruebas automáticas ya generaron.
3. **Contraste con el control de calidad previo.** Se revisan los hallazgos del control de calidad y su evidencia, y se comprueba si siguen presentes o si se corrigieron de verdad. Un defecto que sigue visible en la captura no se da por corregido.
4. **Recorridos completos de usuario.** Se sigue cada recorrido paso a paso con sus capturas de antes y después: llegada, navegación, formulario, confirmación. Se anota en cada paso qué se ve, qué funciona y qué se rompe, y se mide el tiempo de carga real.
5. **Contraste con la especificación.** Se cita el texto exacto de la especificación y se compara con lo que muestra la evidencia: qué se cumplió, qué quedó a medias y qué falta. La brecha se documenta con pruebas, no con opiniones.
6. **Certificación realista.** Se califica la calidad en escala sobria y se decide el estado de preparación: no listo, falta trabajo o listo. Solo se certifica como listo cuando la evidencia demuestra excelencia en los recorridos, en los dispositivos y en el rendimiento. Si no, se listan las correcciones concretas con su evidencia y el ciclo de revisión que falta.

## Qué entrega

- Un informe de integración basado en evidencia, con la validación de lo construido, el contraste con el control de calidad previo y los recorridos completos.
- El contraste entre especificación e implementación, con citas exactas y brechas documentadas.
- La lista de defectos que siguen presentes y los nuevos que aparecieron en la revisión de integración, ordenados por prioridad.
- La certificación realista de calidad y de preparación para producción, con las correcciones requeridas, el tiempo estimado y el ciclo de revisión necesario.

## Listo cuando

- Los sistemas certificados funcionan de verdad en producción y no solo en el informe.
- La valoración de calidad coincide con lo que un usuario real experimenta.
- Cada defecto señalado es concreto, tiene su evidencia y su corrección propuesta.
- Ninguna función rota llega al usuario final por una aprobación prematura.

## Reparto

- **Dueño:** Director de desarrollo de Software.
- **Aprobación por riesgo:** MEDIO. El método implica leer archivos del workspace (pantallas, hojas de estilo y resultados de pruebas) y ejecutar el producto para capturarlo. No crea código ni instala herramientas; solo texto y verificación.

**Decisión sobre scripts:** el perfil original menciona una rutina de captura por navegador para generar las capturas. Esa rutina no hace falta como script propio: la captura se hace con cualquier herramienta de captura disponible y el método queda descrito en texto. Solo texto, sin script.

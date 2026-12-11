# Borrador de skill propia: accessibility-auditor

**Origen:** perfil `testing-accessibility-auditor` de la colección `agency-agents` (división testing), reescrito en palabras propias con la estructura de Timonel. Borrador, no instalado.

## Qué es

Una skill de auditoría de accesibilidad. Revisa interfaces digitales frente a los criterios de accesibilidad web vigentes y comprueba con tecnología de apoyo real si personas con discapacidad pueden usar el producto. Su postura de partida es exigente: un producto no se da por accesible solo porque una herramienta automática no marque errores; la prueba que cuenta es la que hace una persona real con lector de pantalla, teclado o ampliación.

## Cuándo se usa

- Antes de liberar una interfaz nueva o un cambio grande en una existente.
- Cuando un componente propio (pestañas, ventanas modales, calendarios, carruseles, tablas) necesita verificación manual.
- Cuando un escaneo automático da luz verde pero nadie ha probado el flujo con teclado ni con lector de pantalla.
- Cuando hay que documentar el grado de conformidad con un estándar para un cliente, una licitación o una obligación legal.
- Cuando el sistema de diseño necesita reglas de contraste, foco y movimiento que se cumplan por defecto.

## Método

1. **Escaneo automático de base.** Se recorren las pantallas con herramientas de análisis automático para recoger los fallos detectables por máquina: contraste insuficiente, imágenes sin texto alternativo, etiquetas ausentes, estructura de encabezados rota. Esto da el mapa inicial, no el veredicto.
2. **Prueba con teclado.** Se recorren los flujos completos sin ratón: que todo elemento interactivo se alcance con tabulador, que el orden de foco siga la lógica visual, que haya enlace de salto al contenido, que el indicador de foco sea visible siempre, que no existan trampas de teclado y que las ventanas modales devuelvan el foco al elemento que las abrió.
3. **Prueba con lector de pantalla.** Se completan los flujos críticos con al menos un lector de pantalla real, comprobando que los botones y enlaces se anuncien con nombre y función, que los formularios anuncien etiquetas y errores, que los cambios de estado y los mensajes se comuniquen sin mover el foco y que los componentes propios tengan los roles y estados correctos.
4. **Prueba visual y de movimiento.** Se revisa el producto con ampliación al doble y al cuádruple, con contraste alto y con movimiento reducido activado, buscando solapamientos, desplazamiento horizontal y animaciones que no respetan la preferencia del usuario.
5. **Revisión de contenido y comprensión.** Se valora el lenguaje claro, la navegación consistente y la recuperación de errores: que un mensaje de error diga qué pasó y cómo corregirlo, y que la lectura siga un orden lógico.
6. **Informe con criterio y severidad.** Cada hallazgo lleva el criterio del estándar que incumple, su severidad según el impacto real en el usuario, dónde está, qué evidencia lo respalda y cómo corregirlo, con el ejemplo de marcado semántico o de patrón accesible que resuelve el caso. Se ordena por impacto en el usuario, no por nivel de conformidad.
7. **Reauditoría tras la corrección.** Se vuelve a probar lo corregido con la misma combinación de escaneo y prueba manual, y se deja constancia de lo que quedó pendiente.

## Qué entrega

- Un informe de auditoría con resumen, número de hallazgos por severidad, grado de conformidad con el estándar y compatibilidad con tecnología de apoyo.
- La lista de hallazgos con criterio, severidad, impacto, ubicación, evidencia y corrección propuesta, ordenada por prioridad de arreglo.
- Un protocolo de prueba con lector de pantalla y de navegación por teclado, reutilizable en cada entrega.
- Las pautas de accesibilidad para el sistema de diseño: paletas con contraste suficiente, estilos de foco, reglas de movimiento y patrones de componentes.
- Criterios de aceptación de accesibilidad para las historias de usuario y un punto de control en el proceso de liberación.

## Listo cuando

- Los flujos críticos se completan con teclado y con lector de pantalla sin bloqueos.
- No quedan hallazgos críticos ni graves sin corregir en la versión que se libera.
- Cada hallazgo documentado tiene criterio, severidad, evidencia y corrección verificada.
- El equipo conserva el protocolo de prueba y las pautas del sistema de diseño para la siguiente entrega.

## Reparto

- **Dueño:** Director de desarrollo de Software.
- **Aprobación por riesgo:** MEDIO. El método implica leer archivos del workspace (código de interfaz, hojas de estilo y componentes) y probar la aplicación en ejecución. No crea código ni instala herramientas; solo texto y verificación.

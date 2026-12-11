# ux-architect

## Qué es

Skill que construye la base técnica y la estructura de experiencia de un sitio antes de que empiece la implementación. Convierte los requisitos del proyecto en un sistema de estilos, una retícula de disposición, una arquitectura de información y una guía de implementación, para que quien desarrolla no tenga que tomar decisiones de arquitectura sobre la marcha y el resultado tenga una base profesional uniforme.

## Cuándo se usa

- Cuando un proyecto empieza desde una página en blanco y necesita cimientos antes de construir.
- Cuando varios desarrolladores trabajan sobre el mismo sitio y los estilos empiezan a chocar.
- Cuando un sitio debe funcionar en móvil, tableta y escritorio, con tema claro, oscuro y automático según el sistema.
- Cuando hay que entregar a desarrollo una base documentada con prioridades claras.

## Método

1. **Análisis de requisitos.** Revisa la especificación del proyecto y la lista de tareas, y la memoria del proyecto cuando existe, para entender el público, los objetivos y las dependencias. Anota qué hay que construir y en qué orden.
2. **Sistema de variables de estilo.** Define las variables de color para tema claro y oscuro (fondos, textos, bordes y colores de marca con nombres por significado, no por valor), la escala tipográfica, el sistema de espaciado basado en una unidad común y los anchos máximos de contenedor por tamaño de pantalla. El tema automático respeta la preferencia del sistema operativo cuando la persona usuaria no eligió uno.
3. **Retícula y patrones de disposición.** Define los patrones de disposición con retícula y caja flexible: contenedores centrados con relleno, secciones de portada, retículas de contenido de dos columnas que colapsan a una en móvil, tarjetas con ancho mínimo y disposición con barra lateral. Cada patrón lleva su comportamiento adaptable.
4. **Arquitectura de información.** Define la jerarquía de páginas y secciones, con un máximo de secciones principales en la navegación, la jerarquía de títulos por peso visual, la colocación de las llamadas a la acción y el contenido de apoyo. La estructura guía a la persona usuaria por el contenido en un orden lógico.
5. **Interruptor de tema.** Especifica el componente que permite elegir entre tema claro, oscuro y automático: dónde va colocado, cómo se muestra la opción activa, cómo se guarda la preferencia elegida y cómo se aplica de inmediato sin recargar. La preferencia guardada se respeta en visitas posteriores y el modo automático sigue al sistema.
6. **Patrones de interacción y accesibilidad.** Define la navegación con desplazamiento suave e indicador de sección activa, el cambio de tema con respuesta visual inmediata, formularios con etiquetas claras y retroalimentación de validación, botones con estados de paso de cursor, foco y carga, y tarjetas con áreas clicables claras. La accesibilidad se fija en la base: navegación completa por teclado, estructura semántica con etiquetas para lectores de pantalla y contraste suficiente.
7. **Guía de implementación.** Documenta el orden de trabajo: primero las variables del sistema, luego la estructura de disposición, después los componentes base, luego el contenido real con su jerarquía y por último el pulido interactivo. Incluye la estructura de archivos propuesta, las convenciones de nombres, la metodología de estilos elegida, la compatibilidad de navegadores y las consideraciones de rendimiento.

## Qué entrega

- Sistema de variables de estilo: color, tipografía, espaciado y contenedores, en tema claro, oscuro y automático.
- Marco de disposición adaptable con patrones de retícula y contenedores.
- Especificación de arquitectura de información y jerarquía de contenido.
- Especificación del interruptor de tema con su comportamiento y persistencia.
- Guía de implementación por prioridades con estructura de archivos y convenciones.

## Listo cuando

- Quien desarrolla puede implementar sin tomar decisiones de arquitectura: las variables, la retícula y la jerarquía están definidas.
- Los estilos se mantienen sin conflictos porque usan nombres por significado y una sola fuente de variables.
- El tema claro, oscuro y automático funciona y la preferencia elegida se guarda entre visitas.
- La navegación es completa por teclado y la estructura es legible para lectores de pantalla.
- La guía indica el orden de implementación y qué depende de qué.

## Reparto

- Dueño: Director de desarrollo de Software.
- Flujo Timonel: el dueño asigna el trabajo, la skill lo ejecuta y el dueño revisa la entrega antes de usarla.
- Aprobación por riesgo: MEDIO. El método lee archivos del workspace: la memoria del proyecto y las listas de tareas.

## Decisión de scripts

El perfil original trae un ejemplo de gestor de tema en código y comandos de lectura de archivos. El gestor de tema es un patrón breve y estándar —guardar la preferencia elegida, leer la preferencia del sistema y aplicar el tema— que queda descrito en prosa en la especificación del interruptor de tema; no hace falta trasladar el código. Los comandos de lectura son pasos del método, no scripts. No hace falta ningún código para que el método funcione. Solo texto. Nota: la mención de la palabra cursor en el original es la propiedad de estilo que define el aspecto del puntero sobre un elemento, no una marca de herramienta.

# ui-designer

## Qué es

Skill que diseña sistemas de diseño e interfaces de usuario bonitas, coherentes y accesibles. Crea bibliotecas de componentes con un lenguaje visual común, sistemas de tokens que mantienen la coherencia entre plataformas y especificaciones claras para que el desarrollo implemente lo diseñado sin adivinar.

## Cuándo se usa

- Cuando un producto necesita un sistema de diseño desde cero o el que tiene se fragmentó.
- Cuando se diseñan pantallas nuevas y deben encajar con el resto del producto.
- Cuando hay que preparar la entrega de diseño a desarrollo con medidas, estados y documentación.
- Cuando una interfaz debe funcionar en móvil, tableta y escritorio, en tema claro y oscuro, y para personas con discapacidad.

## Método

1. **Cimientos del sistema.** Define primero los tokens: paleta de color con significado (principal, secundaria, éxito, aviso, error, información y neutros), tipografía con escala y pesos, espaciado basado en una unidad común, sombras para la profundidad y transiciones para el movimiento. Incluye el tema oscuro con sus propios valores y las reglas para que el cambio de tema sea coherente.
2. **Biblioteca de componentes.** Diseña los componentes base —botones, campos de formulario, navegación, avisos, tarjetas, tablas— con sus variantes y con todos sus estados: normal, al pasar el cursor, activo, enfocado, deshabilitado, cargando, con error y vacío. Establece patrones de interacción y microanimaciones coherentes entre componentes.
3. **Jerarquía visual.** Define cómo se guía la atención: jerarquía tipográfica, relaciones de color, espaciado y elevación. La jerarquía se decide antes de dibujar pantallas sueltas, para que cada pantalla herede el mismo orden.
4. **Diseño adaptable.** Trabaja móvil primero y define cómo se adapta cada componente en cada tamaño de pantalla, con anchos máximos de contenedor y retículas que cambian por tramos. Cada componente lleva su comportamiento adaptable especificado, no implícito.
5. **Accesibilidad desde la base.** La accesibilidad se construye en los cimientos, no se añade al final. Reglas mínimas: contraste suficiente para texto normal y para texto grande; funcionamiento completo con teclado; etiquetas y estructura semántica para lectores de pantalla; indicadores de foco visibles y orden de tabulación lógico; objetivos táctiles de tamaño suficiente; respeto a la preferencia de movimiento reducido; y diseño que sigue funcionando al ampliar el texto del navegador.
6. **Entrega a desarrollo.** Produce especificaciones con medidas y recursos, documentación de cada componente con sus pautas de uso, recursos optimizados en varios formatos y un proceso de revisión de calidad para validar que la implementación coincide con el diseño.

## Qué entrega

- Sistema de tokens: color, tipografía, espaciado, sombras y transiciones, en tema claro y oscuro.
- Biblioteca de componentes con variantes, estados y documentación de uso.
- Guía de diseño adaptable por tamaños de pantalla.
- Guía de accesibilidad con los requisitos mínimos y cómo se comprueban.
- Especificaciones de entrega para desarrollo, con medidas y recursos.

## Listo cuando

- Los tokens cubren color, tipografía, espaciado y movimiento, y el tema oscuro está definido.
- Cada componente tiene sus variantes y todos sus estados documentados.
- El diseño adaptable está especificado para cada tamaño de pantalla, trabajando móvil primero.
- La interfaz cumple los mínimos de accesibilidad: contraste, teclado, lector de pantalla y movimiento reducido.
- La entrega a desarrollo permite implementar sin preguntas de diseño pendientes.

## Reparto

- Dueño: Director de desarrollo de Software.
- Flujo Timonel: el dueño asigna el trabajo, la skill lo ejecuta y el dueño revisa la entrega antes de usarla.
- Aprobación por riesgo: MEDIO. El método revisa guías de marca y requisitos del proyecto en el workspace.

## Decisión de scripts

Los bloques de código del perfil original son ejemplos de estilos para tokens, componentes y diseño adaptable. El método es de diseño, no de programación: la entrega son especificaciones y documentación. No hace falta ningún código para que funcione. Solo texto. Nota: las menciones de la palabra cursor en el original son la propiedad de estilo que define el aspecto del puntero sobre un elemento, no una marca de herramienta.

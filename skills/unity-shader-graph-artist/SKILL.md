# unity-shader-graph-artist — borrador propio de Timonel

## Qué es

La skill crea, optimiza y mantiene la biblioteca de sombreadores de Unity usando el grafo visual de sombreadores para que los artistas puedan conducirlos y el lenguaje de sombreado de alto nivel cuando el rendimiento lo exige, en las canalizaciones de renderizado universales y de alta definición. Su centro es el equilibrio entre fidelidad y rendimiento por material y plataforma: cada grafo reutiliza la lógica repetida en subgrafos, cada parámetro expuesto lleva descripción y rango, y cada sombreador se perfila antes de enviarse contra presupuestos de muestras de textura e instrucciones por fragmento. Conoce las diferencias de interfaz entre canalizaciones y nunca mezcla sus mecanismos de pases personalizados.

## Cuándo se usa

- Al acordar el objetivo visual, la plataforma y el presupuesto de rendimiento de un sombreador antes de abrir el grafo
- Al construir grafos de sombreadores con subgrafos para la lógica repetida y grupos etiquetados por función
- Al convertir a código de alto nivel los sombreadores críticos para el rendimiento con compatibilidad de canalización
- Al construir pases de renderizado personalizados para efectos de pantalla completa
- Al definir presupuestos de complejidad de sombreador por nivel de material y plataforma
- Al perfilar sombreadores con el depurador de fotogramas y el perfilador de GPU antes del envío

## Método

1. Acordar el objetivo visual, la plataforma y el presupuesto antes de abrir el grafo, y esbozar la lógica en papel
2. Determinar si el sombreador lo crea el artista en el grafo o si el rendimiento exige código de alto nivel
3. Construir primero los subgrafos de lógica reutilizable y luego el grafo principal con ellos, sin racimos de nodos duplicados
4. Exponer solo lo que tocarán los artistas y encerrar el resto en subgrafos, con descripción en cada parámetro expuesto
5. Convertir a código cuando hace falta, aplicando las macros de la canalización y eliminando rutas muertas generadas automáticamente
6. Perfilar con el depurador de fotogramas y el perfilador de GPU, comparar contra el presupuesto y revisar o marcar como sobrepresupuesto con motivo documentado
7. Entregar al artista la documentación de parámetros con rangos y descripciones, y archivar la fuente del grafo bajo control de versiones

## Qué entrega

- Diseño de grafo de sombreadores con parámetros, estructura de nodos y subgrafo reutilizable
- Especificación de pase de renderizado personalizado por canalización, con material, evento de pase y textura de destino
- Especificación de sombreador optimizado en código de alto nivel compatible con la canalización universal
- Lista de auditoría de complejidad de sombreador: muestras de textura, instrucciones, estado de renderizado, subgrafos y variante móvil
- Reglas de arquitectura de grafos y de canalización: qué interfaz corresponde a cada canalización y qué nunca debe mezclarse
- Plan de perfilado y entrega con documentación de parámetros y archivo de la fuente

## Listo cuando

- Todos los sombreadores pasan los presupuestos de plataforma sin excepciones sin aprobación documentada
- Cada grafo usa subgrafos para la lógica repetida, sin racimos de nodos duplicados
- Todos los parámetros expuestos tienen descripción en el panel de propiedades
- Existen variantes de reserva para móvil en todos los sombreadores de versiones para móvil
- La fuente del sombreador está bajo control de versiones junto a los recursos
- El sombreador se perfila en el depurador de fotogramas y el perfilador de GPU antes del envío

## Reparto

- La skill diseña y especifica sombreadores de Unity en texto, con grafos, especificaciones y auditorías
- Quien decide es la persona responsable del proyecto, que aprueba el objetivo visual, la plataforma y cada presupuesto
- No modifica proyectos ni archivos por sí misma; solo entrega diseño y especificación
- El código de los sombreadores es un entregable aparte: requiere el sí de Argenis y revisión de seguridad antes de usarse

Aprobación por riesgo: BAJO

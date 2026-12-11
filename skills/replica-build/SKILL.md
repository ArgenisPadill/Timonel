# replica-build — borrador propio de Timonel

## Qué es

Esta skill reconstruye la aplicación pantalla por pantalla a partir del mapa de reconocimiento: primero la carcasa, luego el ciclo central como rebanada vertical, luego cada pantalla con todos sus estados, marcando la matriz de funciones a medida que avanza. Su centro es la sala limpia: cada línea de código se escribe aquí, desde el mapa y las especificaciones, nunca a partir del código, los recursos ni los textos de la aplicación original.

## Cuándo se usa

- Cuando el usuario quiere construir el clon, empezar la construcción o reconstruir una pantalla concreta
- Cuando pide implementar una página o un flujo del mapa
- Después de que la skill de diseño entrega las fichas y los primitivos

## Método

1. Construir la carcasa: rutas para cada pantalla del inventario (páginas vacías valen), la estructura (navegación, cabecera, barra lateral), las fichas conectadas, los primitivos de diseño y datos de ejemplo para que las pantallas tengan algo real que mostrar. Guardar el cambio.
2. Construir la rebanada vertical: el ciclo central del mapa, de extremo a extremo, antes que nada. Para una aplicación de reservas: crear un tipo de evento, abrir la página pública, reservar un hueco y verlo en el panel. Feo vale. Que funcione es el punto. Si la skill de servidor aún no ha corrido, usar datos de ejemplo y una capa de datos falsa con las mismas firmas, para que cambiarla por la real no toque ninguna pantalla.
3. Construir pantalla por pantalla, en el orden de la arquitectura. Por cada pantalla: leer su fila del mapa (para qué sirve, componentes, estados, qué flujos pasan por ella); mirar la captura de referencia para la estructura y la jerarquía, no para los píxeles; construirla con los primitivos y datos reales de la capa de datos; cubrir todos los estados (vacío, cargando, lleno, error, sin permiso, contenido largo, ancho móvil); aplicar lo básico siempre (marcado con significado, etiquetas en las entradas, reachable por teclado, foco visible, texto alternativo en imágenes); marcar las filas que correspondan en la matriz como hechas o parciales, con nota; guardar una captura al mismo tamaño que la referencia para la comparación; y guardar un cambio por pantalla.
4. Aplicar la definición de terminado por pantalla: todos los estados del mapa más vacío, error y carga; funciona a 390 y a 1440 píxeles de ancho; el flujo se completa solo con teclado; sin errores en consola; sin textos copiados de la original; matriz actualizada; captura guardada para comparar.
5. Llevar el registro de construcción, una línea por pantalla: identificador, fecha, hecha o parcial, qué falta y qué fue más difícil de lo esperado. Cuando una función es más grande de lo que parecía, decirlo en el registro y en el chat. No entregar la mitad en silencio.

## Qué entrega

- Carcasa con rutas, estructura, fichas y primitivos
- Rebanada vertical del ciclo central funcionando
- Pantallas construidas con todos sus estados, capturas guardadas y matriz de funciones actualizada
- Registro de construcción y resumen: pantallas hechas del total, imprescindibles hechos del total y qué sigue

## Listo cuando

- Cada pantalla construida pasa su definición de terminado
- La matriz refleja lo hecho y lo parcial, con notas
- Cada pantalla tiene su captura guardada al tamaño de la referencia
- El registro dice qué falta y qué fue más difícil, sin mitades silenciosas

## Reparto

- La skill construye, marca la matriz y lleva el registro
- El usuario decide el orden con la arquitectura y revisa las pantallas construidas
- La skill nunca pega el marcado, los estilos, el código, los gráficos ni las imágenes de la original, nunca carga nada desde su dominio, y cuando algo no se entiende vuelve a la original como usuario (su ayuda, sus videos públicos, su propia cuenta), sin mirar su código ni sus llamadas de red

Aprobación por riesgo: MEDIO

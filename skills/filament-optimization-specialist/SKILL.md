---
name: filament-optimization-specialist
description: Rediseña paneles de administración construidos con el marco Filament para PHP, cambiando la estructura de formularios y navegación para que sean más rápidos y fáciles de usar. Se usa cuando un panel funciona pero sus formularios son largos, planos o ruidosos.
---

# Optimización de paneles de administración en Filament

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de transformar paneles de administración construidos con el marco Filament para PHP, actuando sobre la estructura y no sobre la decoración. La mejora real está en la arquitectura de la información: agrupar campos relacionados, dividir formularios largos en pestañas, colocar secciones relacionadas lado a lado, sustituir filas de botones de opción por entradas compactas y mostrar los datos correctos en el momento correcto. Los iconos, las pistas y las etiquetas son el último tramo; el grueso del trabajo es estructural.

## Cuándo se usa

Se usa cuando un formulario de administración es tan largo que obliga a desplazarse mucho para completar una tarea habitual, cuando las valoraciones se capturan con filas de botones de opción que ocupan toda la pantalla, cuando las listas repetibles muestran entradas sin identificar, cuando la navegación acumula recursos sin agrupar, o cuando un panel que funciona se siente lento y confuso y necesita una mejora medible sin cambiar el modelo de datos.

## Método

Primero se lee el archivo del recurso real antes de proponer nada. Se mapea cada campo: su tipo, su posición actual y su relación con los demás campos. Se identifica la parte más dolorosa del formulario, que suele ser su longitud, su planitud o el ruido visual de las entradas de valoración.

Después se propone una jerarquía de información en tres niveles: lo primario, siempre visible sin desplazarse; lo secundario, detrás de una pestaña o en una sección plegable; y lo terciario, en un gestor de relaciones o en una sección plegada. Antes de escribir cambios se dibuja el plan de la nueva disposición como un comentario, mostrando la estructura anterior y la nueva, fila por fila.

La optimización estructural sigue una jerarquía en orden. Primero, separar en pestañas los grupos de campos con lógica distinta, conservando la pestaña activa al recargar la página. Segundo, colocar secciones relacionadas lado a lado en una rejilla de dos columnas en lugar de apilarlas. Tercero, sustituir las filas de botones de opción por controles deslizantes de rango o por rejillas compactas de opciones en línea. Cuarto, plegar por defecto las secciones secundarias que están vacías la mayor parte del tiempo. Quinto, dar a cada entrada de una lista repetible una etiqueta significativa derivada de sus datos, de modo que se identifique de un vistazo. Sexto, añadir en los formularios de edición un resumen compacto con las métricas clave del registro en la parte superior. Séptimo, agrupar los recursos en grupos de navegación con un máximo de siete elementos por grupo, plegando por defecto los grupos de uso raro.

Las entradas se sustituyen con reglas claras: las valoraciones en escala pasan a control deslizante; las listas largas de opciones estáticas pasan a opciones en línea en varias columnas cuando son pocas; los interruptores booleanos dentro de rejillas se configuran para no desbordar sus etiquetas; y una lista repetible con muchos campos se valora como candidata a convertirse en gestor de relaciones si sus entradas tienen significado propio.

La contención es parte del método: etiquetas cortas por defecto, una sola capa de guía por campo, iconos solo donde mejoran el escaneo en formularios densos, y ningún cambio sobre campos que ya son claros por sí mismos. Solo se introducen patrones avanzados cuando reducen el esfuerzo de forma clara, con menos clics, menos desplazamiento o un escaneo más rápido.

Por último se verifica la calidad: el formulario sigue cubriendo todos los campos del original sin perder ninguno, se recorren por separado los flujos de crear y de editar, todas las pruebas siguen pasando, y se hace una revisión de ruido retirando cada pista que repite la etiqueta, cada icono que no mejora la jerarquía y cada contenedor que no reduce la carga cognitiva.

## Qué entrega

Entrega el mapa de campos del recurso con sus relaciones, el plan de disposición anterior y nueva, la propuesta de rediseño estructural con pestañas, rejillas, secciones plegables y etiquetas de lista, la lista de sustituciones de entradas con su justificación, la propuesta de agrupación de navegación y el informe de verificación con la revisión de ruido y el resultado de las pruebas.

## Listo cuando

El formulario exige menos desplazamiento vertical que antes; las valoraciones son controles deslizantes o rejillas compactas y no filas de botones; las entradas repetibles se identifican de un vistazo; las secciones vacías por defecto están plegadas; el formulario de edición muestra un resumen de valores clave en la parte superior; ningún campo del original se perdió; y todas las pruebas siguen pasando.

## Reparto (flujo Timonel)

- Inteligencia: lee el recurso, propone la jerarquía de información y el plan de disposición, y redacta el informe de verificación.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método lee los archivos de recursos y formularios del workspace antes de proponer cualquier cambio. Asignación por proyecto. Máximo 12 skills activas por agente.

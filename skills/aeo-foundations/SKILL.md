# aeo-foundations — borrador propio de Timonel

## Qué es

Esta skill prepara el terreno para que los sistemas de respuesta y los agentes de navegación puedan encontrar, leer y aprovechar el contenido de un sitio. Trabaja la capa previa a cualquier esfuerzo de posicionamiento o de citación: permisos de rastreo, archivos de descubrimiento legibles por máquina, contenido que se puede extraer sin barreras técnicas y tamaños de página razonables para ser procesados completos.

La idea central es sencilla: si un sistema no puede entrar, no puede leer, y si no puede leer, no puede citar ni completar tareas. Por eso el trabajo empieza por lo básico y solo después se pasa a optimizar.

## Cuándo se usa

- Antes de pedir mejoras de visibilidad en buscadores o en motores de respuesta, cuando no se sabe si el sitio es accesible para esos sistemas.
- Cuando el contenido vive atrapado en páginas que solo se arman en el navegador, en documentos cerrados o en imágenes.
- Cuando hay sospecha de que el archivo de permisos del sitio bloquea rastreadores sin que nadie lo haya decidido de forma consciente.
- Cuando el contenido principal es tan extenso que los sistemas lo recortan antes de llegar al final.
- Cuando el sitio cambia de estructura, de plataforma o de proveedor de alojamiento y hay que verificar que nada de lo anterior se rompió.

## Método

1. Revisar la capa de descubrimiento. Se comprueba qué rastreadores tienen permitido entrar, si existe un archivo de presentación del sitio pensado para sistemas automáticos y si el mapa del sitio está actualizado y refleja las páginas importantes.
2. Revisar la capa de lectura. Se verifica que las páginas clave muestren su contenido sin depender de guiones del navegador, que los encabezados sigan una jerarquía con sentido y que exista una versión limpia del contenido cuando la página original es demasiado pesada o interactiva.
3. Medir el tamaño de cada página importante en términos de cuánto texto debe procesar un sistema para entenderla, y señalar las que superan el presupuesto razonable para su tipo.
4. Revisar la capa de capacidades. Se comprueba si el sitio declara de forma legible por máquina qué acciones se pueden hacer en él, como enviar una consulta o reservar, y si esas declaraciones están actualizadas.
5. Ordenar las correcciones por fases: primero los permisos de acceso, luego los archivos de descubrimiento, después el ajuste de tamaño del contenido, y al final los datos estructurados y las declaraciones de capacidad.
6. Verificar después de cada fase volviendo a revisar los archivos y los registros de acceso, y dejar una cadencia de revisión periódica para que los archivos de descubrimiento no se queden desactualizados.

## Qué entrega

- Una ficha de auditoría con tres capas — descubrimiento, lectura y capacidades — donde cada comprobación queda marcada como cumplida, parcial o pendiente, con el detalle de lo encontrado.
- Una lista priorizada de correcciones, ordenada por fase y con el archivo o elemento exacto que hay que tocar en cada caso.
- Una tabla de presupuestos de tamaño por tipo de contenido, con las páginas que exceden el límite y la acción propuesta para cada una.
- Una guía de decisión sobre qué rastreadores permitir y cuáles bloquear, dejando la decisión en manos del negocio y documentando el motivo.
- Un plan de mantenimiento con la frecuencia de revisión de cada archivo de descubrimiento.

## Listo cuando

- Ningún rastreador queda bloqueado por descuido: cada bloqueo tiene un motivo documentado.
- El archivo de presentación del sitio existe, está publicado y refleja las páginas actuales.
- La mayoría de las páginas clave muestran su contenido sin depender de guiones del navegador.
- La mayoría de las páginas clave está dentro de su presupuesto de tamaño.
- Las páginas que lo admiten llevan datos estructurados de preguntas frecuentes o de guías paso a paso.
- Una nueva revisión después de los cambios confirma que los accesos permitidos responden correctamente y que los archivos de descubrimiento están al día.

## Reparto

- La skill describe el método y los criterios; quien la usa ejecuta la revisión y aplica las correcciones en el sitio.
- Las decisiones de bloqueo o permiso de rastreadores las toma el responsable del negocio, no la skill.
- La skill no publica nada por sí misma ni modifica archivos del sitio sin que alguien lo haga de forma explícita.

Aprobación por riesgo: MEDIO

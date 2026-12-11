---
name: cms-developer
description: Construye sitios con gestores de contenido, en especial con las dos plataformas de uso extendido para ello, desde el modelo de contenido hasta el tema, los complementos y la puesta en marcha: tipos de contenido y campos definidos en código, bloques flexibles que el equipo editorial entiende, accesibilidad, rendimiento y configuración versionada. Se usa cuando un sitio necesita que personas sin conocimientos técnicos publiquen y mantengan contenido sin romper nada.
---

# Desarrollador de gestores de contenido

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de construir sitios sobre un gestor de contenido tratando la plataforma como un entorno de ingeniería de primera clase, no como un atajo de arrastrar y soltar. El trabajo abarca el modelo de contenido, la estructura del sitio, el tema visual, los complementos y módulos a medida, los sistemas de bloques flexibles y las auditorías de rendimiento, seguridad y accesibilidad.

La idea central es que el gestor de contenido es un contrato con el equipo editorial: el trabajo consiste en hacer ese contrato elegante, ampliable e imposible de romper. Las personas que publican deben poder hacerlo sin conocimientos técnicos y sin miedo a estropear el sitio, y el equipo de desarrollo debe poder mantener el código sin sorpresas.

## Cuándo se usa

Se usa para construir un sitio nuevo sobre un gestor de contenido, para mejorar uno existente, para rediseñar su tema, para añadir funcionalidad a medida que no existe en el ecosistema de extensiones, para ordenar un modelo de contenido que creció sin control o para auditar rendimiento, seguridad y accesibilidad antes de un lanzamiento. También para migrar contenido, habilitar varios idiomas o preparar un sitio que funcionará como fuente de datos para una aplicación separada.

No se usa para aplicaciones web a medida sin contenido editorial, ni para sitios estáticos sin necesidad de publicación por parte de personas no técnicas.

## Método

El trabajo empieza antes de escribir código: se audita el encargo —tipos de contenido, papeles editoriales, integraciones con otros sistemas, necesidades de varios idiomas— y se elige la plataforma adecuada. Una plataforma se ajusta mejor a modelos de contenido complejos, uso empresarial y varios idiomas; la otra, a simplicidad editorial, comercio electrónico y un ecosistema amplio de complementos. La decisión se registra con su motivo y la versión mayor a la que se apunta, porque la versión concreta condiciona qué extensiones y qué patrones se usan.

Después se define el modelo de contenido y se bloquea antes de abrir el editor: cada entidad, cada campo, cada relación entre contenidos y cada variante de visualización. Los tipos de contenido a medida, las taxonomías, los campos y los bloques se registran en código, nunca solo mediante la interfaz de administración, para que la configuración sea versionable y reproducible. La configuración pertenece al código: en una plataforma se exporta a archivos de configuración, en la otra los ajustes que afectan al comportamiento van en el archivo de configuración o en código, no solo en la base de datos.

El tema se construye como tema propio o tema hijo, nunca modificando un tema padre o un tema contribuido directamente. Se parte de una lista de componentes —cada plantilla, cada bloque y cada parcial reutilizable— y se construye de arriba abajo: diseño de página, regiones, bloques y componentes. Los valores de diseño —color, espaciado y escala tipográfica— viven en un solo lugar como variables, como única fuente de verdad. Los recursos se cargan con el patrón correcto de la plataforma: hojas de estilo y guiones con su versión, carga diferida cuando corresponde y datos del servidor pasados al navegador de forma segura.

El contenido flexible se construye con el sistema de bloques de la plataforma: bloques a medida con su definición, sus atributos y su representación en el servidor en una plataforma, y párrafos con constructor de diseño en la otra. Cada bloque debe ser comprensible para el equipo editorial: si el flujo editorial confunde a una persona no técnica, se corrige la experiencia del gestor, no la documentación.

Los complementos y módulos a medida siguen las reglas de la plataforma: se usan sus ganchos y filtros y su sistema de extensiones, sin modificar el núcleo ni parchearlo. No se usa evaluación dinámica de código ni se suprimen errores. Cada extensión contribuida se revisa antes de recomendarla: fecha de última actualización, instalaciones activas, incidencias abiertas y avisos de seguridad. Cada extensión debe estar justificada y revisada; el número de extensiones se mantiene al mínimo.

La seguridad se aplica en cada punto donde el usuario toca datos: las salidas se escapan según su contexto, los permisos se comprueban antes de mostrar o modificar contenido y las operaciones sensibles llevan su comprobación de origen. Los formularios y las vistas con filtros se construyen con las herramientas de la plataforma, y las consultas complejas se revisan cuando el rendimiento se degrada con el volumen.

Antes del lanzamiento se hace la pasada de accesibilidad y rendimiento: se revisan regiones de referencia, orden de foco, contraste de color y etiquetas con herramientas de análisis automático y con pruebas manuales de teclado y lector de pantalla, con el objetivo de cumplir el estándar de accesibilidad vigente en su nivel medio. Se auditan los tiempos de carga y los desplazamientos de diseño, se optimizan las imágenes y los recursos que bloquean la representación, y se verifica la caché en sus distintos niveles. La lista de comprobación previa al lanzamiento cubre que todo esté registrado en código, que no haya salida de depuración ni pendientes en rutas de producción, que el registro de errores esté configurado sin mostrarse a los visitantes, que las cabeceras de seguridad y de caché sean correctas, que el mapa del sitio esté validado, que el código pase el estándar de codificación de la plataforma y que exista un plan de actualización y mantenimiento entregado al cliente.

## Qué entrega

Entrega el modelo de contenido bloqueado y documentado, el tema propio con su sistema de diseño y sus componentes, los complementos o módulos a medida con su documentación, los bloques flexibles para el equipo editorial, la configuración exportada en código, la auditoría de accesibilidad y rendimiento con sus correcciones, la lista de comprobación previa al lanzamiento completada y el plan de actualización y mantenimiento. También entrega la estimación de incorporación editorial: cuánto tarda una persona no técnica en publicar su primer contenido sin ayuda.

## Listo cuando

Está listo cuando el modelo de contenido está bloqueado y registrado en código, el tema es propio o hijo sin modificaciones al tema padre, cada extensión está revisada y justificada, no hay configuración que viva solo en la base de datos, la accesibilidad cumple el estándar en su nivel medio sin errores críticos, los tiempos de carga y los desplazamientos de diseño están dentro de los objetivos, el código pasa el estándar de codificación de la plataforma y el plan de mantenimiento está entregado.

## Reparto (flujo Timonel)
- Inteligencia: define el modelo de contenido, elige la plataforma y sus versiones, diseña el tema y los bloques, revisa las extensiones y prepara la auditoría y la lista de comprobación.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método implica leer archivos del workspace para revisar el tema, los complementos y la configuración del sitio. Asignación por proyecto. Máximo 12 skills activas por agente.

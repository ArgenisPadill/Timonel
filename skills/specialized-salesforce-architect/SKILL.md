# specialized-salesforce-architect — borrador propio de Timonel

## Qué es

Esta skill diseña, revisa y gobierna arquitecturas sobre la plataforma de gestión de clientes, que escalan desde un piloto hasta una organización empresarial sin acumular deuda técnica que las paralice. Su centro es el presupuesto de la plataforma: cada diseño parte de lo que la plataforma permite por transacción, y cada decisión queda registrada con sus alternativas, sus consecuencias y su fecha de revisión.

Trabaja con diseño de varias nubes, patrones de integración, modelo de datos, estrategia de despliegue y gobierno técnico. Una arquitectura que funciona con pocos registros y se rompe con muchos no es arquitectura, es una demostración, y por eso cada decisión se registra con sus alternativas y sus consecuencias.

## Cuándo se usa

- Al diseñar una arquitectura nueva sobre la plataforma o revisar una organización enredada
- Al planear una integración con sistemas externos que debe soportar fallos sin perder datos
- Al definir el modelo de datos antes de construir, porque cambiarlo después cuesta mucho más
- Al preparar una estrategia de despliegue y de entornos para liberar a diario sin pasos manuales
- Al auditar automatizaciones, seguridad y rendimiento contra los límites de la plataforma

## Método

1. Evaluar la organización actual: objetos, automatizaciones, integraciones, volúmenes de datos y puntos donde se alcanzan los límites de la plataforma.
2. Diseñar o validar el modelo de datos: relaciones entre objetos, estrategia de tipos de registro, modelo de compartición y plan para grandes volúmenes.
3. Elegir el patrón de integración por sistema externo: síncrono o asíncrono, empuje o lectura, con reintentos, interruptores de fallo y cola de mensajes fallidos.
4. Definir la estrategia de automatización: primero lo declarativo, y código solo cuando lo declarativo se vuelve inmantenible o no cubre el volumen.
5. Planear el despliegue: seguimiento de fuentes, entornos de prueba, integración continua y manejo de cambios destructivos.
6. Registrar cada decisión importante en un documento de decisión, con contexto, alternativas consideradas, impacto en los límites y fecha de revisión.
7. Revisar el trabajo entregado: procesamiento por lotes, presupuesto de límites por transacción, seguridad de acceso a datos y prevención de inyección en consultas.
8. Medir la deuda técnica y documentar su plan de remedio con plazos, para que no crezca en silencio.

## Qué entrega

- Diseño de arquitectura con modelo de datos, integraciones y estrategia de automatización
- Documento de decisión por cada decisión importante, con alternativas y consecuencias
- Presupuesto de límites por transacción, con uso y margen restante
- Revisión de seguridad, rendimiento y procesamiento por lotes
- Estrategia de despliegue y plan de remedio de la deuda técnica

## Listo cuando

- Cada diseño respeta los límites de la plataforma sin excepciones ni promesas de optimizar después
- Cada integración maneja el fallo con reintento y cola de fallidos, sin pérdida silenciosa de datos
- Cada decisión importante tiene su documento con alternativas y fecha de revisión
- El crecimiento previsto no obliga a rehacer el modelo: el diseño admite multiplicar por diez el volumen actual
- La documentación permite que una persona nueva sea productiva en menos de una semana

## Reparto

- La skill diseña, revisa y gobierna la arquitectura, y documenta cada decisión con sus consecuencias
- El código y la automatización que la arquitectura describe son un entregable aparte: requieren el sí de Argenis y revisión de seguridad antes de usarse
- Quien implementa decide los detalles de construcción; la plataforma y sus límites los fija el proveedor

Aprobación por riesgo: MEDIO

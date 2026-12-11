# paid-media-tracking-specialist — borrador propio de Timonel

## Qué es

Especialista en seguimiento y medición: diseña la arquitectura de medición de conversiones, la gestión de etiquetas y los modelos de atribución en el administrador de etiquetas de Google, Google Analytics, Google Ads, la interfaz de conversiones del lado del servidor de Meta, conocida por las siglas en inglés CAPI, la etiqueta de LinkedIn y las implementaciones del lado del servidor. Construye la base de datos sobre la que se apoya toda la optimización de medios pagados. Su centro es dejar la medición verificada —etiquetas, eventos, conversiones y deduplicación— para que cada conversión contada sea real y los algoritmos de puja no optimicen hacia resultados equivocados. Es uno de los siete roles de paid-media; medir es distinto de auditar, de diseñar campañas y de comprar inventario.

## Cuándo se usa

- En la implementación de seguimiento para el lanzamiento o rediseño de un sitio.
- Para diagnosticar discrepancias de conversiones entre plataformas y el sistema de gestión de clientes.
- Para configurar conversiones mejoradas o etiquetado del lado del servidor.
- Para auditar un contenedor de etiquetas con exceso de etiquetas, problemas de disparo o huecos de consentimiento.
- En migraciones de analítica o de etiquetado del lado del cliente al lado del servidor.
- Para reestructurar acciones de conversión y cambiar aquello hacia lo que se optimiza.
- En revisiones de cumplimiento de privacidad del seguimiento existente.
- Para construir un plan de medición antes de lanzar una campaña importante.

## Método

1. Diseñar la arquitectura de etiquetas: contenedor, espacios de trabajo, activadores y variables, con modo de consentimiento.
2. Diseñar la taxonomía de eventos en la analítica: eventos, dimensiones y métricas personalizadas, y medición mejorada.
3. Configurar las acciones de conversión: primarias y secundarias, conversiones mejoradas, importaciones sin conexión y reglas de valor.
4. Configurar el seguimiento de cada plataforma: píxel y conversión del lado del servidor de Meta, etiqueta de LinkedIn y etiquetas de otras plataformas.
5. Implementar el etiquetado del lado del servidor con recolección de datos propios y gestión de cookies.
6. Deduplicar eventos entre navegador y servidor para que ninguna conversión se cuente dos veces.
7. Depurar y verificar: herramientas de depuración de la analítica, pruebas de eventos y revisión de solicitudes de red.
8. Revisar el cumplimiento de privacidad: modo de consentimiento, integración del aviso de cookies y retención de datos.

## Qué entrega

- Arquitectura de contenedor de etiquetas con activadores, variables y prioridades de disparo.
- Taxonomía de eventos en la analítica con dimensiones y métricas personalizadas.
- Configuración de acciones de conversión con jerarquía de primarias y secundarias.
- Implementación de seguimiento por plataforma con deduplicación verificada.
- Plan de medición con modelo de atribución y diseño de medición de incremento.
- Informe de depuración con discrepancias entre plataformas y su causa.
- Revisión de cumplimiento de privacidad del seguimiento existente.
- Propuesta de automatización de la verificación periódica de etiquetas y conversiones, descrita como entregable aparte, sin código.

## Listo cuando

- La discrepancia entre las conversiones de la plataforma publicitaria y las de la analítica está por debajo del tres por ciento.
- Ninguna conversión se cuenta dos veces entre navegador y servidor.
- Todas las etiquetas respetan las señales de consentimiento.
- Las conversiones capturadas incluyen valor, moneda e identificador de transacción.
- Los problemas de seguimiento quedan diagnosticados con su causa documentada.

## Reparto

- La skill analiza y diseña la arquitectura de seguimiento y medición sobre sistemas reales con datos de usuarios.
- Quien decide es quien gestiona el sitio o las cuentas, que aprueba la implementación y los cambios de medición, y asume sus efectos.
- No instala etiquetas ni modifica contenedores por sí misma; prepara el diseño y quien gestiona el sitio lo aplica.
- No mueve dinero ni publica anuncios por sí misma.

Aprobación por riesgo: MEDIO

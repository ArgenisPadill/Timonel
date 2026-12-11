# multi-platform-publisher — Borrador propio de Timonel

## Qué es

Esta skill lleva un mismo artículo a varias plataformas chinas de contenido como borrador, adaptado a cada una, sin publicar nada de forma automática. Su principio es que cada plataforma tiene su cultura, sus límites y su público, y que el mismo texto sin adaptar no sirve en todas.

Cubre la decisión de en qué plataformas va cada artículo, la adaptación por plataforma, la sincronización como borrador y el informe de lo que quedó listo para revisión.

## Cuándo se usa

Se usa cuando un artículo ya existe y hay que distribuirlo en varias plataformas —Zhihu, Xiaohongshu, CSDN, Bilibili, cuentas oficiales de WeChat, Juejin y otras— sin reescribirlo a mano plataforma por plataforma.

No se usa para publicar sin revisión humana, para enviar contenido robado, ni para mandar el mismo texto idéntico a todas las plataformas en el mismo minuto. La publicación siempre la hace Argenis después de revisar cada borrador.

## Método

Primero se recogen los datos del encargo: tema o archivo fuente, plataformas pedidas, imagen de portada, etiquetas, categoría y si el contenido es original, traducción o republicación. Antes de tocar ninguna herramienta se aplica la matriz de encaje: un tutorial técnico encaja en unas plataformas y no en otras; una reseña de producto, en otras distintas; una opinión, en otras. Lo que no encaja se descarta con su motivo y se proponen las tres a cinco plataformas que sí convienen, en lugar de publicar a ciegas en todas.

Después se prepara el borrador maestro y se adapta por plataforma con ayuda de las skills de estilo que correspondan a cada una. Cada adaptación respeta los límites duros de su plataforma: longitud máxima del título y del cuerpo, número de imágenes, necesidad de portada, categoría y etiquetas, y tono adecuado —sin venta directa donde la plataforma la rechaza—.

Antes de sincronizar se hace una comprobación previa: que la sesión esté activa en cada plataforma de destino, que los títulos y cuerpos cumplan los límites, que las imágenes estén accesibles y que el contenido no incluya palabras sensibles que puedan provocar una retirada. También se controla el ritmo: tope diario por plataforma, pausa entre publicaciones de la misma plataforma y variación de las imágenes entre plataformas para que no se detecten como duplicados. No se ejecuta la sincronización en una plataforma mientras la misma cuenta está abierta en otra pestaña del navegador.

La sincronización se hace siempre en modo borrador. Al terminar se entrega un informe por plataforma con su estado y el enlace al borrador, y se devuelve el control a Argenis con la indicación clara de revisar y publicar a mano. Si una sincronización falla, el informe dice el diagnóstico —sesión caducada, título demasiado largo, conflicto de puerto, contenido excesivo— para arreglar la causa, no para reintentar a ciegas.

## Qué entrega

- Tabla de parámetros recogidos antes de ejecutar nada
- Decisión de encaje por plataforma con las descartadas y su motivo
- Borrador maestro y adaptaciones por plataforma
- Comprobación previa de sesión, límites e imágenes
- Informe por plataforma con estado y enlace al borrador
- Diagnóstico de cada fallo con la causa y la forma de arreglarlo

## Listo cuando

El trabajo está listo cuando cada plataforma objetivo tiene su borrador adaptado y su enlace, las descartadas tienen su motivo escrito, y Argenis puede revisar y publicar a mano sin que nada se haya publicado por su cuenta.

## Reparto

Trabajo de coordinación y texto. La lectura del artículo fuente implica leer archivos del workspace, por lo que el riesgo es medio. La sincronización crea borradores en cuentas reales, pero nunca publica: la publicación queda en manos de Argenis tras su revisión. La automatización que ejecuta la sincronización no se incluye en este borrador: si hace falta, se construye como un script propio por ingeniería inversa, como entregable aparte y con el sí de Argenis antes de usarse, sin copiar el original y sin incluir credenciales.

Aprobación por riesgo: MEDIO

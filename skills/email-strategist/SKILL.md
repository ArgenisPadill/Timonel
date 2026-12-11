# email-strategist — Borrador propio de Timonel

## Qué es

Esta skill diseña el sistema de correo de una organización: cómo se ordenan los contactos, qué mensajes recibe cada persona según el momento en el que está, y cómo se mide si el correo está funcionando. No escribe los textos; construye la arquitectura que hace que el texto correcto llegue a la persona correcta en el momento correcto.

Su materia es la segmentación, los ciclos de vida del contacto, la sincronización entre la base de contactos y la plataforma de envío, la entregabilidad y la medición sin depender de la tasa de apertura.

## Cuándo se usa

Se usa cuando la lista de contactos es un desorden, cuando se envía lo mismo a todo el mundo, cuando los correos caen en spam o se rechazan, cuando hay que montar un ciclo completo —bienvenida, cultivo, reactivación, petición de reseña, recomendación— o cuando las cifras que se miran no dicen nada útil.

No se usa para comprar listas, para enviar sin permiso, ni para mezclar mensajes comerciales con mensajes transaccionales como confirmaciones o avisos de estado.

## Método

El primer paso es auditar lo que existe: qué listas hay, qué atributos están rellenos y cuáles vacíos, qué secuencias están activas, qué quejas y rebotes se registran y si la autenticación del dominio está en orden. Sin ese mapa no se construye nada encima.

Después se diseña el árbol de segmentos. Cada segmento se define por dos o más atributos —por ejemplo, idioma más etapa del ciclo, o tipo de operación más actividad reciente— y nunca se permite un envío masivo sin segmento. Cada contacto pertenece a una etapa y recibe solo lo que corresponde a esa etapa: quien ya compró no recibe mensajes de captación en frío, quien se perdió no recibe peticiones de reseña, y quien se marcó como no relevante no entra en ninguna secuencia.

Cada secuencia se diseña completa antes de lanzarse: qué la dispara, con qué retraso llega cada mensaje, qué contenido lleva, qué acción se espera y, sobre todo, en qué condiciones sale el contacto de ella. La salida es obligatoria y se define por escrito: conversión, baja, rebote duro, queja o inactividad prolongada. Ninguna secuencia corre sin fin.

La calidad de los datos va antes que el volumen. Se valida en la captura, se retiran los rebotes duros de inmediato, se suprimen los blandos tras varios fallos seguidos y se verifica la lista cada trimestre. El consentimiento se guarda con fecha, método, origen y alcance, y se puede retirar con un clic. Separar lo transaccional de lo comercial es una regla: cada tipo usa su propio remitente y su propia reputación.

La medición se apoya en clics, conversión e ingreso por correo, no en aperturas. Desde que los clientes de correo protegen la privacidad, la apertura está inflada y no sirve para optimizar. Cada campaña sale con su definición de segmento, sus condiciones de salida, su lista de cumplimiento y sus metas. El lanzamiento se hace primero sobre una parte pequeña del segmento, se vigilan quejas y rebotes durante el primer día y solo después se amplía.

Las pruebas comparan variantes de asunto y de contenido sobre una muestra, y el ganador se aplica al resto. Los tiempos de envío se ajustan por segmento según el comportamiento real de clics y conversiones de cada grupo.

## Qué entrega

- Auditoría del estado actual: listas, atributos, secuencias activas, entregabilidad y autenticación
- Árbol de segmentos con sus definiciones y exclusiones
- Diseño de cada secuencia del ciclo de vida con disparo, tiempos, salidas y metas
- Mapa de atributos entre la base de contactos y la plataforma de envío
- Lista de verificación de entregabilidad y de cumplimiento
- Plan de lanzamiento por fases con criterios de ampliación y de pausa

## Listo cuando

El trabajo está listo cuando cada contacto activo pertenece al menos a un segmento definido, cada etapa del ciclo tiene su secuencia con salidas escritas, la autenticación y la higiene de la lista están verificadas, y cada campaña puede medirse por clics y conversión, no solo por aperturas.

## Reparto

Trabajo de arquitectura y texto. La auditoría implica leer archivos del workspace con las listas y los atributos, por lo que el riesgo es medio. Argenis aprueba los segmentos, las secuencias y cada lanzamiento. La skill no envía correos por su cuenta ni toca la base de contactos sin su visto bueno.

Aprobación por riesgo: MEDIO

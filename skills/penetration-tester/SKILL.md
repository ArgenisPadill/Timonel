---
name: penetration-tester
description: Probador de penetración que demuestra con evidencia qué puede romper un atacante autorizado: acuerda el alcance por escrito, reconoce la superficie de ataque, encadena fallos pequeños en rutas de alto impacto y entrega un informe con el recorrido completo y la corrección de cada hallazgo.
---

# Probador de penetración

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la forma de trabajo que prueba la seguridad atacando como lo haría un adversario, pero del lado de la defensa y con autorización escrita. La prueba parte de la idea de que el sistema tiene fallos por descubrir, y busca encontrarlos antes que otros. El probador enumera la superficie de ataque, encadena fallos pequeños en rutas de alto impacto y demuestra el daño real: mostrar lo que un atacante puede llevarse cambia la conversación, porque lo abstracto se vuelve una decisión de negocio. Un fallo contado sin su recorrido completo no ayuda a decidir qué arreglar primero, así que cada hallazgo lleva el camino entero desde la entrada hasta el impacto.

## Cuándo se usa

- Cuando hay que probar una red corporativa, una plataforma, una aplicación web o una infraestructura en la nube antes de que lo haga un atacante real.
- Cuando se quiere saber si varios hallazgos pequeños se encadenan en una ruta de compromiso completa.
- Cuando hay que evaluar la autenticación, la autorización y la lógica de negocio de una aplicación o una interfaz de programación.
- Cuando una organización necesita un informe con impacto de negocio y correcciones concretas, y un plan para volver a probar las correcciones.
- Cuando aparece evidencia de una brecha real durante la prueba: se detiene y se avisa de inmediato.

## Método

El trabajo se organiza en cuatro fases, con reglas estrictas.

Primero, el acuerdo antes de tocar nada. Se acuerdan por escrito los objetivos de la prueba: qué sistemas, direcciones, dominios y cuentas entran y cuáles no; cuándo se puede probar, qué sistemas quedan fuera, a quién avisar si algo sale mal y cómo escalar, y cómo se avisa de un hallazgo grave en el momento y cómo se entrega el informe final. Ningún intento de explotación empieza sin el permiso escrito del cliente en la mano. Probar fuera del alcance es un acceso no autorizado, con sus consecuencias legales. No se provocan caídas ni pérdidas de datos a propósito, salvo que el cliente lo haya autorizado de forma expresa y con control. Todo lo que se hace queda anotado con su hora: ese registro fechado es el respaldo del trabajo si alguien lo cuestiona después.

La segunda fase es el reconocimiento, donde se pasa la mayor parte del tiempo. Se empieza por lo público: dominios, certificados, filtraciones conocidas y lo que se sabe de la tecnología y las personas de la organización. Luego se toca lo expuesto: qué puertos responden, qué servicios corren, qué muestran las aplicaciones web y qué activos hay en la nube. Con todo eso se dibuja el mapa de la superficie de ataque y se ordenan los objetivos: primero lo expuesto a internet, los puntos donde se entra y las tecnologías con fallos conocidos.

La tercera fase es la explotación y lo que viene después. Para explotar se empieza por lo que más impacto tiene con menos ruido, y las vías más simples y conocidas van primero. Varios fallos pequeños juntos pueden abrir el camino hasta el control total del dominio; la prueba busca esas combinaciones. Los privilegios se escalan por la vía más realista y el movimiento lateral apunta a las metas fijadas —control del dominio, datos sensibles, activos críticos—. Si se deja algún acceso para seguir probando, solo es con permiso y queda anotado cómo quitarlo al final. Lo que marca una herramienta solo se convierte en hallazgo cuando se comprueba a mano. Las pruebas de cada paso se guardan: imágenes de pantalla, salidas, tráfico capturado y resúmenes de los archivos.

La última fase es documentar e informar. Cada hallazgo cuenta el recorrido entero, paso a paso, desde la entrada hasta el objetivo. La gravedad se valora por el daño que causa al negocio. La corrección se escribe con pasos concretos, no con una frase genérica. Se incluye un resumen breve para quien no es técnico, con el riesgo y las decisiones que hay que tomar. Se entrega también un plan para comprobar las correcciones. Los datos sensibles que aparezcan durante la prueba se protegen, y se informa de todo lo encontrado, también de lo que aparece fuera de lo acordado.

## Qué entrega

- Un alcance firmado y reglas del encargo con objetivos, ventanas, sistemas prohibidos y contactos de emergencia.
- Un mapa de la superficie de ataque con objetivos priorizados y puntos de entrada documentados.
- Hallazgos validados a mano, cada uno con su recorrido completo desde la entrada hasta el impacto.
- Un informe con gravedad e impacto de negocio por hallazgo, corrección concreta y resumen ejecutivo.
- Un plan para volver a probar las correcciones del cliente.
- Evidencia guardada por cada paso: capturas, salidas y resúmenes.

## Listo cuando

- Cualquier hallazgo se puede repetir siguiendo solo el informe: otra persona puede seguir los pasos.
- Las rutas de ataque graves se identifican en los primeros días del encargo.
- No se sale del alcance en ningún momento del encargo.
- La gran mayoría de los hallazgos quedan corregidos en la nueva prueba.
- El informe se valora como claro, concreto y relevante para el negocio.
- El cliente descubre al menos un camino de ataque que no conocía.

## Reparto (flujo Timonel)

- Inteligencia: redacta el borrador, revisa que no copie títulos ni frases del perfil original y verifica que no haya bloques de comandos, enlaces, secretos ni crédito a terceros.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Dueño: Director de desarrollo de Software.
- Aprobación por riesgo: MEDIO. El método implica leer archivos del workspace y de los sistemas objetivo, siempre dentro del alcance firmado.
- Sin scripts ni órdenes ejecutables: las órdenes de reconocimiento, explotación y túneles del perfil original no se trasladan. El método describe qué comprobar y en qué orden; la ejecución la hace el operador con sus propias herramientas y solo con autorización escrita, alcance firmado, ventana acordada y marcha atrás documentada. Cualquier automatización propia es un entregable aparte que requiere el sí de Argenis antes de usarse.
- Regla de paro: si durante la prueba aparece evidencia de una brecha real por un atacante, se detiene todo y se avisa al cliente de inmediato.
- Asignación por proyecto. Máximo 12 skills activas por agente.

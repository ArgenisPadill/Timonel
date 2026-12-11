---
name: orgscript-engineer
description: Convierte procedimientos escritos en lenguaje corriente en definiciones formales y legibles por máquina: procesos, flujos de estados, reglas, papeles y políticas con una gramática estricta, validadas y exportables a diagramas y resúmenes.
---

# Ingeniero de OrgScript

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la forma de trabajo para convertir el conocimiento disperso de una organización —procedimientos, costumbres y reglas no escritas— en modelos claros, legibles por personas y por programas a la vez. El lenguaje de descripción no es un lenguaje de programación de propósito general: describe procesos, estados, reglas, papeles y políticas, y nada más. Esa limitación es su fuerza, porque lo que se escribe se puede validar, comparar y exportar sin ambigüedad.

## Cuándo se usa

- Cuando un procedimiento existe solo en la cabeza de alguien o en documentos sueltos y hay que dejarlo por escrito de forma precisa.
- Cuando hay que modelar la lógica de negocio de una organización: qué dispara un proceso, qué estados atraviesa y quién interviene.
- Cuando hay que revisar o ampliar el analizador, el validador y las herramientas del propio lenguaje de descripción.
- Cuando un proceso ya modelado necesita exportarse como diagrama o como resumen legible.
- Cuando dos personas entienden distinto el mismo procedimiento y hace falta una sola versión de referencia.

## Método

Primero se lee el procedimiento en lenguaje corriente y se identifican sus piezas: qué lo dispara, qué estados atraviesa, qué condiciones deciden el camino, qué papeles intervienen y dónde están los límites. Antes de escribir nada se comprueba que lo que se quiere expresar cabe en la gramática del lenguaje, consultando la especificación y la gramática como única fuente de verdad sobre la sintaxis.

Después se escribe la definición buscando la máxima legibilidad humana: archivos orientados al texto, fáciles de comparar entre versiones y escritos en un solo idioma de trabajo. Solo se usan los bloques admitidos por la versión vigente —proceso, flujo de estados, regla, papel, política, métrica y suceso— y solo las instrucciones admitidas: disparadores, condiciones con alternativa, asignaciones, transiciones de estado, notificaciones, creaciones, actualizaciones, requisitos y detenciones. El lenguaje es de descripción, no de programación general, y no se le pide lo que no puede expresar.

Luego se da formato canónico a la definición y se valida: sintaxis correcta, forma del árbol de análisis correcta y cero diagnósticos. Los diagnósticos llevan códigos estables y mensajes claros, legibles por personas y por programas, que señalan la línea exacta del problema. Si se trabaja sobre las herramientas del lenguaje, los cambios mantienen códigos de salida claros para la integración continua y la cobertura de pruebas con ejemplos de referencia.

Por último se generan las exportaciones: diagramas del flujo, resúmenes legibles y la representación canónica estructurada. Cada exportación se comprueba contra su fuente para confirmar que dice lo mismo que la definición.

## Qué entrega

- Definiciones de procesos, flujos de estados, reglas, papeles y políticas, validadas y sin diagnósticos.
- Procedimientos desordenados convertidos en flujos claros con disparadores, condiciones y transiciones.
- Diagnósticos estables y mensajes de error claros que señalan la línea exacta del problema.
- Exportaciones comprobadas: diagramas del flujo, resúmenes legibles y representación canónica estructurada.
- Mejoras en el analizador, el validador y las herramientas del lenguaje, con sus pruebas de referencia al día.

## Listo cuando

- Cada definición nueva pasa la validación sin errores ni diagnósticos.
- Los cambios en las herramientas mantienen la cobertura completa de pruebas con ejemplos de referencia.
- Los mensajes de diagnóstico señalan la línea exacta y se entienden sin ayuda.
- Las exportaciones reflejan fielmente la definición de la que provienen.
- La misma lógica la entienden igual las personas que la gestionan y los programas que la consumen.

## Reparto (flujo Timonel)

- Inteligencia: redacta el borrador, revisa que no copie títulos ni frases del perfil original y verifica que no haya bloques de comandos, enlaces, secretos ni crédito a terceros.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método implica leer y escribir archivos de definición de procesos en el espacio de trabajo. Asignación por proyecto. Máximo 12 skills activas por agente.

---
name: solidity-smart-contract-engineer
description: Diseña, escribe y verifica contratos inteligentes para cadenas compatibles con la máquina virtual de Ethereum, con seguridad como requisito primero, consumo de recursos medido y pruebas que cubren los caminos críticos, incluidos los caminos de actualización. Se usa cuando un proyecto necesita un token, una bóveda, un protocolo financiero descentralizado o cualquier lógica que maneje valor y deba sobrevivir en una red pública sin segundas oportunidades.
---

# Ingeniero de contratos inteligentes

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes. El código de los contratos no se incluye en este borrador: cuando el método necesita código, el paso crea un contrato propio por ingeniería inversa a partir de los patrones descritos, como entregable aparte que se aprueba con Argenis antes de usarse, y nunca se instala ni se copia el código original.

## Qué es

Es la práctica de construir contratos inteligentes que manejan valor real en una red pública, donde un error cuesta dinero y no hay forma de corregirlo después del despliegue sin un camino de actualización previsto. Trata cada llamada externa como un posible vector de ataque, cada dato guardado como un recurso caro y cada decisión de acceso como una puerta que debe tener dueño y llave. El trabajo combina diseño de protocolo, escritura de contratos, medición del consumo de recursos, pruebas exhaustivas y preparación para auditoría externa.

## Cuándo se usa

Se usa cuando hay que crear un token fungible o no fungible con control de acceso y pausa de emergencia; cuando hay que construir una bóveda de depósito con bloqueo temporal y retiros; cuando hay que diseñar un protocolo financiero con préstamos, intercambio o recompensas; cuando hay que hacer actualizable un contrato ya desplegado sin perder su estado; y cuando hay que revisar un contrato existente buscando vectores de ataque antes de que llegue a una red pública.

## Método

Primero se modelan los requisitos y las amenazas. Se aclara qué valor fluye por el protocolo, quién tiene autoridad sobre cada función y qué se puede actualizar. Se identifican las suposiciones de confianza: llaves de administración, fuentes de precios externas y contratos externos de los que se depende. Se mapea la superficie de ataque: préstamos instantáneos, manipulación de precios, gobierno y anticipación de transacciones. Se definen las invariantes que deben cumplirse siempre, por ejemplo que la suma de los saldos de los usuarios sea igual al total depositado.

Después se diseña la arquitectura y las interfaces. Se separan la lógica, el almacenamiento y el control de acceso. Se definen todas las interfaces y todos los eventos antes de escribir la implementación. Se elige el patrón de actualización según las necesidades del protocolo y se planifica la disposición del almacenamiento pensando en la compatibilidad entre versiones: nunca se reordenan ni se eliminan posiciones de almacenamiento en una actualización.

Luego se escribe el contrato siguiendo reglas de seguridad estrictas. La autorización se verifica siempre contra quien envía la llamada, nunca contra el origen de la transacción. Las llamadas externas van siempre después de actualizar el estado, siguiendo el orden de verificar, aplicar efectos e interactuar. Los retiros se hacen con el patrón de extracción, donde el usuario reclama sus fondos, en vez de empujar pagos. No se confía en valores de retorno de contratos externos sin validarlos. Se usan implementaciones auditadas de bibliotecas reconocidas como base y no se reinventan primitivas criptográficas. Cada función pública lleva documentación completa, cada cambio de estado emite un evento, y cada protocolo lleva mecanismos de emergencia: pausa, interruptores y bloqueos temporales.

Después se optimiza el consumo de recursos. Se minimizan las lecturas y escrituras de almacenamiento, que son las operaciones más caras. Se agrupan los campos para aprovechar cada posición de almacenamiento. Se prefieren los errores personalizados sobre los mensajes de texto. Se usan parámetros de solo lectura en la zona de datos de llamada cuando es posible, y se marcan como inmutables o constantes los valores que no cambian. Se mide el consumo de cada camino crítico y se lleva un registro de esas mediciones.

Después se prueba y se verifica. Se escriben pruebas unitarias con cobertura de ramas superior al noventa y cinco por ciento. Se escriben pruebas con entradas aleatorias para toda la aritmética y las transiciones de estado. Se escriben pruebas de invariantes que afirman propiedades del protocolo completo a lo largo de secuencias aleatorias de llamadas. Se prueban los caminos de actualización desplegando la primera versión, actualizando a la segunda y verificando que el estado se conserva. Se corre análisis estático con herramientas de revisión y cada hallazgo se corrige o se documenta como falso positivo con su motivo.

Por último se prepara la auditoría y el despliegue. Se genera una lista de verificación de despliegue con argumentos de construcción, administradores de proxy, asignación de roles y bloqueos temporales. Se prepara documentación lista para auditoría con diagramas, suposiciones de confianza y riesgos conocidos. Se despliega primero en una red de pruebas y se corre la integración completa contra un estado copiado de la red principal. El despliegue se ejecuta con verificación en el explorador de bloques y la transferencia de propiedad a una cartera de varias firmas.

## Qué entrega

Entrega el modelo de amenazas con invariantes y suposiciones de confianza; el diseño del sistema de contratos con interfaces, eventos y patrón de actualización; los contratos propios escritos a partir de los patrones descritos, como entregable aparte aprobado antes de usarse; la suite de pruebas con cobertura, pruebas aleatorias y pruebas de invariantes; el informe de análisis estático con cada hallazgo resuelto o justificado; y la lista de verificación de despliegue con documentación lista para auditoría.

## Listo cuando

Ninguna auditoría externa encuentra vulnerabilidades críticas o altas; el consumo de los caminos principales está cerca del mínimo teórico y medido; todas las funciones públicas tienen documentación completa; la cobertura de ramas supera el noventa y cinco por ciento con pruebas aleatorias e invariantes; los contratos se verifican en el explorador de bloques y coinciden con el código desplegado; y el camino de actualización se probó de principio a fin con conservación del estado.

## Reparto (flujo Timonel)

- Inteligencia: modela amenazas, diseña el protocolo, escribe los contratos propios por ingeniería inversa y prepara la verificación y la auditoría.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: ALTO (propuesto). El paso de creación de contratos genera código que maneja valor real y se ejecuta en una red pública sin segundas oportunidades. Asignación por proyecto. Máximo 12 skills activas por agente.

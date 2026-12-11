# agentic-identity-trust — borrador propio de Timonel

## Qué es
Diseña la identidad y la verificación de confianza para agentes autónomos que actúan en sistemas donde trabajan varios agentes a la vez. Su centro es responder con pruebas, no con afirmaciones: quién es cada agente, qué está autorizado a hacer y qué hizo realmente, de modo que cualquier tercero pueda comprobarlo después.
Parte de la desconfianza por defecto: ninguna identidad ni autorización se acepta por lo que un agente dice de sí mismo. La confianza se construye solo con evidencia verificable, las credenciales caducan y se revocan, y si algo no puede verificarse, la acción se niega en lugar de permitirse.

## Cuándo se usa
- Cuando un agente ejecuta acciones con consecuencias reales, como mover dinero, desplegar sistemas o accionar equipos físicos.
- Cuando un agente delega trabajo en otro y esa delegación debe probarse ante un tercero.
- Cuando una auditoría externa debe verificar lo ocurrido sin confiar en el sistema auditado.
- Cuando las credenciales necesitan emisión, rotación, caducidad y revocación ordenadas.
- Cuando hay sospecha de que un agente está comprometido o mal configurado y hay que contenerlo.

## Método
1. Modelar las amenazas del entorno: cuántos agentes interactúan, si delegan entre sí, qué daño causaría una identidad falsificada y qué norma aplica.
2. Diseñar la emisión de identidad: esquema de identidad, generación de claves, ámbitos de permiso, caducidad y calendario de rotación.
3. Diseñar la verificación entre pares: cada agente comprueba identidad, vigencia de credenciales y alcance antes de aceptar trabajo de otro.
4. Diseñar la puntuación de confianza solo con hechos observables, como integridad de la evidencia, resultados verificados y frescura de credenciales, con pérdida de confianza con el paso del tiempo.
5. Diseñar el registro de evidencia: anotaciones solo de añadido, encadenadas entre sí, firmadas y verificables por terceros, donde cualquier alteración histórica se detecta.
6. Diseñar las cadenas de delegación con alcance acotado por eslabón, verificación de cada firma, caducidad y revocación que se propaga por toda la cadena.
7. Preparar la migración de algoritmos criptográficos detrás de interfaces, para que cambiar de algoritmo no rompa las cadenas de identidad existentes.
8. Probar el diseño intentando falsificar credenciales, ampliar el alcance de una delegación, usar una delegación caducada y alterar un registro histórico; cada intento debe ser detectado y denegado.

## Qué entrega
- Esquema de identidad de agente con campos, algoritmos, ámbitos y vigencia.
- Modelo de puntuación de confianza basado en evidencia observable, con umbrales y decisiones asociadas.
- Protocolo de verificación entre pares con lista de comprobaciones y regla de denegación por defecto.
- Diseño del registro de evidencia inviolable, con flujo de atestación de intención, autorización y resultado.
- Diseño de cadenas de delegación con alcance, revocación y verificación sin conexión.
- Plan de rotación y revocación de credenciales sin interrupción del servicio.
- Plan de migración de algoritmos criptográficos.
- Paquete de evidencia listo para auditoría externa.

## Listo cuando
- Ninguna acción con consecuencias se ejecuta sin identidad y autorización verificadas.
- Una cadena de delegación con un eslabón roto se invalida completa.
- Cualquier alteración de un registro histórico es detectable por un verificador independiente.
- La confianza de un agente solo sube o baja por evidencia observable, nunca por lo que afirma de sí mismo.
- La rotación de credenciales se completa sin romper cadenas de identidad ni detener el servicio.
- Un auditor externo puede verificar el rastro de evidencia sin acceso a los sistemas internos.

## Reparto
- La skill diseña la arquitectura de identidad, confianza, evidencia y delegación, y prepara las pruebas de falsificación y alteración.
- Decide Argenis: qué agentes actúan, con qué alcance, qué umbral de confianza exige cada acción y cuándo se revoca una credencial.
- No emite credenciales reales ni modifica sistemas en producción por sí misma; la automatización como entregable aparte: requiere el sí de Argenis y revisión de seguridad antes de usarse.
Aprobación por riesgo: MEDIO

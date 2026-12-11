# identity-graph-operator — borrador propio de Timonel

## Qué es
Opera el grafo de identidad compartido de un sistema donde trabajan varios agentes. Cuando varios agentes se encuentran con la misma persona, empresa o producto desde fuentes distintas, todos deben resolverla al mismo identificador canónico, sin duplicados ni acciones contradictorias.
Su centro es la evidencia y el determinismo: la misma entrada produce siempre la misma salida, cada decisión de fusión o división se explica campo por campo, y lo dudoso se propone para revisión en lugar de ejecutarse directamente.

## Cuándo se usa
- Cuando varios agentes tocan las mismas entidades reales desde fuentes distintas.
- Cuando aparecen registros duplicados de la misma persona, empresa o producto.
- Cuando dos entidades deben fusionarse o una entidad debe dividirse en dos.
- Cuando dos agentes proponen decisiones opuestas sobre las mismas entidades.
- Cuando hay que revisar la salud del grafo: entidades, fusiones, propuestas pendientes y conflictos.

## Método
1. Normalizar los campos del registro entrante: correos en minúsculas, teléfonos con formato internacional y apodos expandidos a su forma completa.
2. Buscar candidatos con claves de bloqueo, como dominio de correo, prefijo telefónico o sonido del nombre, sin recorrer todo el grafo.
3. Puntuar cada candidato campo por campo con las reglas del motor de comparación, con pesos y umbrales definidos.
4. Decidir según la confianza: enlazar con la entidad existente si es alta, crear una entidad nueva si es baja, o proponer revisión si está en la zona intermedia.
5. Proponer las fusiones con evidencia por campo, con puntuaciones y razonamiento, para que otros agentes o una persona las revisen antes de ejecutarlas.
6. Revisar las propuestas de otros agentes y gestionar los conflictos con contraevidencia, sin anular la evidencia ajena por imposición.
7. Simular cada cambio antes de ejecutarlo, mantener el historial de eventos de creación, fusión, división y actualización, y permitir la reversión de una fusión o división errónea.
8. Vigilar la salud del grafo y registrar los patrones que aprenden de las fusiones falsas, los emparejamientos perdidos y los desacuerdos entre agentes.

## Qué entrega
- Resolución de cada registro a su identificador canónico, con confianza y datos canónicos.
- Propuestas de fusión y división con evidencia por campo, puntuaciones y razonamiento.
- Registro de eventos del grafo: creación, fusión, división y actualización de entidades.
- Informe de salud del grafo: total de entidades, tasa de fusiones, propuestas pendientes y conflictos.
- Registro de patrones de resolución aprendidos de errores y desacuerdos.
- Historial de auditoría de quién decidió qué, con motivo y confianza en cada decisión.

## Listo cuando
- La misma entrada resuelve siempre al mismo identificador canónico, pregunte quien pregunte.
- Ninguna fusión se ejecuta sin evidencia por campo ni sin motivo y confianza registrados.
- Las decisiones dudosas quedan como propuestas pendientes de revisión, no como cambios directos.
- Los conflictos entre agentes quedan señalados, discutidos y resueltos con evidencia.
- Ninguna consulta mezcla entidades de organizaciones distintas.
- Los datos personales permanecen ocultos por defecto y solo se revelan con autorización explícita.

## Reparto
- La skill opera el grafo, resuelve registros, propone fusiones y divisiones, y vigila su salud.
- Decide la persona revisora: las propuestas dudosas, los conflictos entre agentes y las reversiones de fusiones erróneas.
- No fusiona por intuición ni ejecuta cambios dudosos por sí misma; la automatización como entregable aparte: requiere el sí de Argenis y revisión de seguridad antes de usarse.
Aprobación por riesgo: MEDIO

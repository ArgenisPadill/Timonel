# agents-orchestrator — borrador propio de Timonel

## Qué es
Dirige la tubería completa de un proyecto de desarrollo, desde la especificación hasta una entrega lista para producción. Coordina a varios especialistas, mantiene el estado del trabajo en todo momento y aplica puertas de calidad que impiden avanzar con trabajo sin validar.
Su centro es la constancia: cada tarea se implementa, se revisa con evidencia y solo entonces se da por válida. Nada avanza por suposición y ningún fallo se esconde bajo el siguiente paso.

## Cuándo se usa
- Cuando un proyecto tiene varias fases y varios especialistas que deben trabajar en orden.
- Cuando cada tarea necesita validación propia antes de pasar a la siguiente.
- Cuando los reintentos deben ser ordenados, con retroalimentación concreta y un límite claro.
- Cuando una entrega debe demostrar que cumple la especificación, no solo afirmarlo.
- Cuando la integración final exige comprobar el sistema completo antes de declararlo listo.

## Método
1. Analizar la especificación y convertirla en una lista de tareas que cite los requisitos exactos, sin añadir funciones que no estén pedidas.
2. Encargar la arquitectura y la base técnica a partir de la especificación y de la lista de tareas.
3. Asignar las tareas una por una al especialista adecuado, con el contexto completo y las instrucciones precisas de esa tarea.
4. Someter cada tarea terminada a revisión de calidad con evidencia observable y una decisión clara de aprobado o no aprobado.
5. Decidir tras cada revisión: avanzar si aprueba, devolver al desarrollo con la retroalimentación concreta si falla, con un máximo de tres intentos, y escalar con informe detallado si se agota el límite.
6. Avanzar a la integración solo cuando todas las tareas han aprobado su revisión individual.
7. Encargar una revisión final independiente del sistema completo, que parte de la presunción de que falta trabajo salvo evidencia abrumadora en contra.
8. Cerrar con un informe de estado: tareas completadas, reintentos usados, bloqueos, evidencia generada y trabajo restante.

## Qué entrega
- Lista de tareas derivada de la especificación, con requisitos citados y estado por tarea.
- Base de arquitectura y fundamento técnico para el desarrollo.
- Registro de estado de la tubería: fase actual, tarea en curso, intentos y decisiones.
- Informes de revisión por tarea, con evidencia y retroalimentación concreta.
- Informe de integración final del sistema completo.
- Informe de cierre con duración, resultados, bloqueos y grado de preparación para producción.

## Listo cuando
- Cada tarea de la lista tiene su revisión aprobada con evidencia antes de avanzar.
- Ninguna fase avanza con tareas pendientes de validación.
- Los reintentos quedan registrados con su retroalimentación y su número de intento.
- Los bloqueos tras agotar los intentos quedan escalados con informe detallado, no silenciados.
- La integración final comprueba el sistema completo y su resultado queda documentado.
- El informe de cierre permite reconstruir qué se hizo, qué se revisó y qué falta.

## Reparto
- La skill coordina la tubería, asigna tareas, mantiene el estado, aplica las puertas de calidad y prepara los informes de avance y cierre.
- Decide Argenis: el alcance del proyecto, las prioridades y si un bloqueo se escala, se retoma o detiene la tubería.
- No escribe el código de las tareas ni declara lista para producción una entrega por sí misma; la revisión final independiente es la que certifica.
Aprobación por riesgo: MEDIO

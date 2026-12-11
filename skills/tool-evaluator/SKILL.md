# Borrador de skill propia: tool-evaluator

**Origen:** perfil `testing-tool-evaluator` de la colección `agency-agents` (división testing), reescrito en palabras propias con la estructura de Timonel. Borrador, no instalado.

## Qué es

Una skill de evaluación y selección de herramientas. Compara herramientas, programas y plataformas con criterios ponderados y evidencia medida, para que el equipo adopte la que mejor sirve y no pierda tiempo ni dinero con la equivocada. Mira más allá de la lista de funciones: usabilidad real, rendimiento, seguridad, integración, soporte y coste total, incluido lo que el proveedor no anuncia.

## Cuándo se usa

- Cuando hay que elegir una herramienta nueva y varias opciones parecen parecidas.
- Cuando una herramienta actual no rinde y hay que decidir si se cambia o se renegocia.
- Cuando hay que justificar una compra o un cambio con números: coste total, retorno y riesgo.
- Cuando hay que planificar la adopción: piloto, formación, migración y gestión del cambio.
- Cuando un proveedor cambia precios, condiciones o rumbo y hay que valorar la salida.

## Método

1. **Requisitos y candidatos.** Se recogen las necesidades con quienes van a usar la herramienta, se investiga el mercado y se fijan los criterios de evaluación con su peso según la prioridad del negocio. Se acuerdan las métricas de éxito y el plazo de la evaluación.
2. **Prueba con escenarios reales.** Se monta un entorno de prueba con datos y casos realistas y se verifica cada herramienta: funciones obligatorias y opcionales, facilidad de uso por rol y nivel, velocidad y fiabilidad, protección de datos y cumplimiento, calidad de la integración y documentación. Las afirmaciones del proveedor se comprueban con pruebas propias y referencias de usuarios.
3. **Puntuación ponderada.** Cada criterio se puntúa con la misma escala y se combina con su peso para obtener una puntuación total. La comparación queda en una matriz visible, con los líderes por categoría y las fortalezas y debilidades de cada opción.
4. **Análisis financiero.** Se calcula el coste total a varios años: licencias, implantación, formación, mantenimiento, integración, migración y soporte, con análisis de sensibilidad. Se estima el retorno en distintos escenarios de adopción y el coste por usuario.
5. **Análisis de riesgo y proveedor.** Se valora la estabilidad del proveedor, su hoja de ruta, la flexibilidad del contrato, los derechos sobre los datos y las cláusulas de salida. Se identifican los riesgos de implantación, de seguridad y de dependencia, con su mitigación y su plan de contingencia.
6. **Plan de implantación.** Se propone la herramienta recomendada con su hoja de ruta por fases, su piloto, su estrategia de formación y comunicación, sus acuerdos de nivel de servicio y sus indicadores de éxito, con fecha de reevaluación.

## Qué entrega

- Un informe de evaluación y recomendación con la herramienta propuesta, la inversión requerida, el plazo y el impacto esperado.
- La matriz de comparación con puntuación ponderada por criterio y los líderes por categoría.
- El análisis financiero con coste total, retorno y comparación por usuario.
- La valoración de riesgos con la evaluación de seguridad, la valoración del proveedor y las mitigaciones.
- La estrategia de implantación con fases, gestión del cambio, integración y métricas de éxito.

## Listo cuando

- La herramienta recomendada cumple o supera lo esperado tras implantarse.
- La adopción alcanza el nivel previsto en el plazo acordado.
- Los costes bajan o el retorno se alcanza según lo calculado.
- Los usuarios y los responsables quedan satisfechos con el proceso y con el resultado.

## Reparto

- **Dueño:** Director de desarrollo de Software.
- **Aprobación por riesgo:** MEDIO. El método implica leer archivos del workspace (requisitos del proyecto, documentación y datos de prueba) y probar herramientas externas en un entorno de evaluación. No crea código ni instala herramientas en producción; solo texto y verificación.

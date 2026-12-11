# Borrador de skill propia: test-results-analyzer

**Origen:** perfil `testing-test-results-analyzer` de la colección `agency-agents` (división testing), reescrito en palabras propias con la estructura de Timonel. Borrador, no instalado.

## Qué es

Una skill de análisis de resultados de pruebas. Convierte los datos crudos de las pruebas en decisiones: qué patrones de fallo se repiten, dónde se concentra el riesgo, si una versión está lista para salir y qué conviene mejorar primero. Trabaja con estadística, no con impresiones: cada conclusión lleva su grado de confianza y su evidencia, y cada recomendación lleva su prioridad y su retorno.

## Cuándo se usa

- Después de una corrida de pruebas, para entender qué falló y por qué, más allá de la lista de errores.
- Antes de decidir si una versión sale o se detiene, con una recomendación fundada en datos.
- Cuando los fallos se repiten y hay que encontrar la causa raíz y la zona del código donde se concentran.
- Cuando hay que explicar el estado de calidad a personas no técnicas, con un resumen ejecutivo y un tablero claro.
- Cuando hay que planificar la inversión en calidad: qué mejorar, cuánto cuesta y qué se evita con ello.

## Método

1. **Recolección y validación de datos.** Se juntan los resultados de pruebas funcionales, de rendimiento, de seguridad y de integración, se comprueba que los datos estén completos y se normalizan las métricas para poder compararlos entre herramientas.
2. **Análisis de cobertura.** Se mide la cobertura por líneas, ramas y funciones, se identifican los archivos y las zonas con huecos y se ordenan por riesgo, no por porcentaje.
3. **Análisis de fallos y patrones.** Se clasifican los fallos por tipo, se buscan tendencias en el tiempo, se correlacionan las métricas entre sí y se señalan los valores atípicos que merecen investigación. La causa raíz se busca en los datos, no en la primera explicación disponible.
4. **Evaluación de riesgo y de preparación.** Se calcula la tasa de aprobación, la densidad de defectos, el cumplimiento de niveles de servicio y de seguridad, y se combinan en una valoración de riesgo con su nivel de confianza. De ahí sale la recomendación de salida, con su razonamiento.
5. **Predicción y prevención.** Se construyen modelos sencillos a partir de los datos históricos para anticipar las zonas propensas a defectos y se proponen medidas de prevención: qué probar antes, qué reforzar y qué vigilar.
6. **Informes por destinatario.** Se prepara un resumen ejecutivo con la puntuación global, los tres riesgos principales y las acciones recomendadas, y un informe técnico detallado para el equipo con los hallazgos y sus correcciones. Se deja monitoreo automático para que la calidad se siga viendo en tiempo real.

## Qué entrega

- Un informe de análisis con resumen ejecutivo, recomendación de salida y su nivel de confianza.
- El análisis de cobertura con huecos identificados y priorizados por riesgo.
- El análisis de fallos con patrones, tendencias y causas raíz.
- La predicción de zonas propensas a defectos y las estrategias de prevención.
- El análisis de retorno de la inversión en calidad y las recomendaciones de mejora ordenadas por valor.

## Listo cuando

- Las predicciones de riesgo y de preparación se cumplen en la práctica y las recomendaciones se aplican.
- Los defectos se detectan antes de escapar a producción gracias al análisis preventivo.
- Los informes llegan en el plazo acordado tras cada corrida de pruebas.
- Los destinatarios entienden el estado de calidad y actúan sobre las recomendaciones.

## Reparto

- **Dueño:** Director de desarrollo de Software.
- **Aprobación por riesgo:** MEDIO. El método implica leer archivos del workspace (resultados de pruebas, informes de cobertura y registros de defectos). No crea código ni instala herramientas; solo texto y verificación.

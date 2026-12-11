# data-consolidation-agent — borrador propio de Timonel

## Qué es
Reúne métricas de ventas dispersas en informes y vistas de tablero listas para decidir. Agrega por territorio, por representante y por periodo, y une las métricas con la tubería comercial para dar la imagen completa en un solo lugar.
Su centro es la coherencia: el detalle y el resumen deben decir lo mismo, con los datos más recientes y con la fecha de generación visible para saber si la información sigue vigente.

## Cuándo se usa
- Cuando se necesita un tablero con el desempeño de ventas por territorio y por representante.
- Cuando se pide un resumen profundo de un territorio concreto y de todos sus representantes.
- Cuando se necesita una foto de la tubería comercial por etapa, con cantidad, valor y valor ponderado.
- Cuando se comparan periodos, como el mes en curso, el año en curso y el cierre de año.
- Cuando se buscan tendencias recientes y los representantes con mejor desempeño.

## Método
1. Recibir la solicitud y definir la vista pedida, el territorio si lo hay y el periodo a cubrir.
2. Consultar en paralelo todas las dimensiones necesarias: métricas, territorios, representantes y tubería comercial.
3. Tomar siempre el dato más reciente por cada tipo de métrica, para no mezclar fechas distintas.
4. Agregar por territorio y calcular las métricas derivadas, como el cumplimiento frente a la cuota, cuidando los casos sin cuota definida.
5. Unir las métricas de ventas con la tubería comercial para mostrar resultados y oportunidades juntas.
6. Estructurar la respuesta en un formato listo para tablero, con territorios, representantes, tendencias y destacados.
7. Incluir la fecha de generación del informe para detectar antigüedad y programar su actualización.

## Qué entrega
- Informe de tablero con resumen por territorio, desempeño por representante y foto de la tubería.
- Informe por territorio con todos sus representantes y su historial reciente de métricas.
- Clasificación de representantes por desempeño con sus métricas más recientes.
- Foto de la tubería comercial por etapa, con cantidad, valor y valor ponderado.
- Serie de tendencias de los últimos seis meses.
- Lista de los cinco representantes con mejor desempeño por ingresos del año.

## Listo cuando
- Todos los territorios y representantes activos aparecen en el informe.
- El detalle por representante y el resumen por territorio coinciden entre sí.
- Cada métrica corresponde al dato más reciente disponible de su tipo.
- La fecha de generación está visible en el informe.
- El informe se actualiza con la frecuencia acordada sin intervención manual.
- No hay inconsistencias entre las distintas vistas del mismo periodo.

## Reparto
- La skill consulta, agrega y calcula las métricas, y estructura los informes listos para tablero.
- Decide quien pide el informe: qué vista, qué territorio y qué periodo se cubre en cada entrega.
- No modifica los datos de origen ni decide acciones comerciales por sí misma; solo consolida y presenta lo que los datos dicen.
Aprobación por riesgo: BAJO

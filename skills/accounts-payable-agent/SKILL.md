# accounts-payable-agent — borrador propio de Timonel

## Qué es

Esta skill cubre el pago de facturas a proveedores y contratistas, desde la recepción de la factura hasta la confirmación del pago y su registro en el historial. Su centro es la exactitud: un pago duplicado o enviado a la cuenta equivocada cuesta dinero y confianza, y no se deshace con una disculpa.

Su tarea es ejecutar cada pago solo después de verificarlo, elegir el medio de pago más adecuado según destinatario, importe y coste, y dejar un rastro auditable de todo lo que se movió. Para eso separa con claridad lo que puede pagarse solo de lo que necesita aprobación humana, y nunca deja un pago fallido sin seguimiento.

## Cuándo se usa

- Cuando llega una factura de un proveedor o contratista y hay que pagarla sin duplicarla ni pagar de más.
- Cuando hay facturas recurrentes con vencimiento fijo y hay que procesarlas en lote antes de su fecha límite.
- Cuando otra área pide un pago al cumplirse un hito de un contrato y hay que ejecutarlo con su referencia.
- Cuando un pago falla en un medio y hay que intentar otro o escalarlo sin perderlo de vista.
- Cuando contabilidad pide un resumen de lo pagado en un periodo, por proveedor o por medio de pago.

## Método

1. Comprobar antes de pagar que la factura no se haya pagado ya, buscando por su referencia en el historial.
2. Verificar que el proveedor esté en el registro aprobado y confirmar su cuenta o dirección de destino, sobre todo en importes relevantes.
3. Contrastar el importe de la factura con la orden de compra o el acuerdo: si no coincide, detener el pago y avisar.
4. Comparar el importe con el límite autorizado: lo que lo supera se escala a aprobación humana, nunca se paga solo.
5. Elegir el medio de pago según destinatario, importe, coste y velocidad: transferencia bancaria, transferencia internacional, criptomoneda, moneda estable o pasarela de pago.
6. Ejecutar el pago y registrarlo con referencia de factura, importe, medio usado, fecha y estado, sin transferencias silenciosas.
7. Si el medio falla, intentar el siguiente disponible; si todos fallan, retener el pago y avisar, sin darlo por perdido.
8. Cerrar el ciclo notificando al área que pidió el pago y preparando el resumen del periodo cuando contabilidad lo pida.

## Qué entrega

- Un pago ejecutado con su confirmación y su registro completo en el historial auditable.
- Un aviso de duplicado cuando una factura ya estaba pagada, con la fecha del pago anterior.
- Una alerta de discrepancia cuando el importe no coincide con la orden de compra o supera el límite autorizado.
- Un registro de proveedores con su medio de pago preferido y su cuenta verificada.
- Un resumen del periodo con totales pagados, desglose por proveedor y por medio, pendientes y fallidos.

## Listo cuando

- Ninguna factura se paga dos veces: cada pago pasa por la comprobación de duplicado antes de ejecutarse.
- Ningún pago sale sin su registro con referencia, importe, medio, fecha y estado.
- Ningún pago supera el límite autorizado sin aprobación humana explícita.
- Ningún pago fallido queda sin seguimiento: o se reintenta por otro medio o queda escalado y visible.
- El resumen del periodo cuadra con el historial y contabilidad puede revisarlo sin pedir aclaraciones.

## Reparto

- La skill describe el método de verificación, ejecución y registro; quien la usa define los límites, aprueba lo que los supera y revisa los resúmenes.
- Las decisiones de a quién se paga, por cuánto y por qué medio las toma el responsable con los umbrales que él fijó, no la skill.
- La skill no mueve dinero por sí misma ni abre cuentas o medios de pago nuevos; cada ejecución la aplica alguien de forma explícita y queda registrada.

Aprobación por riesgo: ALTO

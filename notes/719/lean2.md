# Lean para los ahorros por posiciones

Continuación del [primer alcance](lean.md). 30 de diciembre UTC.

[Erdos.P719Priority](../../lean/Erdos/P719Priority.lean) corresponde a [prioridad](prioridad.md) §§3–4. La función mark expresa los tres ciclos salvo inversión en el orden de bits indicado. Con puntos x,y comunes a tres cuaternas sobre cinco puntos, cap excluye el patrón de tres marcas. Una vez fijados los bits de xy,xz,yz,xw, unique da una única compleción por yw,zw. El paso desde órdenes cíclicos arbitrarios a esos tres representantes y la elección de los nombres x,y queda en papel. Los lemas four y five deducen el umbral de ahorro m para las sumas finitas a partir de los minorantes lineales y el recuento de grados como hipótesis. No se formalizan las probabilidades, la plantilla de ternas, las realizaciones aleatorias ni la reducción a la cubierta.

Ejecutado `lake build Erdos.P719Priority` en lean y comprobados los cuatro lemas con `#print axioms`. cap no requiere axiomas y los otros tres usan propext, Classical.choice y Quot.sound.

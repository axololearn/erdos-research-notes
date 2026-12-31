# Redondeo por tipos

31 de diciembre UTC. Correspondencia de [P839Types](../../lean/Erdos/P839Types.lean) con [sindética §7.2](sindetica.md). Se toma la lista de módulos 12, 16, 20 y 30. Para un d de esa lista, Good exige que los módulos de la lista que dividen al entero sean exactamente d.

* gap prueba para todo entero n que en $[n,n+60)$ hay un entero admisible para d, incluyendo n negativo.
* nearest da para **todo** objetivo real un entero admisible a distancia a lo sumo 30. Es una existencia con esa tolerancia, sin prescribir cómo resolver un empate.
* path construye una sucesión z de sumas enteras desde cero, dada una trayectoria real c desde cero en índices naturales. Los incrementos de z cumplen Good. Toda diferencia $z_j-z_i$ es divisible por d y el error al compararla con $c_j-c_i$ es a lo sumo 60. En el bloque se usa como c la sucesión de sumas iniciales ideales. Para llevarlo a una lista finita se pueden prolongar arbitrariamente las sumas ideales, pues sólo se usan los enunciados sobre los índices del bloque.
* separate excluye la igualdad de un valor divisible por d con un término admisible de tipo distinto.

No se deducen de este módulo la aproximación simultánea, el orden de los términos, la elección de los separadores ni la exclusión intrarracha. Se compiló con lake build Erdos.P839Types. Las consultas de axiomas dieron sólo propext, Classical.choice y Quot.sound en los tres primeros resultados y ninguno en separate.

# Cobertura formal

[P151Cap](../../lean/Erdos/P151Cap.lean) corresponde a la [nota de orden 53](cincuenta-tres.md). El módulo comprueba la cota de la unión con intersecciones cíclicas completas y parciales, los tres máximos numéricos del cuadrado, la aritmética de la estrella y el argumento de transferencia entre excesos si se dan las desigualdades de envío y recepción de marcas.

[P151Wagner](../../lean/Erdos/P151Wagner.lean) comprueba que la lista explícita de clases separa todos los extremos de las aristas de la componente propuesta y que el ciclo de cinco induce una coloración sin triángulo monocromático en ella.

Los datos del censo, la reducción al núcleo de Ramsey, el cálculo de pesos en grafos, el análisis de la igualdad y la construcción de la componente de Wagner no quedan cubiertos por esos lemas. El teorema en su conjunto es por ahora una prueba escrita con un censo externo. Para reproducir la parte formal desde la carpeta lean usar `lake build Erdos.P151Cap Erdos.P151Wagner`.

[P151Lift](../../lean/Erdos/P151Lift.lean) formaliza la extensión de una cobertura mediante un independiente local, la restitución de una lista finita de vértices y el criterio del prisma con aislados. El teorema de restitución toma como hipótesis el criterio local para cada vértice eliminado. El módulo no demuestra que todo núcleo de la nota tenga un prisma, ni las eliminaciones por precios y censos. Compilar con `lake build Erdos.P151Lift`.

[P151Price](../../lean/Erdos/P151Price.lean) formaliza las cuentas de las contribuciones de pareja y triple, el presupuesto de inserción a partir de sus desigualdades, el ahorro al trasladar los precios a 53, las cotas de soportes con clique grande y las pérdidas admisibles de la estrella para $8\le b\le10$. Los cinco precios son datos de entrada. La generación de casos y las inferencias desde las propiedades de un grafo a los parámetros de cada cuenta siguen en la prueba escrita y en los programas. Compilar con `lake build Erdos.P151Price`.

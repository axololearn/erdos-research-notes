# Cobertura formal

[P151Cap](../../lean/Erdos/P151Cap.lean) corresponde a la [nota de orden 53](cincuenta-tres.md). El módulo comprueba la cota de la unión con intersecciones cíclicas completas y parciales, los tres máximos numéricos del cuadrado, la aritmética de la estrella y el argumento de transferencia entre excesos si se dan las desigualdades de envío y recepción de marcas.

[P151Wagner](../../lean/Erdos/P151Wagner.lean) comprueba que la lista explícita de clases separa todos los extremos de las aristas de la componente propuesta y que el ciclo de cinco induce una coloración sin triángulo monocromático en ella.

Los datos del censo, la reducción al núcleo de Ramsey, el cálculo de pesos en grafos, el análisis de la igualdad y la construcción de la componente de Wagner no quedan cubiertos por esos lemas. El teorema en su conjunto es por ahora una prueba escrita con un censo externo. Para reproducir la parte formal desde la carpeta lean usar `lake build Erdos.P151Cap Erdos.P151Wagner`.

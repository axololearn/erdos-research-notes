# Guía de lectura para las sumas de dos cubos

30 de diciembre de 2026 UTC. El [problema 1206](https://erdosproblemaday.com/problem/1206) sigue abierto. El mejor resultado de este bloque da una única sucesión A de enteros positivos cuyos cubos forman una sucesión de Sidon y que satisface
$$
       |A\cap[x,2x)|\ge x^{8/9}(\log x)^{-1/3-o(1)}
$$
para **todo** x suficientemente grande. [Koch v2](https://doi.org/10.5281/zenodo.25694385) paga una potencia entera del logaritmo. [Fuentes y prioridades](frontera.md).

## Argumento principal

1. [Proceso](proceso.md) da la ganancia de una raíz cúbica del logaritmo en una selección simultánea, bajo restricciones de grados ponderados y ciclos cortos. [Poda](poda.md) contiene los insumos aritméticos, la cuenta de ciclos y una primera construcción más sencilla.
2. [Corto](corto.md) acota las aristas donde las dos primeras raíces son muy cercanas. En [listas](listas.md) una raíz menor tiene que resistir todas las opciones de filtros que pudieran afectarla desde lejos. La prueba cuenta las colisiones restantes respecto de la población efectiva de cada capa.
3. [Aplicación](aplicacion.md) compensa la población variable en el muestreo y controla la carga que exige el proceso. Se incluyen [cuentas de exponentes](../../experiments/1206/margenes.py) y la [delimitación de Lean](lean.md). Las pruebas probabilísticas son en papel.

Lecturas independientes de [proceso](../review-1206-martingalas.md), [poda](../review-1206-poda.md), [corto y listas](../review-1206-corto.md) y [listas y aplicación](../review-1206-rodillos.md). Son revisiones de agentes.

## Otros resultados

La [reducción por ventanas](ventanas.md) y el [tratamiento de cónicas](conicas.md) dan criterios parciales para la densidad positiva. [Celdas](celdas.md), [automáticos](automaticos.md) y [combinados](combinados.md) estudian restricciones a posibles reglas de selección densas. [Factores](factores.md) estudia una barrera para parametrizaciones mediante productos de formas lineales. Ningún argumento en estas notas excluye la densidad positiva entre raíces arbitrarias.

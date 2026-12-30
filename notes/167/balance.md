# Balance del 167

29 de diciembre de 2026 UTC. La [conjetura de Tuza](https://erdosproblemaday.com/problem/167) sigue abierta en este trabajo. No apareció un grafo con $\tau>2\nu$ ni una demostración general. Los parámetros cuentan aristas que cubren los triángulos y triángulos disjuntos **por aristas**. La [frontera](frontera.md) recoge los 18 dictámenes de partida, los estudios específicos y la distinción entre lo anterior y lo que no se localizó en ellos. Una búsqueda negativa no certifica prioridad.

## Vía inicial, 21:56–22:16

* [Cuatro](cuatro.md) permite compartir hasta cuatro aristas si todo triángulo queda en alguna pieza ampliada y cada pieza satisface Tuza y la premisa de igualdad de Fuentes en sus restricciones. Vale en particular con tres colores de aristas, distintos en cada triángulo, por pieza. Se usa la formulación previa de Davis y Codex. No se exige concordancia entre los colores de piezas diferentes en la intersección. [Lecturas de la premisa](../review-167-local.md) y [del pegado](../review-167-cuatro.md).
* [Igualdad](igualdad.md) conserva la propia premisa hasta tres aristas, permitiendo iteración. [Parejas](pares.md) extrae de la igualdad no descompuesta un caso en que se puede evitar cualquier pareja de aristas en un empaquetamiento máximo. [Censo](nucleos.md) para esta condición hasta diez vértices, sin superar el orden del resultado previo para la conjetura general. [Lecturas de igualdad](../review-167-igualdad.md), [parejas](../review-167-pares.md) y [núcleos](../review-167-nucleos.md).

## Cambio 1, 22:16–22:36

* [Diferencia](diferencia.md) prueba Tuza si $\nu-\kappa\le2$ para el máximo número $\kappa$ de copias disjuntas por aristas de $K_4$. [Lectura](../review-167-diferencia.md).
* [Medio](medio.md) y [tercios](tercios.md) prueban la desigualdad integral para **déficit fraccionario** $2\nu-\tau^*<2/3$. Se usan los patrones y lemas de estabilidad de Haxell, Kostochka y Thomassé. El umbral aditivo no cubre su extremo y no se convierte en un ahorro proporcional. [Lecturas del patrón original](../review-167-medio.md), [los solitarios](../review-167-solitarios.md) y [dos tercios](../review-167-tercios.md).

## Cambio 2, 22:36–22:56

* [Privadas](privadas.md) y [cortes](cortes.md) cuantifican barreras de dos métodos de seleccionar subfamilias. No constituyen contraejemplos a Tuza. [Lecturas de las privadas](../review-167-privadas.md) y [de los cortes](../review-167-cortes.md).
* [Cayley](cayley.md) amplifica cualquier contraejemplo en grupos con un factor fijo de clase dos y un factor cíclico creciente, ambos de orden potencia de cinco. Para todo exponente suficientemente grande el diámetro es dos, cada pareja distinta tiene al menos $N\exp(-C\sqrt{\log N})$ vecinos comunes y el defecto es al menos $N^2\exp(-C\sqrt{\log N})$. La premisa de que exista un contraejemplo sigue siendo indispensable. Magicalliuning ya había obtenido reducción a Cayley y una amplificación con diámetro tres y exponente cinco tercios. [Dos](../review-167-cayley.md) [lecturas](../review-167-diametro.md).

## Cambio 3, 22:56–23:16

* [Dual](dual.md) prueba que de h caras con carga máxima dos en un grafo sin tetraedros se extraen al menos $3h/8$ caras disjuntas por aristas. Los triángulos ajenos a la selección son arbitrarios. Esto da Tuza para grafos sin tetraedros con descomposición fraccionaria semientera. El §5 ofrece una prueba alternativa sin el programa de ciclos para ese caso, partiendo de los teoremas publicados. El §4 trata defectos y también permite tetraedros. [Primera lectura](../review-167-dual.md) y [segunda lectura](../review-167-cargas.md).
* [Jota](jota.md) trata uniones arbitrarias de la excepción del dual que pierde un cuarto de unidad en el redondeo de las caras. Para q copias disjuntas por aristas y un resto R de r aristas se tiene $12(\tau-2\nu)\le7r-24\nu(R)-q$. Se permiten todos los triángulos entre bloques. El certificado es finito y la composición se apoya en la conservación de cinco triángulos por bloque. [Lectura y recálculo](../review-167-dual.md).

## Verificación y retorno

El [alcance de Lean](lean.md) detalla los seis módulos compilados y las hipótesis que siguen en papel. Las fichas 0167-001 a 0167-013 separan las pruebas, controles y límites. Los módulos no formalizan la conjetura general ni reemplazan las verificaciones finitas externas.

Un posible retorno es intentar el ahorro de una potencia fija en la cota aditiva del defecto para la familia de Cayley descrita. Otro es hallar un criterio global de descomposición en bloques que admita los certificados de [jota](jota.md). No cabe presuponer ninguno de los dos. En las búsquedas de antecedentes hay que distinguir una cota para el dual de **todos** los triángulos, ya estudiada por Haxell, Kostochka y Thomassé y Munaro, de la que se usa para una familia semientera elegida entre otros triángulos.

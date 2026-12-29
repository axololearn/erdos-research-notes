# Alcance de Lean para el 475

29 de diciembre de 2026 UTC. [P475](../../lean/Erdos/P475.lean) compila con «lake build Erdos.P475». Los cuatro resultados se comprobaron mediante «#print axioms» con sólo «propext», «Classical.choice» y «Quot.sound».

En un grupo abeliano aditivo, `Valid` compara las sumas de los prefijos de longitudes $0<i<j\le|l|$. No hay exigencia sobre el prefijo vacío. `Path` pide además la suma final t y que las sumas internas pertenezcan al conjunto dado por el predicado U.

* `rotate`, `replace_first` y `remove_first` verifican las operaciones sobre listas de [espejo §1](espejo.md). La rotación exige suma total cero. El cambio y la supresión permiten cualquier primer elemento.
* `glue` verifica [espejo §3](espejo.md). Si $t\ne0$, $0\notin U$ y ningún par de elementos de U suma t, concatenar un camino con los pasos negados del otro da sumas de prefijos positivos distintas.

Ese primer módulo sólo trataba listas. Los tres módulos siguientes amplían la comprobación hasta reducir los dos primos concretos a los censos de caminos, que se ejecutan en C++.

## Reducción completa a suma cero

[P475Reduction](../../lean/Erdos/P475Reduction.lean) se compiló después con «lake build Erdos.P475Reduction». La consulta «#print axioms Erdos.P475.from_zero» dio únicamente «propext», «Classical.choice» y «Quot.sound». Aquí `HasOrder` pide además que la lista no tenga repeticiones y que su conjunto de pasos sea el conjunto dado. Para cada primo $p>2$, `from_zero` prueba que, si todo subconjunto de residuos no nulos con suma cero tiene una ordenación válida, entonces la tiene todo subconjunto de residuos no nulos. Queda así verificada también la elección del primer elemento de [espejo §1](espejo.md), antes fuera del primer módulo.

## Reducción a los dos censos finitos

El [módulo P475Split](../../lean/Erdos/P475Split.lean) verifica también la separación en dos partes, el cambio de signo, el caso de suma común nula que obliga a pasar un elemento, las cotas estrictas para los tamaños y el cambio de escala por un escalar no nulo. La operación `with_shared_mask` concluye que la lista concatenada es una ordenación del conjunto y tiene sumas de prefijos de longitud positiva distintas.

En [P475Data](../../lean/Erdos/P475Data.lean) se especifican las dos listas Q. El núcleo de Lean comprueba sus cardinalidades, sumas, particiones, acción multiplicativa y ordenaciones de todo el conjunto no nulo con `decide +kernel`. No se necesita que las listas sean los cuadrados para esta parte, pues se prueban las propiedades exactas de los dos subconjuntos utilizados. La identidad de esas listas con las usadas en C++ se contrasta por separado.

Para 59 y 67, `reduce59` y `reduce67` concluyen `HasOrder T` para **todo** T que omita el cero a partir de una única hipótesis explícita `pairCover Q`. Ésta pide una ordenación válida de la unión disjunta de A y los opuestos de B para cada par con suma uno en ambos lados, los dos tamaños estrictamente inferiores al de Q y las restricciones de una de las dos familias de [espejo §2](espejo.md). Los [programas](../../experiments/475/) cubren esta hipótesis de forma exhaustiva fuera de Lean. En particular, ninguna prueba formal incorpora un axioma que declare correcto el resultado de C++.

El [control de las tablas](../../experiments/475/check.py) comprueba las listas Q de Lean contra los dos métodos de formación de las familias en C++ y contrasta las cardinalidades mediante programación dinámica. Para las verificaciones completas desde la raíz se usa `python3 experiments/475/check.py --all` con Python 3.10 o posterior y un compilador C++17 con enteros sin signo de 128 bits. Se pueden elegir de uno a cuatro hilos para 67 con `--workers`. [Revisión de la correspondencia](../review-475-lean.md).

# Revisión de las exigencias del prefijo en Lean

29 de diciembre de 2026 UTC. Revisión independiente por IA de [mixto](195/mixto.md), su [refuerzo](review-195-12.md) y las dependencias de [P195Short](../lean/Erdos/P195Short.lean). Huellas SHA-256 de la nota y del módulo final, respectivamente, `5dc4712cfa15be812cf4ddb4278da91e9702873626811dc260c839985242e9fa` y `6006977071b6ad1846eedd05faea996fcba6ad7f3e47b6f38728a00e39ebe562`.

## Correspondencia

* **Palabra y cobertura.** El predicado S indica etiquetas vistas. Las cotas inferior y superior se cumplen para cualquier palabra finita no vacía. El caso vacío es incompatible con la cobertura. `Filled S 136` alcanza 135 y `Filled (rev S) 136` alcanza −136 y termina en −1. Todo intervalo de la nota, hasta el original de 5120 etiquetas, implica esas dos hipótesis. `Comparable` sólo pide comparar etiquetas vistas distintas, condición automática para la palabra de la nota. Ni la transitividad ni evitar progresiones se usan para `short_prefix`.
* **Separación.** Por inducción, un `Node f` a profundidad k actúa como $z\mapsto 2^k z+r$ con $0\le r<2^k$. Los hijos son sus dos clases distintas módulo $2^{k+1}$. Las cuatro etiquetas vienen de una progresión de paso distinto de cero, pues c libre y b ocupada impiden a=b. Si c y d están en hijos opuestos, la diferencia es un múltiplo impar de $2^k$ y aquél es precisamente su primer nodo de separación. Las dos exigencias del teorema usan el mismo f. No basta que sus nodos tengan igual profundidad.
* **Sentido de la exigencia.** En [P195Prefix](../lean/Erdos/P195Prefix.lean) `Demand ... e` *excluye* dar prioridad a e en T. Para c,d no negativos sitúa c en e y d en el otro hijo. Para c,d negativos pone d en e y c en el otro. En ambos casos `OppositeAt ... e` obliga al orden futuro c,d. En el segundo caso `Demand.four` aplica la regla con los argumentos intercambiados. De aquí que dos demandas con bits opuestos se contradigan. La definición auxiliar `Ordered` no interviene en esta implicación.
* **Paso negativo.** En `not_clear_demand` las desigualdades $2x-y<0\le 2y-x$ implican $x<y$. Si y figura antes de x se toma $a=y,b=x$ y el paso $x-y$ es negativo. La tercera etiqueta es $2x-y$ y la cuarta $3x-2y$, ambas negativas. Por ejemplo x=0 e y=1 producen −1 y −2, del hijo impar y par respectivamente. Elegir pares primero en T deja −1 antes que −2 en el orden invertido y fuerza la cuaterna. `Fours` y `Listing.hasAP` piden sólo $d\ne 0$ en $\mathbb Z$. La [equivalencia](../lean/Erdos/P195Listing.lean) usa las dos identidades de la biyección y no exige índices consecutivos.
* **Descenso.** `Sound` exige elecciones locales que esquivan parejas expuestas en **ambas** direcciones. Esta prueba usa sólo un subsistema de exigencias. Se necesita y se prueba que un fallo de `Clear` produce una demanda, sin suponer la recíproca. El descenso de [16 hojas](../lean/Erdos/P195Small.lean) divide las coordenadas por dos en cada hijo y desciende en una cota superior natural, a diferencia del descenso por cardinalidad de la nota. `Deep` cuantifica sobre todos los hijos permitidos, pero `Sound.guard` da existencia en cada uso de esa cuantificación. `short_class` trabaja módulo cuatro en el hijo, equivalente al módulo ocho en las etiquetas. Los índices 64 a 67 de `choose_short` cubren todas las opciones después de fijar la paridad. El caso de máximo opuesto se reduce por $x\mapsto -1-x$, que invierte el bit en la etiqueta y el orden de los hijos al mismo tiempo.

## Comprobación

Ejecuté desde `lean/` `lake build Erdos.P195Short`. Compilé además los dos corolarios siguientes en un archivo auxiliar. Las dependencias de `short_prefix`, `Listing.short_break` y `Listing.cover` según `#print axioms` son únicamente `propext`, `Classical.choice` y `Quot.sound`. Para `Listing.ap_iff` la lista es vacía.

```lean
import Erdos.P195Short
open Erdos.P195
#print axioms Erdos.P195.short_prefix
#print axioms Erdos.P195.Listing.short_break
#print axioms Erdos.P195.Listing.ap_iff
#print axioms Erdos.P195.Listing.cover
example (a : Listing) (avoid : ¬ a.hasAP) :
    ∃ n : Nat, ∀ m ≥ n, ¬ Opposite (a.seen m) a.before := by
  obtain ⟨n,h⟩ := a.cover 136
  exact ⟨n,fun m hm => a.short_break avoid m (h m hm).1 (h m hm).2⟩
example {S : Sites} {R : Before} {U V : Int}
    (lo : Below S (V+1)) (up : Above S U)
    (right : Filled S 2560) (left : Filled (rev S) 2560)
    (ord : Comparable S R) :
    ∃ f : Int → Int, Node f ∧ Demand S R f 0 ∧ Demand S R f 1 :=
  short_prefix lo up (right.shrink (by omega)) (left.shrink (by omega)) ord
```

No encontré una objeción invalidante. Esto comprueba la obstrucción a las dos restricciones binarias inversas con intercalado arbitrario. Una lista que evite las cuaternas podría quebrantar esas restricciones en cada prefijo tardío. Sigue faltando resolver el enunciado para todas las listas.

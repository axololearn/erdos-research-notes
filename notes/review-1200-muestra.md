# Muestra parcial del 1200

30 de diciembre de 2026 UTC. Lectura adversarial de [muestra](1200/muestra.md). No vi defecto bajo las entradas explícitas de supervivencia y de gran criba.

El factor $s^i(1-s^{k-i})/(1-s^i)$ compara los tramos de longitudes $k-i$ e i de una suma geométrica con términos decrecientes. Su producto hasta r es a lo sumo $\binom{k-1}r$, con signo negativo por ser r impar. La medida de T potencialmente de masa menor que uno no cambia la comparación, pues en cero aporta $F(1)$ y los demás términos aportan cantidades no positivas. Para Poisson el término en cero es $e^{-m}$ y la pérdida máxima viene de un momento binomial sin condicionar. La normalización C crea diferencia al menos $z_0e^{-K}/8$ en la combinación de coeficientes de norma $O_r(\rho^{-r})$. El valor medio y el redondeo conservan (2).

En la tercera esperanza cada x pesa $M(x)(1-t)^{M(x)}$, lo que da el signo y factor correctos en (3). La poda de multiplicidades altas cuesta $N^2e^{-25L}$ o menos y permite las diferencias acotadas, pues un solo símbolo afecta a lo sumo $2N/p$ sitios. La criba de listas excluye los excesos por franja con coste $O(L^{-3})$, sumable con $O(L)$ franjas.

La validación conserva la independencia para un ensayo fijo tras condicionar sólo por $J_t$. El control simultáneo se obtiene por unión, sin condicionar por el ganador antes de tiempo. El ahorro exponencial tiene factor adicional $L^{1/3}$ sobre el logaritmo del número de ensayos y el último paso usa $7/16-1/8=5/16$. La regla no necesita consultar los símbolos ocultos.

## Adenda de proyecciones

La comparación de Bonferroni funciona también con repeticiones. Para cada sublista, las cantidades de clases prohibidas miden conjuntos de residuos distintos y están acotadas por k. La suma de las probabilidades para cada p se controla por $k(\log(1/\theta)+o(1))$. La diferencia de sumas truncadas a $d-1,d$ es la suma elemental de orden d y por tanto la desigualdad se sostiene con esa sola cota de momento. El coste $2^k$ de invertir se puede absorber tomando C grande. Lo mismo si se superan los primos disponibles, caso donde ya se tiene independencia completa.

El muestreo con reposición da la potencia exacta y Markov conserva el ahorro, ya que los malos dan una potencia $\ge e^{-k\theta/8}$ y el término de McDiarmid decae más rápido. La elección de $\sigma'$ próxima a $\theta$ deja aún espacio para $\sigma$ estrictamente mayor y la suma simultánea sobre los T no elimina la ganancia. Queda margen después de restar $z\theta N/64$ y los redondeos. Para traslaciones enteras, en cualquier intervalo la variación total es a lo sumo el producto de los módulos dividido por H, uniforme en el origen. El error acumulado de compararlo con la ley producto es $O(2^k(d+1)N^{-d})$ incluso con las dos sumas truncadas. El límite de $2N$ veces el coste por cambios posteriores usa $p\le N$. No hallé objeción.

# Partial results on Erdős problems

Daniel Alegria Lino · 29 December 2026 · Research notes for external review

## Odd neighborhoods, orderings, consecutive sums and progression estimates

* For [635](notes/635/frontera.md), fix t and consider independent even vertices in [N/4,N] whose odd parts are at least N^(1/2−δ), with δ as in [the root estimate](notes/635/raiz.md). If each vertex x with prime odd part p and N−x < p has x/p ≤ N^0.19, we obtain a matching into its odd neighborhood for all sufficiently large N. The argument covers [two large primes](notes/635/dos.md), [higher prime powers](notes/635/potencias.md), [an intermediate band](notes/635/franja.md) and [a fourth power congruence](notes/635/quintas.md). The restrictions leave the full maximum undetermined.
* For [195](notes/195/frontera3.md) see [projected orders](notes/195/transversales.md), [protected finite sets](notes/195/anclas.md), [locally finite incidences with controlled predecessors](notes/195/finito.md), [affine limits](notes/195/extraccion.md) and [the transition in interval length](notes/195/ventanas.md). Local finiteness alone also follows from work of Ledesma Márquez. No ordering here avoids all four-term progressions.
* For [357](notes/357/retomar.md) we adapt Davis's short-length construction to [every sufficiently large scale](notes/357/altura.md). We also study [the rounded exponential family](notes/357/entero.md) and prove [a sharp square-root order bound](notes/357/parabola.md) for lifts of a single nondegenerate quadratic residue rule. This restriction is essential to the estimate.
* For [1210](notes/1210/frontera.md) see [the cost of fixing residues](notes/1210/precio.md), [moments in progressions](notes/1210/momentos.md), [common centers](notes/1210/testigos.md) and [simultaneous residue comparisons](notes/1210/unir.md). The last criterion still has an unproved hypothesis. Supplements concern [affine predictions in 25](notes/25/rectas.md), [adaptive queries in 461](notes/461/observar.md) and [an obstruction to concatenation in 839](notes/839/separadas.md).

## Local transversals, consecutive sums, smooth parts and congruences

* For [616](notes/616/balance2.md) suppose a fixed set of 3t−a points meets every edge in all but at most t+1 of those points. For each fixed nonnegative integer a and sufficiently large t, we obtain the sharp inequality 3r ≥ 16t under this additional condition. See [the partition estimate](notes/616/particion.md), [the full layer](notes/616/capa.md), [fixed offsets](notes/616/desfase.md) and [the extra omission including §§6–8](notes/616/una.md). The [approximate core](notes/616/isometrias.md) and [pivot criterion](notes/616/pivotes.md) do not establish the hypothesis for arbitrary families.
* For [839](notes/839/nuevo.md) and every fixed a > 0 we construct [a sequence of bounded gaps](notes/839/sindetica.md) with no element y equal to a sum of k consecutive earlier elements for 2 ≤ k ≤ (log y)^a. For a = 1 the gaps are at most 680. See also [a version using tent functions](notes/839/escalas.md). Longer sums remain the issue. Other notes examine [isolated patterns](notes/839/islas.md), [returns](notes/839/retornos.md) and [relative mixing](notes/839/cuatro.md).
* For [461](notes/461/vuelta.md) we give [a bound linear in the width of a band](notes/461/densos.md) on the proportion of positions in a hypothetical failure, [symmetric returns](notes/461/repetir.md) and [entropy bounds](notes/461/flujo.md) for the [Jordan weights](notes/461/jordan.md). After [removing one prime](notes/461/quitar.md) we also obtain bounds for predicting the gap from the remaining factors. This does not bound the number of distinct values as requested.
* For [25](notes/25/frontera.md) we give [an alternative by transport](notes/25/transporte.md), [a simultaneous compression bound](notes/25/simultanea.md), [a sharp adaptive resampling inequality](notes/25/conservar.md) and [bounds for early divisors](notes/25/perdida.md). A [finite model](notes/25/colorear.md) leads to [actual delayed congruences with arbitrarily many collisions](notes/25/epocas.md). Their density exists. The construction tests the limits of a proof strategy. All four problems remain open in this work.

## Eight dissociated elements, difference restrictions, residue classes and simplex packings

* For [963](notes/963/ocho.md) we propose a computer-assisted proof that 65 distinct positive odd integers contain eight dissociated elements. This implies the floor bound through 511 distinct reals. The [profile contradiction](notes/963/lean.md) has a separate Lean proof. The argument uses [seven in 128](notes/963/siete.md), [the affine threshold 23](notes/963/veintitres.md) and additional finite enumerations. See also [bounded ratios](notes/963/escalones.md), [odd sets](notes/963/terminal.md) and [near bases](notes/963/cocientes.md). The gap starting at 512 up to the asymptotic range is open here.
* For [635](notes/635/frontera.md) we count all neighbors in [prime-power progressions](notes/635/minimo.md). There are [two ways to replace lost neighbors](notes/635/ampliar.md) and a [bound below the square-root threshold](notes/635/raiz.md) using a common rational approximation. The theorem still restricts even integers near the top and the odd parts allowed. See also [alternating paths](notes/635/alternos.md) and [prime powers](notes/635/levantar.md).
* For [25](notes/25/frontera.md) we study [several prime factors](notes/25/varios.md), [decay of uncovered tails](notes/25/laplaciano.md) and [critical exponents](notes/25/critica.md). Positive mass from bounded quotients forces [a common sequence of moduli](notes/25/acoplar.md) with [branching after every finite cut](notes/25/ramificar.md). The argument does not exclude all such trees.
* For [719](notes/719/relevo2.md) we give an [obstruction to local exchanges](notes/719/local.md), [changes of optimal representatives](notes/719/huecos.md) and [constraints on simultaneous collisions](notes/719/orbita.md). The remaining low ranks are unresolved. All four contributions are partial.

## Density questions on primes and effective height bounds for block LCMs

* The work on [454](notes/454/balance.md) gives a proposed answer to both parts of [McNew's Question 5.1](https://www.nathanmcnew.com/Convex.pdf#page=14). His midpoint convex primes and Selfridge's good primes both have relative density zero among primes, with [a common rate](notes/454/tasa.md). For almost all indices there are [many symmetric second differences of either sign](notes/454/bilateral.md) in arbitrarily slowly growing windows. Erdős asks for an unbounded limsup of the **minimum over all shifts**. The density result allows an infinite exceptional set. A [Cramér model theorem](notes/454/cramer.md) concerns the independent model only.
* For [677](notes/677/balance.md) we give [a computable upper bound](notes/677/criticos.md) on starts for each fixed length, using the [effective integer abc theorem checked by Sutherland](https://math.mit.edu/~drew/abc/index.html). It is too large to bridge the gap to lower exclusions. See also [direct bounds from finite differences](notes/677/pesos.md), [critical-value intersections uniform in real dilations](notes/677/extremos.md), [the genus computation](notes/677/genero.md), [estimates for shared factors](notes/677/energia.md) and [limitations of local tests](notes/677/local.md). No general proof or counterexample for either Erdős question is claimed.

## Quadratic sequences and factorial residues

* For [158](notes/158/frontera.md), [quadratic floors](notes/158/cuadratica.md) restricted to a nonempty open condition on finitely many linear phases give $\gg X^{1/3}$ distinct sums with at least three unordered representations each, from indices in $[X,2X]$. This excludes a class of constructions. [Pell orbits](notes/158/pell.md) place four disjoint pairs in arbitrarily thin shifted annuli, before rounding.
* For [1056](notes/1056/frontera.md), let $r_y$ count indices with $n!=y$ modulo a prime p in any length N interval in $[0,p)$. For an arbitrary set A of m nonzero residues we obtain $\sum_{y\in A}r_y\ll N^{3/4}m^{11/24}$ in [the three-index argument, §8](notes/1056/saltos.md). This controls concentration from above. Unbounded maximum multiplicity remains open here. A related [incidence estimate](notes/1056/cartesiano.md) addresses dependence on the degree in a non-Cartesian polynomial relation, building on [Lewko](https://arxiv.org/abs/2609.27023) and [Le Quang-Ham](https://arxiv.org/abs/2609.33327).

## Shifted circles, distinct covering moduli and sums of two cubes

* The [shifted circle criterion for 749](notes/749/coronas.md) reduces a sufficient condition to finding one diagonal shift with bounded counts in positive lattice annuli of unit squared width. Bounded counts would force finite Diophantine type. [Lean proves](lean/Erdos/P749Cover.lean) that every shift in $[0,1]$ has such an annulus containing at least 12 ordered positive pairs. Finiteness of the supremum for even one shift remains unsettled here.
* For [273](notes/273/balance.md), a cover by distinct moduli of the form $p-1$ with primes $p\ge5$ must have least common multiple exceeding $10^{16}$, with at least ten distinct prime divisors, including at least eight in $[5,4096]$. These are necessary conditions proved with finite searches. See the [comparisons](notes/273/frontera.md), [period test](notes/273/escalera.md), [support test](notes/273/soporte.md) and [cubic tail bound](notes/273/cubo.md).
* For [1206](notes/1206/relevo.md), a single infinite set of positive integers whose cubes are Sidon has at least $x^{8/9}(\log x)^{-1/3-o(1)}$ members in every sufficiently large $[x,2x)$. This improves the logarithmic loss of [Koch v2](https://doi.org/10.5281/zenodo.25694385), building on his estimates and the work of Davis and Codex. It leaves positive lower density open. The [proof guide](notes/1206/relevo.md) links the separate steps and their reviews.

## Three signed sums and a criterion for almost complete additive coverage

* For [Problem 317](notes/317/frontera.md) write $M(n)$ for the smallest positive signed sum of reciprocals with coefficients in $\{-1,0,1\}$. A [three-cut comparison](notes/317/ternas.md) gives $\liminf(-\log M(n))/n\le 0.866767142565$ and an interval of ratio 1.0001 in every sufficiently large $[X,1.235X]$ on which the ratio is below 0.867. We also obtain [frequency bounds](notes/317/frecuencia.md) and examine the [limits of the independent local method](notes/317/dual.md). Both original questions remain open.
* For [Problem 749](notes/749/frontera.md) the [residue and arc inequalities](notes/749/escalas.md) give necessary conditions on dense sets with bounded representation functions. A [block argument](notes/749/bloques.md) detects recurring patterns in short differences. A [sufficient criterion](notes/749/traslados.md) uses bounded representations, uniform counts in windows, control of close pairs and logarithmic Fourier decay. Existence of a set meeting all the assumptions remains open.

## Critical distribution of distinct reciprocal sums

For fixed digit cap d the set of values consists of the sums of $c_j/j$ over $1\le j\le n$ with integer $0\le c_j\le d$. The case $d=2$ is a translate of the signed sums of [Problem 317](notes/317/frontera.md). Both questions on the smallest positive sum remain open in these notes.

* The [critical law](notes/317/borde.md) gives a central limit theorem and a two-sided large deviation rate for the least value in a uniform occupied numerator class modulo the radical of the common denominator. The rate integral stops at the entropy threshold.
* The [count of distinct values](notes/317/recuento.md) has an integrated Gaussian profile near this edge and a refined global term. After removing the exact endpoint costs, the maximum depth of a missing lattice point has [order $1/(\sqrt n\log n)$](notes/317/cifras.md), with normalized lower and upper bounds 2 and 4.
* The [source comparison](notes/317/borde-fuentes.md) identifies the roles of Deliev and codex-2, Chen, Allen, Kominers and Neu. Separate notes concern the [fixed-divisor obstruction](notes/317/divisor.md) at Yi Yu's sieve constant, [case distinctions](notes/317/ramas.md) and [the lattice of Yuan](notes/317/pendientes.md).

## Prime covers, triangles and two restrictions for distinct sums

[Problem 1200](notes/1200/balance.md). For fixed reciprocal cost K, a positive fraction of positions escapes if, above a power strictly greater than a quarter, the chosen classes agree up to a sufficiently small reciprocal cost with a single reduced rational centre of [controlled height](notes/1200/altura.md). We also improve the large-K exponent for the maximum length covered with a given number of primes. We build on [Davis's work on prime covers](https://itsdavis.com/solved-conjectures/results/erdos-ruzsa-prime-covers/). Arbitrary centres remain open.

[Problem 467](notes/467/balance.md). For the two-colour question we extend [Davis's middle-interval result](https://itsdavis.com/solved-conjectures/results/erdos-467-two-prime-covers/middle-interval/) to every fixed lower cutoff exponent below $1/4$. In a different direction, if a fixed partition of the primes works at every large size, even with varying classes, [the discrepancy](notes/467/propagacion.md) of the reciprocal mass in each colour from half of $\log\log X$ converges. The original question allows the partition to vary.

[Problem 85](notes/85/relevo.md). In a simple four-cycle-free q-regular graph on $q^2$ vertices for even q, the fraction of edges in triangles is [at least](notes/85/triangulos.md) $1/2-(\sqrt5-2)(5/2-\sqrt5)-O(q^{-1/2})$. There is a stronger bound in the absence of expansion of the graph of pairs with no common neighbour. We obtain necessary conditions for the relevant graphs. Their existence in infinitely many of the required orders is unsettled here.

[Problem 357](notes/357/frontera.md). [Most exponential scales](notes/357/exponencial.md) already force repetitions for short differences, even on arbitrary positive-density subsets of the index interval with bounded perturbations. The exceptional parameters include those selected by [Davis](https://itsdavis.com/solved-conjectures/results/erdos-357-distinct-consecutive-sums/short-lengths/). For full runs the [density-zero conclusion](notes/357/perturbacion.md) persists when a polynomial of bounded degree and bounded normalized coefficients can be chosen separately at each scale. We also give [a bound on joining rows](notes/357/grados.md) with modular polynomial data of bounded degree. Neither result resolves sublinearity.

## Distinct consecutive sums

For [Erdős and Harzheim's problem 357](https://erdosproblemaday.com/problem/357) we obtain the unconditional upper bound $f(N)\le (341/720)N+O(\sqrt N)$, where $341/720=0.473611\ldots$. It improves the coefficient $35/72$ of [grigiq and Claude](https://github.com/grigiq/erdos-357-upper-bound/blob/bf336abb9434f28649ef922381d65a3dc0f10f58/EXPLANATION.md), whose earlier automaton already considered the same three scales, and the coefficient $44273/90000$ of [Snively, Theorem 1.1](https://aixiv.online/pdf/2610.02761#page=1). Our [proof](notes/357/cruces.md) uses his suffix crossings, charges two thresholds with different weights, and excludes dense prefixes jointly in three bands at scales 3, 4 and 6. A [shorter check](experiments/357/bandas_ind.py) gives $23/48$. For the strongest bound run both C++17 checks in the proof, which are separate from the default Python suite.

Sublinearity is still open. The [cyclic model result](notes/357/ciclicos.md) gives $O_\delta(N^{2/3})$ when every partial sum belongs to a single affine copy of a Singer, Bose–Chowla or Ruzsa construction of period at least $\delta N^2$. For partial intersections it gives a power saving, as does the [polynomial graph argument](notes/357/polinomio.md) in its stated range. [Sources and scope](notes/357/frontera.md) include Davis's lower bound of order at least $N^{2/3}$.

## Transferring small factors and sieving pairs

* [51, arbitrary support up to a fixed power](notes/51/traspaso.md). For $N=\prod_{p\le y}p^{e_p}$ we get an absolute bound for the least-preimage ratio of $\varphi(N)$ under three restrictions. Up to $Z=y^\tau$ the sum of exponents is at most $\sqrt y$. In $(Z,y/2]$ the sum of reciprocals of missing primes is sufficiently small. In $(y/2,y]$ a single fixed reduced arithmetic progression has exponent one with a sufficiently small constant proportion of exceptions. The last two tolerances may depend on the progression. The argument builds on Haytoumi's carriers. It transfers all small factors by a simultaneous choice of divisors and uses [a sieve for two nearly balanced factors](notes/51/rugosos.md). Other supports and unrestricted exponents at small primes remain open.
* [238, results and limitations](notes/238/continuidad.md). The hypothesis $c_-=0$ on sifted intervals would give an infinite limsup for the run length divided by $\log x$ for each fixed minimum gap. See [the more precise sufficient conditions](notes/238/minimos.md), [requirements in arithmetic progressions under failure](notes/238/inversa.md) and [the cost of reducing several gaps to one by affine maps](notes/238/copias.md). Neither the hypothesis nor the required conclusion at every large x is established here.

## Decomposition for all ranks from 12287 and a criterion for totient multiplicities

* [719, all orders and $r\ge12287$](notes/719/pendiente.md). Building on [Javi Lopez's marked pairs supplement](https://github.com/Javilop/erdos-719/tree/55b51cc9b0588c302f566b9af46c12b8bc8e8b0b/supplements/marked-pairs), we get a face cover of size at most $(k-1.004)\nu$ for arbitrary families of k-sets when $k\ge12288$. Here $\nu$ is the packing number with no repeated face. This lowers the starting rank of the decomposition result from 16383 to 12287. The proof uses two kinds of conflict, a continuation of the tangent bound in the independence estimate and a joint calculation of the marked moments. See the [scope and instructions](notes/719/relevo.md). Small ranks remain outside the proof.
* [51, upper limits on odd valuations](notes/51/presupuesto.md). For nondecreasing caps on the odd prime exponents in $\varphi(m)$ we give an integral criterion for bounded $m/\varphi(m)$. For a common cap K we obtain a two-term expansion of the supremum. Only the upper estimate transfers directly to minimal preimages. Very large ratios require [many highly repeated factors in one band](notes/51/banda.md).

## A cutoff for the exponents in a primorial and two covering criteria

* [51, cutoff theorem](notes/51/umbral.md). Suppose $N=\prod_{p\le y}p^{e_p}$ with exponent one up to Y and exponents at least two above Y, with no upper bound. Uniformly for $y^{0.0001}\le Y\le y$, the least preimage of $\varphi(N)$ is at most $(10000+o(1))\varphi(N)$. For every fixed $Y=y^\lambda$, $0<\lambda\le1$, the limsup of the ratio is at most $\max(10000,1/\lambda)$. This covers the interval left open in §§6–7 of [Haytoumi's consolidated note](https://github.com/ahaytoumi97/formal-conjectures/blob/ee7c261d68ce07395fdeed9521b50d1052386726/erdos51_consolidated.pdf). His bounds are better in several ranges. The proof combines an [averaged Brun–Titchmarsh estimate](notes/51/ventana.md) with [marked divisors and Maynard's theorem](notes/51/altos.md). Arbitrary exponent patterns and supports remain outside the argument.
* [719, pairs](notes/719/prioridad.md). Criteria for the stronger covering bound on families of four- or five-element sets use the degree distribution of conflicts involving two faces. A [circular labeling](notes/719/arcos.md) also handles omissions with repeated patterns. Both are sufficient conditions.

## Smooth predecessors, cyclic triples and graph links

* [51, §4](notes/51/caja.md). If the least totient preimage divided by its totient is bounded, some fixed finite set of primes supports the predecessors of at least $c\log x$ primes up to x for all sufficiently large x. The count can be stratified by the power of two in each predecessor, with separation at several scales. See the [prior infinitude obstruction and other sources](notes/51/frontera.md).
* [719](notes/719/frontera.md). The decomposition bound holds after adding arbitrary triples to the [cyclic construction](notes/719/ciclica.md) with three equal classes. We give conditions allowing deletions. A separate [ordering criterion](notes/719/orden.md) works for all $r\ge3$, $n>3r$ with at most $n\binom nr/(29r)$ defective pairs as defined there. For the covering version, [two choices of roots](notes/719/raices.md) extend a graph link reduction of Lopez to a class with arbitrarily many branching vertices on odd cycles.
* [963](notes/963/dos.md). Two coordinates suffice for the indicated certificate of Davis at fixed positive density in cyclic groups of prime order. One can lose an unbounded number of positions with just one coordinate. The resulting cardinality estimate was already known.
* [667](notes/667/balance2.md). Further restrictions on a possible jump between six and seven allowed edges on six vertices, and limitations of constructions excluding $K_{2,3}$.

All four questions remain open in this work.

## Adaptive bit intervals and the shifted reciprocal sum

* [1146, §5](notes/1146/acoplamiento.md). For density one half, a decision tree reading intervals of at most $c\log_2 k$ bits has mean conditional bias at most $C\epsilon$ times its expected number of queries. Intervals may overlap and be chosen in any order. Here $\epsilon$ is the directed vertex boundary measure for the truncated 3-smooth shifts. The argument uses the prior expansion estimate of Davis. This does not rule out sets requiring many queries.
* [1210, §3](notes/1210/altura.md). Restrict the distances $d=n-a$ to those for which at least one of a fixed nonempty family of primitive integer linear forms of positive slope is prime. The maximum over $N<n\le2N$ of the sum for pairwise coprime a is $\log\log\log N+O(1)$, with the implied constant depending on the family. The [parity construction](notes/1210/paridad.md) and [congruence model](notes/1210/alineacion.md) explain why some relaxations lose the required coefficient. In the model d need not equal the actual distance. See [sources and scope](notes/1210/frontera.md).

Neither argument settles the unrestricted question.

## Diagonal slices and the rainbow forest obstruction

* [1146](notes/1146/tasa.md). In the cyclic formulation modulo $2^k$, the expansion bound has a factor $\exp(-O(\log k\sqrt{\log\log\log k/\log\log k}))$. The proof combines [diagonal sections](notes/1146/diagonal.md), [quantitative descent](notes/1146/subespacios.md) and [summing the scales](notes/1146/escalas.md). It uses the earlier work of Davis and Javi Lopez and the quantitative Subspace Theorem of Evertse and Ferretti. The factor still tends to zero.
* [963](notes/963/unica.md). A family of positive integer sets has a unique largest dissociated subset, yet admits no forest on its subset sums containing an edge for every required distance. The obstruction concerns a proposed proof route. The [seven-element guarantee](notes/963/siete.md) from 128 to 255 remains a separate positive result.

Both questions remain open here.

## Seven elements with distinct subset sums, strict jumps and binary digits

* [963](notes/963/siete.md). Every set of 128 distinct reals contains seven elements whose subset sums are all distinct. This gives the requested floor bound from 128 through 255. The proof uses the earlier affine results and the theorem of Zixuan He listed in the [comparison](notes/963/frontera.md). To reproduce the finite classifications, run the C++20 commands in the last section from experiments/963. There is also a [conditional recurrence](notes/963/diametro.md).
* [667](notes/667/saltos.md). The number of strict jumps in row p is $\Omega(p/\sqrt{\log\log p})$. See the [two levels of the graph](notes/667/retorno.md), the [recursion in the slopes](notes/667/digitos.md) and the [asymptotic constant](notes/667/constante.md). One equality would answer the original question negatively.
* [1146](notes/1146/bloques.md). In the cyclic formulation, the advantage of predicting membership in a half-set from m prescribed blocks of $c\log k$ bits at arbitrary locations is at most a constant times m times the normalized boundary. The adaptive version needs space around each query. This leaves dependence on many blocks open.

These are partial results. The notes are in Spanish.

## Reciprocal tails, mixed exchanges and consecutive sums

* [243](notes/243/rachas.md). Sufficient conditions for irrationality near the logarithmic rate, with a lower constraint as well as an upper one. A separate [necessary condition](notes/243/minimos.md) for an exception involves distances to multiples of the running least common multiple.
* [635](notes/635/impuro.md). In a maximum set with the fewest evens, each impure even larger than $(100t)^{48}$ must connect to another impure even through at most four pure ones. The links are shared odd neighbors. The new reduction leaves interactions among multiple impure evens open.
* [839](notes/839/balance.md). For each positive tolerance, a [single sequence of positive density](notes/839/primos.md) avoids sums of every even length and of odd lengths leaving less than the prescribed upper proportion of exceptions in each fixed progression and in the primes of each fixed reduced residue class. The sequence varies with the tolerance. The original question concerns all lengths simultaneously.

Partial results only. The notes are in Spanish.

## Approximation by unit fractions and a search for maximum sets

* [312](notes/312/quintos.md). For a finite list of positive integers with repetitions allowed and large reciprocal mass $K$, the best deficit from one on the lower side is at most $\exp(-c\sqrt K(\log K)^{3/2}/\sqrt{\log\log K})$. The argument builds on Davis and uses recent geometric preprints, including Chen and Yuan on Bost's conjecture. We have checked the scope of the external statements. We rely on their proofs. The target is an exponent linear in $K$.
* [635](notes/635/estados.md). For each fixed threshold $t\ge2$ we obtain an exact deterministic search in time $\exp(O_t(\log^2(2N)))$ using the weights of Volokitin and the stability bound of López Sanz. This is an existence result with two unspecified constants. We also bound the [height of pure exchanges](notes/635/puros.md) building on Ibáñez Sánchez and study [mixed exchanges](notes/635/caminos.md). A general formula for the maximum remains open.

Both results are partial. The arguments are in Spanish.

## Sidon extensions, binary expansions and local transversals

* [44](notes/44/balance.md). Counting trees improves a lower bound for extensions of an arbitrary fixed Sidon prefix when the prefix is large. We also give limitations on some modular constructions.
* [261](notes/261/balance.md). The [integer sweep](notes/261/barrido.md) gives finite representations simultaneously for dyadic rationals in $(0,2)$ of denominator dividing $2^{50\,000\,000}$. It also treats all targets $n/2^n$ up to that exponent using later indices. The questions about unbounded exponents and rational targets with continuum many expansions remain open.
* [616](notes/616/balance.md). Building on Osorio Oviedo’s adaptive exclusions, the upper bound on the local transversal problem becomes $\lceil2700r/13501\rceil$. The lower and upper bounds still differ.

All three are partial results. The proofs are in Spanish. See also the [attribution update for 64](notes/64/wang.md).

## Attribution for problem 64

Thanks to [LittleProposition](https://github.com/axololearn/erdos-research-notes/commit/8a7238f39a6370ef2c5b1f157975f44884be4246#commitcomment-217865481) for pointing out [Xiaolin Wang’s preprint](https://aixiv.online/abs/2612.10358). [This correction](notes/64/wang.md) explains what follows from Wang’s candidate result and from adapting the argument with [Fuhong Ma’s work](https://arxiv.org/abs/2612.42014).

## Divisibility frequencies and a block of nearby primes

* For problem 461, [a random integer uniform modulo every d up to N](notes/461/modelo.md) can still have its smooth part typically far below T when N = T^(1+o(1)). For N ≥ T^(1+δ) with fixed δ > 0, the exact frequencies alone force positive probability of exceeding T. The model is for one random integer. The problem asks about actual intervals and remains open.
* For problem 470, [a large first step after 1155](notes/470/salto.md) permits a semiperfectness criterion with many additional primes between P and 2P, under the stated excess condition. See the [corrected gap in the seed](notes/review-470-salto.md).

The proofs and scope notes are in Spanish.

## Odd weird numbers and orderings of the integers

* Problem 470(i). We exclude odd weird numbers with [up to five distinct prime factors, allowing arbitrary exponents](notes/470/cinco.md), and [up to eight in the squarefree case](notes/470/ocho.md). There is no limit on their size in either proof. Independently, an odd squarefree integer satisfying [the equation σ(n) = 2n + 2](notes/470/exceso.md) must be larger than 10^75 and have at least 26 prime factors. These are computer-assisted results. See [prior work](notes/470/frontera.md).
* Problem 195. The [finite-state obstruction](notes/195/automatico.md) applies to comparators with a specified aperiodicity property on one arithmetic ray, with any finite number of states. It uses the scaling result of Montero Cañete. See also [simultaneous inversions](notes/195/espejo.md), [a local test on three blocks](notes/195/ventana.md) and [further background](notes/195/frontera.md).

These partial results leave the unrestricted questions open. Proofs and discussion of the assumptions are in Spanish.

## Cycle length sets, hexagon factors and two-player games

* [Problem 84](notes/84/balance-0156.md). The number of distinct sets of cycle lengths realized on $n$ vertices by a forest with an added apex is at most $2^{0.615n+o(n)}$. [Proof for arbitrary forests](notes/84/apice.md) and [further families](notes/84/balance-1730.md). These upper bounds for restricted classes leave the lower bound in the original problem open.
* [Problem 64](notes/64/hexagonos.md). Every nonempty finite simple bipartite graph of minimum degree at least three with a spanning collection of disjoint hexagons has a cycle whose length is a power of two. Section 5 removes bipartiteness if the full quotient by the hexagons is simple and has girth at least five. See [the background on Gebendorfer's method](notes/64/frontera-giros.md).
* [Problem 778](notes/778/frontera2.md). In the clique game an [eight-vertex tied core](notes/778/dos-estrellas.md) allows either player to force a strict lead by taking the edge between two new vertices first. There are such cores of every sufficiently large order. The degree game admits an [attack on same-column responses](notes/778/columnas.md) starting on the empty board. Neither result decides the unrestricted games.

All results above are partial. The proofs are in Spanish. The verification notes separate the mathematical arguments from the Lean proofs and the finite computations.

## Pentagon covers, rainbow rectangles and Steiner systems

* [Problem 64](notes/64/solapados.md). Every nonempty finite simple cubic graph with each vertex on at least one pentagon has a cycle of length a power of two. Intersections and triangles are allowed. The [bibliography](notes/64/frontera-giros.md) credits Gebendorfer's earlier first-return method for even rings. [Section 7](notes/64/solapados.md#7-se-puede-suprimir-la-hipótesis-sobre-triángulos) treats triangles. For a graph of minimum degree at least three the same conclusion holds given a [spanning disjoint union of pentagons](notes/64/factor-general.md). There is also a [packing result for vertex replacements](notes/64/giros.md) and a [reduction with two deficient vertices](notes/64/pieza.md).
* [Problem 810](notes/810/balance-0310.md). A [one-shell construction](notes/810/una-corona.md) gives at least $c n^2(\log n)^{11/252}\exp(-0.738\sqrt{\log n})$ edges for all sufficiently large orders. In the [perfect matching variant](notes/810/reflexiones.md) the minimum side length is at least $2d+\Omega(d/\log^2d)$.
* [Problem 835](notes/835/balance2.md). For even $k\ge16$, the union of at least $0.41k$ pairwise disjoint Steiner systems $S(k-1,k,2k)$ on the same points is [connected by single-element swaps](notes/835/maximo.md). The question of existence remains open here.

These are partial results. The formal and computational checks have narrower scopes specified in the notes.

## Convex heptagons, sparse halves and distances

* [Problem 107](notes/107/balance-0030.md). Eight specified order types have maximum ordered expansion size 32 under the stated sign constraints. The [cell tests](notes/107/celdas-libres.md) exclude local replacements of size two through sixteen in the tabulated examples even when the new points have no prescribed common slope. See [reproduction instructions](notes/107/reproduccion.md). A general configuration on 33 points need not arise this way.
* [Problem 128](notes/128/relevo-dual.md). For each side of a partition, measure the minimum internal degree a and the minimum degree into it from the opposite side b as fractions of the receiving side. Positive a and $a+4b\ge2$ on both sides give a [classification](notes/128/extremo.md), and the sparse half follows if either a exceeds $1/8$. The finite formulation uses the floor when the order is odd.
* [Problem 982](notes/982/rotacion.md). A strictly convex polygon on $ht$ vertices invariant under a rotation of order $h\ge24t$ has a vertex determining at least $\lfloor ht/2\rfloor$ positive distances. The case of two radii uses Zhou's result. An independent [rank estimate](notes/982/rango.md) applies under a deletion hypothesis.

All three results are partial.

## Three partial results on finite graphs and cyclic orders

* [Problem 23](notes/23/estratos.md). If B is the supremal normalized cost of making a triangle-free graph bipartite, the optimum on n vertices is $Bn^2-o(n^{3/2})$. The proof samples independent layers of one extremal graphon. It leaves B undetermined. See also [sparse exceptional pairs](notes/23/raras.md).
* [Problem 475](notes/475/seis.md). All subsets omitting six nonzero residues have the required ordering for primes through 251 in the stated range. The finite computation extends earlier coverage through 101. [A formula for pairs](notes/475/parejas.md) works at arbitrary odd orders with invertible common sum. [Lists](notes/475/intervalos.md) permit prescribed forbidden differences and interval sums for sizes 3 through 17 under the characteristic hypothesis.
* [Problem 580](notes/580/tercio.md). In a graph on $2k$ vertices, take $k-r$ vertices of degree at least k and let D be their number minus the minimum degree they induce. The condition $3r+4D\le k+3$ suffices to embed every tree of order k. See §4 for the last three units. A [separate bound](notes/580/desbalance.md) measures changes of orientation in the directed tree argument.

None of these results settles the corresponding unrestricted problem.

## Uniform projections over prime fields and Erdős 1192

For fixed $C,\delta>0$ and dimension $r\ge2$, a multiset of $cp$ points in $\mathbb F_p^r$ with $1\le c\le C$ and at least $\delta p^r$ linear forms having all fibres of size c lies on a bounded number of affine lines. See [the proof](notes/1192/rectas.md), the [interpolation lemma](notes/1192/planos.md) and [six numerical checks](experiments/1192/rectas.py).

Consequently r sets with a fixed positive number k of representations of every target have a factor of r-fold energy at least a constant times $p^{2r-1}$. The case $k=1$ follows from Rédei's theorem. The argument for general fixed k uses four dependent sections of a family of curves and cancellation against arbitrary weights on lines. The original integer basis question allows variable multiplicity and remains open here. [Comparison with prior results](notes/1192/frontera.md).

## Erdős 1192 and the mean square of additive bases

Let $H=r!$ and $L=\lceil r/2\rceil!\lfloor r/2\rfloor!$. For an asymptotic basis A of order r write $R_r(n)$ for the number of ordered representations, allowing repeated summands, and $K=\limsup_{X\to\infty} X^{-1}\sum_{n\le X} R_r(n)^2$. We obtain

$$
 K\ge 2H^2-(1/2+o(1))HL\quad (r\to\infty)
$$

uniformly in the choice of A. [The proof](notes/1192/mitad.md) compares angular increments under a high power weight with a Gaussian field, proves cancellation of phases, and uses the oscillation of Laguerre polynomials. Read the [guide](notes/1192/balance.md) for the order of the supporting arguments. A separate [explicit bound](notes/1192/flujo.md) gives $K>H(2H-L)+10^{-12}HL$ at every order. For small orders stronger constants appear in the guide.

These bounds build on [Hong's signed-sum and Abel estimates](https://hexagonmath.org/pdf/2612.07887v1). They leave open whether K can be finite at every order. The [comparison with prior work](notes/1192/frontera.md) also covers the accompanying finite models, including overlap with earlier results and scope limits. See [the exact checks](experiments/1192/laguerre.py) for the polynomial identities.

## Erdős 23 and triangle-free cuts

* If every two distinct nonadjacent vertices have common neighbours of total mass **strictly above 2/17**, the [complete list](notes/23/diecisiete.md) for positive masses of total one is a single vertex or a complete blow-up of an edge, the pentagon, the eight-vertex Möbius ladder or the Clebsch graph. All satisfy the required cut bound. The weighted Grötzsch graph shows sharpness for the list. Read [the 1/8 case](notes/23/octavo.md), [the intermediate estimates](notes/23/holgura.md) and the final argument in that order. We use the method of [Wang, Yang and Zhao](https://arxiv.org/abs/2408.05547).
* With no common-neighbour restriction, [templates up to 18 vertices](notes/23/censo.md) are covered by a separate computer-assisted argument with external inputs. We also obtain [a rank constraint](notes/23/siete.md) at a putative maximum. See [sources and limitations](notes/23/frontera.md) and the [arbitrary edge-weight variant](notes/23/cuarto.md).

## Erdős 167 and Tuza's conjecture

We prove the conjectured inequality if the [triangle packing number exceeds the edge-disjoint tetrahedron packing number by at most two](notes/167/diferencia.md), or if [the fractional cover number is strictly above twice the packing number minus two thirds](notes/167/tercios.md). Another [rounding result](notes/167/dual.md) treats tetrahedron-free graphs with a half-integral fractional triangle decomposition. Any counterexample would imply [diameter-two Cayley counterexamples](notes/167/cayley.md) of order N with gap at least $N^2\exp(-C\sqrt{\log N})$. See the [guide](notes/167/balance.md) and [prior work](notes/167/frontera.md).

## Erdős 580 and trees in half-dense graphs

For the vertex version, take k vertices of degree at least k in a graph of order 2k. All trees on k vertices embed if these vertices induce minimum degree [at least 9k/13](notes/580/varios-libres.md), or maximum degree [at most 3k/10](notes/580/reinicio.md). The first result follows by [a three-position switch](notes/580/tres-sitios.md), [a move to a free edge](notes/580/dos-libres.md) and a simultaneous move of several neighbours. See also [small separators and further criteria](notes/580/balance.md), [many low internal degrees](notes/580/estrellas.md) and [prior work](notes/580/frontera.md).

All three results are partial. The proof notes in Spanish include separate reproduction instructions. The finite censuses, including those that use nauty, do not run as part of check.py.

## Erdős 982 and pinned distances

In a strictly convex n-gon with $n\ge22$, some vertex sees $\lfloor n/2\rfloor$ distinct distances if a circle misses at most $\lfloor(n+3)/5\rfloor$ vertices. The [uniform bound](notes/982/quintos.md) uses reflections, an automorphism acting through a Chebyshev polynomial, and a [finite grid check](experiments/982/grid.py). At 22 and 23 vertices [six exceptions are also allowed](notes/982/dieciseis.md). The latter proof uses 9,301 ordered gap patterns and rational enclosures. We build on [Ecam70's 17-on-a-circle argument](https://github.com/Ecam70/erdos-982-notes/blob/main/pinned22.tex). See [prior work](notes/982/frontera.md) and the [scope of Lean](notes/982/lean.md). Run the separate programs in §5 of each proof with C++20 and Python. The question for arbitrary strictly convex polygons remains open here.

## Erdős 149 and small cuts

For maximum degree six or seven a minimum-order counterexample to the corresponding strong edge coloring bound has [at least d+1 edges in every nontrivial cut](notes/149/cortes.md). At equality, [one side has two vertices and the other has distinct endpoints](notes/149/estrellas.md). The general coloring question remains open here.

## Erdős 149 and bipartite supports

In degree six we obtain [45 colours in the absence of triangles and pentagons](notes/149/torneo.md), including all bipartite graphs. The proof also allows pentagons when no two share two consecutive edges and the graph is triangle-free. A tournament reduction bounds both sides of a bipartite strong clique support by eleven. The [finite check](experiments/149/torneo.py) enumerates 96,897 tournament classes, checks coverage independently and evaluates 11,844,349 column multisets with their tournaments. Run §4 separately with a C++17 compiler. The degree-six question on unrestricted graphs stays open here.

## Erdős 107 and convex polygons

In the [weighted triangle problem](notes/107/triangulo.md) with corners of weight two and interior points of weight one, the maximum number of interior points avoiding a convex subset of weight at least seven is fourteen. The interior points can be in arbitrary general position. We use [the weighted obstruction model of Davis and Codex](https://itsdavis.com/solved-conjectures/results/erdos-szekeres-ordered-cluster-profiles/weighted-obstructions/). See also [bounds for extensions of cups](notes/107/perfil.md) and [necessary patterns for a counterexample](notes/107/lado.md). For all results, scope, proof checks and dependencies, see the [guide](notes/107/balance.md). Run [the SAT certificates](experiments/107/certificates.py) separately with CaDiCaL 3.0.1 and C++17. The [classical 32-point lower bound](notes/107/triangulo.md#4-catorce-interiores-y-ampliación-a-32-puntos) is an application. No counterexample to the Erdős–Szekeres conjecture is asserted.

## Erdős 64 and cycle lengths

**Attribution update, 30 December.** We missed [Xiaolin Wang](https://hexagonmath.org/pdf/2612.07624v1) and [Fuhong Ma](https://arxiv.org/abs/2612.42014), both dated 25 December. Wang’s proposed upper bound already implies the coverage order for one unrestricted length by deletion. We withdraw any novelty claim for that consequence and for the separated scales. See [the comparison and acknowledgement](notes/64/wang.md) for the power-of-two restriction, the length bound and the 3-connected example.

* In a graph of order N with sufficiently large girth and $\sum_v(3-d(v))_+\le 2^{-211}N$, [edge-disjoint cycles of a common power-of-two length](notes/64/escalas.md) cover $\Omega(N/\log^* N)$ edges, with length $O((\log N)^4)$. This argument uses [Fangtang's high-girth work](https://hexagonmath.org/pdf/2612.07229v1). The order of coverage is [sharp even on 3-connected cubic graphs](notes/64/triconexo.md) for any fixed girth requirement and even for unrestricted common lengths.
* Suppose a graph has no power-of-two cycle. Let X consist of the vertices outside triangles whose three vertices have degree three. Delete X and contract these triangles. Then [the size of X plus the maximum number of vertex-disjoint decagons in the contraction](notes/64/nueve.md) is at least a positive absolute fraction of the original order. This uses [a transfer via terminals](notes/64/terminales.md), [contact estimates](notes/64/contactos.md), [pentagons](notes/64/pentagonos.md) and the ring metric of [Martínez](https://erdosproblemaday.com/submission/8ggnwf). The decagon case remains an obstacle.
* See [prior work](notes/64/frontera.md) and [formal scope](notes/64/lean.md). These partial results do not settle the minimum-degree-three question.

## Erdős 149 and strong edge colourings

Write $k=\lfloor5d^2/4\rfloor$ for the version in the [catalogue](https://erdosproblemaday.com/problem/149), with d the maximum degree. We prove the following partial results.

* For [even degrees at least six](notes/149/tres.md), k colours suffice through $2k+3$ edges per component. This includes every graph of maximum degree six on at most 31 vertices. For [odd degrees at least seven](notes/149/dos.md) the bound is $2k+2$ edges. Both cutoffs improve the [component bounds of Davis and Codex](https://itsdavis.com/solved-conjectures/results/erdos-nesetril/proof/) by one edge and also apply to minimal induced obstructions in the conflict graph.
* For [triangle-free graphs without a copy of $K_{2,3}$](notes/149/bifurcacion.md) we obtain 45 colours in degree six and 61 in degree seven, with no order bound. Four-cycles are allowed.
* For general graphs, [comparison of two existing criteria](notes/149/interpolar.md) gives upper bounds of 50, 69 and 91 in degrees six, seven and eight. We use [Peng and Wu, Theorem 4](https://doi.org/10.5281/zenodo.25143307) and the [switching argument of Davis and Codex](https://itsdavis.com/solved-conjectures/results/erdos-nesetril/degree-five-31/).

See the [comparison with other bounds and a limitation of uniform weights](notes/149/frontera.md) and [formal coverage](notes/149/lean.md). The bounds leave open the original question for arbitrary graphs. The stronger parity target in odd degree is a different question.

## Erdős 128 and sparse halves

In every triangle-free and pentagon-free graph on n vertices we obtain a set of $\lfloor n/2\rfloor$ vertices spanning at most $n^2/94.2$ edges. The [reading guide](notes/128/lectura.md) explains the proof for arbitrary vertex masses and how to reproduce the [two final rational checks](experiments/128/residuo.py). We use the two layers and inductive comparison of [ToskElCalcetin](https://erdosproblemaday.com/submission/3gp8t7) and compare to the [previous uniform denominator 90 of Ameztoy](https://erdosproblemaday.com/submission/r05jsv). The proposed denominator 98 for this subclass remains open here.

Other results include the [Cayley case in characteristic five](notes/128/cinco.md) using external classification and spectral results, a [range in characteristic seven](notes/128/siete.md) and a [study of both sides of a partition](notes/128/volumen.md). See [prior work](notes/128/frontera.md) and [formal coverage](notes/128/lean.md). The [original question](https://erdosproblemaday.com/problem/128) allows pentagons.

## Erdős 19 on fifteen points with pairs and triples

Consider a finite linear space on fifteen points, all of whose lines have size two or three. We prove that its lines can be properly coloured using fifteen colours under **either** of the following assumptions.

* There are [at least thirty triples](notes/19/treinta.md).
* Each point belongs to [at least five triples](notes/19/pares.md).

Both results use a [colouring lemma for partial triple systems](notes/19/ternas.md). In the second case **every** proper colouring of the triples from the palette extends. In the first case we may have to choose some colours in advance to enlarge particular lists for pairs. The proofs use finite computations with nauty 2.8.9 and signed integer coefficients. The reproduction commands and expected counts are in the linked notes.

The [comparison with previous work](notes/19/frontera.md) includes [Iglesias García on fifteen points](https://hexagonmath.org/2612.06249v2) and [Varadarajan on smaller orders and long lines](https://doi.org/10.5281/zenodo.24989186). We also give a [table and proof for the maximum number of triples with matching number two](notes/19/emparejamiento.md), comparing the small orders and the known large-order formula. These are partial results. Other cases on fifteen points and the [full question](https://erdosproblemaday.com/problem/19) remain outside the proof.

## Erdős 761 and orientations of iterated Mycielski graphs

Starting with one edge, perform t generalized Mycielski steps with arbitrary positive heights. Our [lower bound](notes/761/esfera.md) gives an orientation requiring at least
$$
 t-2\log_2 t-2\log_2\log_2 t-O(1)
$$
vertex colours even to avoid monochromatic directed four-cycles. For the classical construction the vertex arboricity is at most $t-\log_2 t+O(1)$. In particular the gap between the chromatic number and the maximum dichromatic number is of logarithmic order for bounded heights. The argument uses a parity code and an antipodal labelling. The starting comparison is [Davis and Codex on generalized Mycielski graphs](https://itsdavis.com/solved-conjectures/docs/erdos-neumann-lara-research/).

We also give an [exact Kneser formula for growing k](notes/761/estrellas.md), with an explicit comparison to the [fixed-k result](https://erdosproblemaday.com/submission/w82jzb), and investigate [shift graphs of tuples](notes/761/tuplas.md), [critical subgraphs](notes/761/kneser.md), [fixed palettes](notes/761/orientaciones.md) and [cycle excess near the percolation threshold](notes/761/exacto.md). See the [literature comparison](notes/761/frontera.md) and [formal coverage](notes/761/lean.md). The [general question](https://erdosproblemaday.com/problem/761) concerns all graphs.

## Erdős 835 and unions of disjoint Steiner systems

For even $k\ge16$ the graph on the union of $s\ge 5k/12$ disjoint Steiner systems $S(k-1,k,2k)$, joining blocks that differ by a single exchange, is [connected](notes/835/doce.md). The proof builds on [Bernabeu Navarrete's bound of 9k/20](https://erdosproblemaday.com/submission/5kpz2v), whose special result at k equal to 16 is stronger there. The argument uses a [cut and two local counts](notes/835/conectividad.md) followed by a rational weight common to all occurrences of each mixed core.

For [three blocks with the first one fixed](notes/835/triples.md), a [congruence for Cayley's hyperdeterminant](notes/835/congruencia.md) proves integrality for every odd prime $k+1$. The averaged three-block calculation and the use of the hyperdeterminant already appear in [Aleznox's submission](https://erdosproblemaday.com/submission/ztd629). Further notes address [permutation intersections](notes/835/tres-intercambios.md) and [matching signs](notes/835/pfaffiano.md). See [prior work](notes/835/frontera.md) and [the scope of Lean](notes/835/lean.md). These conditional properties do not decide [whether the partition exists](https://erdosproblemaday.com/problem/835).

## Erdős 19 with a bound on the initial palette

For $k\ge m-1$ it is enough that the lines with at least two points outside L admit a proper colouring with at most $k+1$ colours. The [proof](notes/19/paleta.md) assigns some of the crossing pairs before applying König's theorem. It includes the [case of m colours with no repetition at an anchor](notes/19/sin-repeticion.md). At the endpoint, changing a previous colour can be necessary. The seven-point Fano plane shows why the palette hypothesis is restrictive.

## Erdős 19 and extension across a long line

Let a finite linear space have a line L on k points and m points off L, where $k,m\ge 2$. Suppose all lines except the two-point lines joining L to its exterior have already been properly coloured from a palette of $k+m$ colours. Our [extension theorem](notes/19/extension.md) preserves all the given colours whenever
$$
                  k\ge \left\lfloor 3(m-1)/2\right\rfloor .
$$
If EFL holds on m points we can also produce the required precolouring. For $m=10$ and $m=21$ this gives thresholds of 13 and 30, compared with 15 and 32 in [Ameztoy’s statement](https://erdosproblemaday.com/submission/c4y1vh). The earlier bound imposed a second, quadratic inequality. We use two overlapping rectangles of forced incidences to count blocked exchanges and analyse saturation. The long-line approach and the initial greedy ordering come from [Varadarajan, Section 3](https://doi.org/10.5281/zenodo.24989186). See the [comparison](notes/19/frontera.md). The [general problem](https://erdosproblemaday.com/problem/19) remains open here.

The proof is in Spanish. There is a [second proof of the rematching step and a map of the formal checks](notes/19/lean.md). Run `python3 experiments/19/review_extension.py` for the small cases.

## Erdős 295 and the last free unit fraction

Let $h(N)$ be the least number of consecutive unit fractions starting with $1/N$ whose sum reaches one, and let $k(N)$ be the minimum length of a representation of one by distinct unit fractions with denominators at least N. The [full question](https://erdosproblemaday.com/problem/295) asks whether $k(N)-(e-1)N$ tends to infinity. It remains open here.

* For each fixed integer $C\ge 2$ our [count of exceptional starts](notes/295/excepciones.md) gives $O_C(\sqrt X(\log X)^{C-2})$ starts $N\le X$ with $k(N)\le h(N)+C$, using [Davis and Codex, Theorem 2](https://itsdavis.com/solved-conjectures/results/erdos-295-unit-fraction-length/short-intervals/). If [Gao and Yuan, Corollary 1.2(a)](https://doi.org/10.5281/zenodo.25630013) is assumed as well, the exponent becomes $C-3$ for $C\ge 3$. See the comparison with [Chen’s fixed additive excess bound](https://github.com/chenyaso12/erdos-295-exceptional-sets) and [earlier results](notes/295/frontera.md). Stronger estimates with additional inputs have already been announced for $h+2$. The proposed improvement concerns general fixed excess, especially $C\ge3$.
* For a single N, [common cuts](notes/295/cortes.md) bound the number of large denominator scales used across **all** shortest representations, with a bound linear in their excess over the first crossing. This also gives an exchange rule for prefixes and tails.
* At length at most $h+2$, the [multiplicity estimate](notes/295/multiplicidad.md) gives an upper bound $\exp(0.994 b/\log b)$ for the number of representing sets, where $b=N+h-1$ and N is sufficiently large. This assumes both the stated corollary of Gao and Yuan and [the single-interval estimate of Davis and Codex](https://itsdavis.com/solved-conjectures/results/erdos-288-harmonic-intervals/proof/). A count of representations cannot exclude a single pair by the distance argument used here.

The proofs are in Spanish. Run `python3 experiments/295/ternario.py` for the rational comparisons and `python3 experiments/295/cortes.py` for the finite tests of prefix exchange. See [the precise scope of Lean](notes/295/lean.md).

## Erdős 475 for the primes 59 and 67

Every subset of the nonzero residues modulo **59** or **67** has an ordering whose nonempty partial sums are pairwise distinct. The empty prefix is excluded. These are two finite cases of [Graham’s rearrangement question](https://erdosproblemaday.com/problem/475). The general question remains open in this work.

The [proof for 59](notes/475/espejo.md) and [proof for 67](notes/475/sesenta-siete.md) adapt the zero-sum reduction credited to Atomicium and Cameron Lyons, and the paired-path method of Lyons described by [Juan Beltran for 61](https://erdosproblemaday.com/submission/ycbhu4). For both primes negation exchanges the two quadratic classes. We use one permitted vertex set and reflect the second path. Earlier checks already covered small sets and dense layers, including [sizes 50 to 58 for 59](https://erdosproblemaday.com/submission/qnfr76). See [prior work and the limits of our comparison](notes/475/frontera.md). We make no claim of priority for the general method.

Two implementations per prime check the finite cases. They agree on the number of sets in the two normalized families. Each implementation verifies its own paths. The [Lean reduction](notes/475/lean.md) leaves one explicit premise per prime, the finite coverage checked by C++. The programs use 128-bit unsigned integers for 67. From the repository root, with Python 3.10 or later and a C++17 compiler such as recent GCC or Clang, run

~~~sh
python3 experiments/475/check.py
python3 experiments/475/check.py --all --workers 4
~~~

The first command checks the tables, the counts by dynamic programming and the mask rotations. The second reruns all four path searches. The mathematical notes and [review of the correspondence](notes/review-475-lean.md) are in Spanish.

## Corrections for Erdős 1159, 711 and the nine-vertex case of 778

* **1159.** [Joaquim Manji-Jung](https://doi.org/10.5281/zenodo.25298162) had already announced the minimum of 21 in PG(2,11). [Juan Rusakiewicz](https://erdosproblemaday.com/submission/d5z6xv) had already announced the general logarithmic upper bound with the same second term. Our earlier notes missed both. We distinguish the [classification of all minimum sets up to projective equivalence](notes/1159/klein.md) from finding the minimum. See [the full comparison and its limitations](notes/1159/frontera.md).
* **711.** [Tony Montero Canete](https://github.com/mocca95/erdos-711-distinct-multiples#lower-bound) had already announced a stronger lower bound using centred progressions and prime powers. [The difference in parameters](notes/711/frontera.md) dominates the extra factors in all three of our lower bounds. We withdraw any suggestion of priority for those conclusions.
* **778.** [Juan Camilo Osorio Oviedo](https://erdosproblemaday.com/submission/2guyhh) proved Bob’s win on nine vertices first. We keep [a second certificate](notes/778/nueve.md) for comparison. This finite calculation is separate from the [density statement](notes/778/cascada.md).

These comparisons concern previous claims. The external reviews did not check all the relevant proofs. We do not assert priority based on an absence of search results.

## Correction for the local-score estimate in Erdős 644

[Fernando Moreno Ruiz, §1, 26 December](https://github.com/f3rnandomoreno/erdos-644-transversal-bounds/blob/0cc39b34cff9faa2c625db486f8ab2245c98e39b/scores/scores.pdf) already proved the stronger bound $\tau\le\lceil c_r k\rceil+B(rd)-1$ for the same hypotheses. Since $\tau$ and $B$ are integers and $B$ is nondecreasing, this implies our bound $\tau<c_r k+B(2rd)$. We missed this [earlier work](https://erdosproblemaday.com/submission/eykr3f) in edition 22 and part 1 of our submission. Our [shifted-product proof](notes/644/reserva-lineal.md) is an alternative argument with a larger error term. We withdraw any suggestion of priority for the linear dependence on the number of scores.

Our [second statement](notes/644/proyeccion.md) concerns a single projection that works for all allowed deletions. See [Moreno Ruiz on low-degree points](https://erdosproblemaday.com/submission/3t79vm) for the related earlier criterion. We also clarify prior constructions for [three entries in the cyclic table for 810](notes/810/frontera.md) and antecedents of the [estimates for 600](notes/600/frontera.md).

## Erdős 151. Correction of attribution

**The range through 60 and the spanning certificate at order 53 were already known.** We missed earlier work when preparing editions 23 and 24. We withdraw any suggestion that our notes resolve a previously open case.

The [priority update on submission 5jroao](https://erdosproblemaday.com/submission/5jroao) points to a [November manuscript archived in December](https://doi.org/10.5281/zenodo.24753679) stating the same certificate and reports the K₄-free formalization of Exten298 and collaborators. [Elcontemplador’s proof of the corollary](https://github.com/elcontemplador/erdos-151-clique-transversals/blob/877f048d8391b319b3247db6256157d9e971e2d9/threshold/THIRTEEN.md) proves the certificate again and goes further, covering every order with H(n) ≤ 13, including all graphs through 66. See the [review of that work](https://erdosproblemaday.com/submission/jnk52w) and the [subsequent claim at 70–73](https://erdosproblemaday.com/submission/94iu2c), which was only partly checked.

We retain [our alternative argument](notes/151/doce.md) and computations for comparison. We make no claim of priority for the method. For a graph G, β(G) is the maximum size of a vertex set containing no maximal clique of size at least two. If G has at least 53 vertices and β(G) ≤ 11, a triangle-free spanning subgraph has an edge in each such clique. Our proof uses [Palomar](https://github.com/SanskarX10/palomar-erdos151) and [earlier work by twinkevangelism](https://github.com/twinkevangelism/erdos-research/blob/main/problem151/order50/MIXED53.md), including [mixed costs](https://github.com/twinkevangelism/erdos-research/blob/main/problem151/order50/MIXED_COST.md). [Full attribution and limitations](notes/151/frontera.md).

1. [Small thresholds](notes/151/umbrales.md) provide an alternative way to check the lower orders used in the proof.
2. [K₄-free case](notes/151/cincuenta-tres.md) uses transfer between neighbourhoods of a minimal Ramsey graph and a forced component.
3. [General graphs at order 53](notes/151/nucleo.md) use a vertex-minimal obstruction to extending the selected edges. Of 112 four-clique profiles, 87 meet the first activity bound. The maximum slacks for the three remaining fibre sizes are −4, −2 and −6.
4. [Transfer to larger orders](notes/151/doce.md) proves the uniform assertion. An [alternative route via prisms](notes/151/prisma.md) uses the earlier three-profile reduction, which the main argument avoids.

Build geng from [nauty 2.8.9](https://pallini.di.uniroma1.it/nauty2_8_9.tar.gz). Run these commands at the repository root with Python 3.11 and a C++17 compiler, replacing the example path to the executable.

~~~sh
python3 -B experiments/151/census.py /path/to/geng
python3 -B experiments/151/check_alt.py /path/to/geng
for n in 3 4 5 6 7; do /path/to/geng -qckd2 "$n"; done | python3 -B experiments/151/insert.py
python3 -B experiments/151/insert_exact.py /path/to/geng
python3 -B experiments/151/cover.py /path/to/geng
~~~

Compare with [the first census](experiments/151/census.txt), [second census](experiments/151/check_alt.txt) and [support calculation](experiments/151/cover.txt). The [independent check of the three closest profiles](notes/review-151-soportes.md) repeats the local enumeration for two of 33 role patterns and repeats the global calculation for all profiles. All these checks use the same external graph generator. See [adversarial AI reviews](REVIEW.md) and [Lean scope](notes/151/lean.md). Several parts, including the exhaustive graph generation, are outside Lean. The result is a proposal for external review.

## Second Lean release

The full problems remain open in this work. The [Lean project](lean/README.md) at that stage covered 84 mathematical modules and one import file. We audited the axioms of 725 public theorems including auxiliary lemmas and replayed all 85 modules with the Lean kernel. Each coverage note specifies which parts are proved formally. The other arguments have written proofs and separate AI reviews.

| Problem | Statement | Coverage |
| --- | --- | --- |
| 153 | [For every n ≥ 400 a Sidon set of n integers exists whose largest gap between consecutive sums is at most 79,000 times the integer square root of n](notes/153/intercalado.md). The elementary construction has a complete Lean proof. A separate version with the Davis–Codex core has simultaneous distributional estimates. | [Scope](notes/153/lean.md) · [Lean theorem](lean/Erdos/P153AllGap.lean) |
| 195 | [Nested prefixes](notes/195/pasado.md) of length 2n force at least 3n predecessors of zero, and this exact minimum is attained in the space of avoiding linear orders. [Two anchors](notes/195/dos-anclas.md) force inversions at positive density. | [Scope](notes/195/lean.md) |
| 600 | [A strict common-neighbour probability bound](notes/600/tercio.md) under the small-jump hypothesis, with the law of a random triangle corner. A [second estimate](notes/600/pareja-uniforme.md) uses uniformly chosen vertices. | [Scope](notes/600/lean.md) |
| 644 | [An alternative proof for local scores with a larger error than Moreno Ruiz’s](notes/644/reserva-lineal.md), [adaptive queries](notes/644/consultas.md), [an exchange inequality](notes/644/intercambio.md) and [one projection preserving small deletion residuals](notes/644/proyeccion.md). | [Scope](notes/644/lean.md) |

## First Lean release

The first joint audit covered 51 mathematical modules and their import file, with 446 public theorems including auxiliary lemmas. The four scope notes identify the formal statements and the steps that still rely on written arguments.

| Problem | Result | Formal scope |
| --- | --- | --- |
| 153 | [Divergence for Sidon sets whose translates almost fit in a set of near-minimal volume](notes/153/cobertura.md), including certain generalized arithmetic progressions of growing rank | [Finite bounds and exact definitions of the gaps](notes/153/lean.md) |
| 195 | [Two central elements separating the sides of a progression](notes/195/dos-centros.md) allow side lengths up to 39 in a finite avoiding order. [Longer central intervals](notes/195/varios-centros.md) admit linear bounds. | [Finite constructions and consequences for enumerations](notes/195/lean.md) |
| 600 | [A fractional colouring obstruction](notes/600/fraccionaria.md) to a small difference of the first two maxima, using induced matchings that lose their unique triangle | [Switching rules and the finite expectation estimate](notes/600/lean.md) |
| 644 | [A lower-bound construction for several residues](notes/644/residuos.md) with no assumption that a projective plane exists | [The strict numerical test and complete-family witnesses](notes/644/lean.md). [Equality](notes/644/igualdad.md) has a written proof. |

## Other results

**Two subsidiary questions.** In the plane $\mathrm{PG}(2,11)$ we prove that a blocking set meeting every line in at most four points needs [at least 21 points](notes/1159/once.md). At that size [only the Klein configuration occurs](notes/1159/klein.md) up to projective equivalence. The example and the minimum were previously reported. In the [Waiter–Client maximum degree game](notes/778/constante.md) our proposed solution to [Questions 5.1–5.3 of Krivelevich and Trumer](https://arxiv.org/pdf/1807.11109#page=23) gives the constant $1/2$ at bias one, a [uniform deviation below the transition](notes/778/variable.md) and [the transition constant](notes/778/transicion.md). These questions are distinct from the full Erdős problems. The proofs have had adversarial AI readings and are offered for human review.

For problem 1159, in the projective plane over a finite field of characteristic larger than a fixed degree bound d, at least $((2(d-1)\log 2)^{-1}-o(1))\log q$ [curves of degrees two through d](notes/1159/ciclos.md) are needed for their rational points to block every line. For Kestenband arcs in planes over square fields we find a difference between [odd](notes/1159/mezcla.md) and [even](notes/1159/cuarenta.md) characteristic. For problem 810 we determine [the asymptotic maximum at every fixed height](notes/810/anchas.md) in a rectangular variant.

In the perfect bipartite variant of problem 810, [complementary row and column pairs](notes/810/gemelos.md) are forced at order twice the degree. This determines the minimum side length at degrees [eight](notes/810/ocho.md), [twelve and sixteen](notes/810/firmados.md) and excludes equality at [twenty, twenty-four](notes/810/firmados.md), [twenty-eight, thirty-two](notes/810/ciclos.md) and [thirty-six](notes/810/proyeccion.md). For 711, [a construction using prime powers](notes/711/unidades.md) improves the lower bound for the interval required for distinct multiples.

For problem 810 the [three-annulus construction](notes/810/coronas.md) gives at least a constant times $n^2(\log n)^{1/4}\exp(-2\sqrt{\log(4/3)\log n})$ edges even with induced matchings. It gives a second term for triangle removal. For problem 1159 we give [one blocking set](notes/1159/resto.md) and [a partition into many blocking sets](notes/1159/colores.md) in every sufficiently large projective plane, with logarithmic upper bounds on the number of points per line.

For problem 810 we determine [the degree-six case $f(6)=14$](notes/810/seis.md) of the perfect B-colouring parameter, [exclude $2d-1$ for $d\ge3$](notes/810/perfectas.md) and give a [local density bound](notes/810/mitad.md) for general colourings. For problem 1159 any set that meets each line in one to four points in a plane of prime order has [a power saving on every conic](notes/1159/conicas.md).

For problem 644 a [sublinear upper bound](notes/644/contraccion.md) holds under any fixed Helly bound. We also obtain [necessary conditions for linear examples](notes/644/varios.md) without a Helly hypothesis. The [parity result](notes/644/rango-afin.md) gives the three-quarter coefficient for seven sets in two classes of affine families. We also prove a [bound of $\lfloor 77k/100\rfloor+7$ for eight sets](notes/644/limite77.md). For problem 778(i) our [simultaneous strategy](notes/778/densidad.md) gives Bob a win for a set of board sizes of natural density one. The [sharper estimate](notes/778/cascada.md) leaves $O(N\log\log N/\log N)$ possible exceptions up to $N$. The [ratio theorem](notes/600/dobles.md) gives $F_3(n)\le(23/12) F_2(n)$ for $n\ge3000$. The [triangle extraction theorem](notes/600/extraccion.md) determines the worst-case order of a deletion cost related to problem 600. For 153 we prove a [universal lower bound of 30.672](notes/153/extremos.md). **None of these results settles the full corresponding Erdős problem.**

The proofs and adversarial reports are in Spanish. See [review history](REVIEW.md) and [reproduction and provenance](#reproduction-and-provenance). The default Python checks use only the standard library. The proof for eight sets requires the Python package z3-solver. The nine-vertex game certificate and the exhaustive searches in 810 use a C++17 compiler such as GCC or Clang. To run the main checks from the repository root with Python 3.10 or newer, use a virtual environment and the following commands.

~~~sh
python3 -m pip install z3-solver
python3 check.py --k9 --p8 --810
~~~

| Problem | Main argument | Checks |
| --- | --- | --- |
| [810. Rainbow four-cycles](https://erdosproblemaday.com/problem/810) | [Lower bound](notes/810/coronas.md), [complementary pairs](notes/810/gemelos.md), [fixed height](notes/810/anchas.md) and [binary shifts](notes/810/paralelos.md) | [Enumeration](experiments/810/orders.cpp), [witness](experiments/810/order14.py) and [sieve](experiments/810/odd.cpp) |
| [1159. Blocking sets](https://erdosproblemaday.com/problem/1159) | [General bound](notes/1159/resto.md), [cycles](notes/1159/ciclos.md) and [Kestenband arcs](notes/1159/cuarenta.md) | [Mixing argument](notes/review-1159-3.md) and [cover argument](notes/review-1159-4.md) |
| [600. Triangles per edge](https://erdosproblemaday.com/problem/600) | [A strict improvement on the ratio 2](notes/600/dobles.md) and [sharp order of the edge deletion cost](notes/600/extraccion.md) | [Distance and incidence checks](experiments/600/check_extraction.py) |
| [644. Local and global transversals](https://erdosproblemaday.com/problem/644) | [Parity layers for seven](notes/644/rango-afin.md), [upper bound for eight sets](notes/644/limite77.md) and [convergence for block families](notes/644/amplificacion.md) | [Verifier](experiments/644/band77.py), [data](experiments/644/band77_masks.json) and [independent check](experiments/644/recheck_band77.py) |
| [711. Distinct multiples](https://erdosproblemaday.com/problem/711) | [Prime powers](notes/711/unidades.md), [projections](notes/711/etiquetas.md) and [evaluation ranks](notes/711/hilbert.md) | [Counting](experiments/711/extremos.py) and [factorization](experiments/711/cocientes.py) |
| [778. Clique game](https://erdosproblemaday.com/problem/778) | [Density one](notes/778/densidad.md) and [nine vertices](notes/778/nueve.md) | [Potential identities](experiments/778/potential.py), [C++ verifier](experiments/778/check9.cpp) and [certificate](experiments/778/certificate9.txt) |
| [153. Squared gaps in a Sidon sumset](https://erdosproblemaday.com/problem/153) | [A universal lower bound of 30.672](notes/153/extremos.md) | [Endpoint certificate](experiments/153/extremos/check.py) and [additional calculation](notes/review-153-18.md) |
| [195. Progressions in a permutation of the integers](https://erdosproblemaday.com/problem/195) | [Large inversions on each ray](notes/195/semirrecta.md) and [opposite binary orders](notes/195/masa.md) | [Resolution certificate checker](experiments/195/check_chains.py) |
| [734. Repetition of block sizes](https://erdosproblemaday.com/problem/734) | [Approximate designs for every large order](notes/734/tolerancia.md) | [Incidence counts](experiments/734/dos_plantillas.py) |
| [864. At most one repeated sum](https://erdosproblemaday.com/problem/864) | [Exponential fibres in integer intervals](notes/864/asimetria.md) | [Finite groups](experiments/864/fibras.py) and [integer lifts](experiments/864/acarreos.py) |

## 810 · Rainbow four-cycles

A graph on n vertices with n colours and every four-cycle rainbow has [at most $n^2/4+o(n^2)$ edges](notes/810/mitad.md). More generally every rectangle in the bipartite formulation has at most half its area filled, up to a uniform additive $o(n^2)$. We first remove repeated incident colours by triangle removal. Sampling colour supports within groups of rows then gives a density increment in the mean square of the column averages. [A spectral test](notes/810/espectro.md) gives another necessary condition for positive density. The [exact checks](experiments/810/energy.py) illustrate the finite identities.

In the regular variant of [Gyárfás, Sárközy and Wagner](https://doi.org/10.1016/j.disc.2026.115005), $f(d)$ is the least number of vertices per side for a d-regular bipartite example with d colours in a proper colouring. [A Cayley transform](notes/810/perfectas.md) rules out $2d-1$ for every $d\ge3$. For odd d from five to 49,999, [a test on cycle lengths](notes/810/impares.md) excludes $2d+1$. The criterion works in all odd degrees at least five. The numerical range comes from its verification over prime fields.

[For degree six](notes/810/seis.md) we exclude 12 and 13 by exhausting the admissible supports and checking the remaining perfect matchings. The [order-fourteen witness](experiments/810/order14.py) is checked on every pair of rows and columns. The known upper bound 14 is thus attained at the minimum. Use the option **--810-all** in place of **--810** to rerun the longer enumeration without the first-row symmetry reduction as well. Independent programs for [12](experiments/810/independent12.cpp) and [13](experiments/810/check13.cpp) are documented in reports [5](notes/review-810-5.md) and [6](notes/review-810-6.md).

A [multiplier restriction](notes/810/multiplicadores.md) and a [norm bound](notes/810/norma.md) exclude equality $f(2q-1)=4q-1$ in infinite families. The separate [orbit construction](notes/810/orbitas.md) has a necessary energy condition in every finite group. There are [thirty finite examples](notes/810/ejemplos.md). In powers of a fixed Latin square, the [balancing theorem](notes/810/equilibrio.md) gives an exponential loss in every selection invariant under coordinate permutations. See also [the restriction for a single set of representatives](notes/810/tipos.md).

The [lower bound](notes/810/coronas.md) uses the geometry of [Hunter, Theorem 1](https://arxiv.org/pdf/2507.05231#page=2) with a different discretization. A random line in a finite vector space selects three cosets in three thin annuli. Conditional on selecting any particular edge, the line is still uniform. This gives the factor $\sqrt d$ in the stated dimension range. In particular with $L=\log(1/\epsilon)$ the triangle removal parameter satisfies $\log(1/\delta(\epsilon))\ge(L^2+L\log L)/(4\log(4/3))-O(L)$. The [finite checks](experiments/810/annuli.py) verify incidences and induced matchings on five grids.

For every fixed positive density, a properly coloured matrix with n colours contains [all small tournaments](notes/810/torneos.md) within one matching when an arc means that the indicated cross entry is present. The arcs can be required to have distinct colours. In a B-colouring all the reverse entries are then absent. The argument does not force a pair of opposite arcs.

For the perfect variant, the [complementary pair theorem](notes/810/gemelos.md) reduces equality $f(d)=2d$ to a partition of a signed Latin square. It requires $4\mid d$ for $d>2$. We obtain [$f(8)=16$](notes/810/ocho.md), [$f(12)=24$, $f(16)=32$, $f(20)\ge41$, $f(24)\ge49$](notes/810/firmados.md), and [$f(28)\ge57$, $f(32)\ge65$](notes/810/ciclos.md). The positive cases can be verified by inspecting the rectangles directly with [order16.py](experiments/810/order16.py) and [lift.py](experiments/810/lift.py). The negative cases use exhaustive search with two different reductions. [Projection onto the cycle constants](notes/810/proyeccion.md) gives $f(36)\ge73$. The flag --810 reproduces the five negative computations. The separate [model experiment](experiments/810/models.cpp) tests a fixed diagonal in several explicit matrices and is only exploratory.

In an m by n matrix with n colours, write $B(m,n)$ for the maximum number of entries in a proper colouring with all filled rectangles rainbow. We have [$B(m,n)=b_m n+O_m(1)$](notes/810/anchas.md) with explicit constants satisfying $b_m/m\to2/3$. Density $2/3-O(1/m)$ requires [at least a quadratic number of columns](notes/810/segundo-momento.md). A [ternary construction](notes/810/ternarias.md) achieves asymptotic density two thirds if both m and $6\log_3 n-m$ tend to infinity.

With binary labels of length r on the columns and exact row tests by polynomials of fixed degree t, the maximum possible number of rows of density $2^{-t}$ is [of order $r^{2t}$](notes/810/rango.md) when $n=2^r$. For binary shifts by row, [every fixed positive density](notes/810/desplazamientos.md) requires a power saving on m relative to n. If each shift uses two rows and sees every colour, the largest affine dimension contained in the shift set is four and the number of shifts is [at most $O(n^{7/8}(\log n)^{1/8})$](notes/810/paralelos.md). For [unions of parallel three-dimensional subspaces](notes/810/clases.md), the condition is precisely affine independence of the cosets in the quotient. See the [rectangular checks](experiments/810/wide.py), [binary checks](experiments/810/binary_rows.py) and [parity certificate](experiments/810/squares.py).

These results leave open both superlinearity of $f(d)$ and the existence of a positive density in the original problem.

For the square case we give lower bounds on the error of [interactive protocols](notes/810/comunicacion.md), [variable-length codes](notes/810/entropia.md) and [certificates of bounded rank](notes/810/errores.md). With row VC dimension at most one the maximum at order n and n colours is [$(1.3117549\ldots+o(1))n^{3/2}$](notes/810/laminar.md). With dimension at most r, $1\le r\le\sqrt{\log n}$, the [maximum density](notes/810/geometria.md) is $n^{-\Theta(1/r)}$ with absolute constants.

## 1159 · Blocking sets and low-degree curves

In the Desarguesian plane of prime order p, suppose S meets each line in one to four points. [The conic estimate](notes/1159/conicas.md) gives $O(p^{1-\kappa})$ points on any conic for an absolute $\kappa>0$. The involutions induced by points outside the conic lead to a mixing bound. See [secant counts](notes/1159/secantes.md) and the [polynomial argument](notes/1159/huecos.md).

If the lines with two or three points of S leave a point of S uncovered and number at most $(31/18-\epsilon)p$, then [all uncovered points lie on one absolutely irreducible cubic](notes/1159/privados.md), and all its smooth rational points belong to S for sufficiently large p. This leaves open whether an absolute upper bound on the line intersections can always be achieved.

The [order-thirteen computation](notes/1159/simetria.md) reproduces an existing restriction on projective symmetries. For arbitrary planes of order q put $x=\log q$, $y=\log x$ and $z=\log y$. Using [pencils](notes/1159/haces.md), [packings](notes/1159/empaquetamiento.md), [two stages](notes/1159/segundo.md), [layers](notes/1159/capas.md) and [a variable threshold](notes/1159/movil.md) gives [a set meeting every line](notes/1159/resto.md) in at least one and at most $\lceil e x-(e+1/2)y+\beta y/z\rceil$ points for any fixed $\beta>1$ and sufficiently large q. The [selection lemma](notes/1159/residuo.md) also gives [a partition](notes/1159/colores.md) into at least $q/(x-y+C_\epsilon)$ blocking sets with at most $e x-(e-1/2-\epsilon)y$ points per set on each line for any fixed $\epsilon>0$.

For [translation planes](notes/1159/traslacion.md) we study [André planes](notes/1159/normas.md), [the choice of twists](notes/1159/ataque.md), [changes of coordinates](notes/1159/cambios.md) and [cosets](notes/1159/cosets.md). The [monodromy argument](notes/1159/monodromia.md) and [ramification analysis](notes/1159/ramificacion.md) exclude concentration on [curves of bounded degree](notes/1159/curvas.md) in a family of these planes. For fixed $D\ge2$, $p\equiv1\bmod D!$ prime tending to infinity and $q=p^{p-1}$, a set meeting each line in at most C points has at most $(2+o_D(1))Cq/p$ affine points on each absolutely irreducible curve of degree at most D in the indicated coordinates. This excludes a construction by a union of $o(p)$ such curves for fixed C.

The [stabilizer argument](notes/1159/jordan.md) removes the congruence condition, with a different constant. An [estimate uniform in the degree](notes/1159/grados.md) holds [through $D\le\sqrt{3p/2}$](notes/1159/presupuesto.md), with upper bound $(2+o(1))CDq/p$. The [small-plane check](experiments/1159/andre.py) concerns the elementary construction with two norm classes.

For planes over finite fields, [ordered lists of intersections](notes/1159/listas.md) and [a single Frobenius cycle per component](notes/1159/ciclos.md) give the logarithmic obstruction above. The components are geometrically irreducible and defined over the ground field. Under a fixed upper bound on the number of points per line, sufficiently short unions in the stated range leave at least $(1-o(1))q$ points of any blocking set outside.

For $q=r^2$ and r a power of two at least eight, [forty Kestenband arcs](notes/1159/cuarenta.md) with the same tangent lines suffice, using [Singer coordinates](notes/1159/singer.md) and [unitary transvections](notes/1159/transvecciones.md). We also obtain a [necessary and sufficient condition for short families](notes/1159/criterio-binario.md). In odd characteristic, [a separation lemma](notes/1159/triangulos.md) and [mixed counting](notes/1159/mezcla.md) show that the minimum number of arcs is of order $\log q$, even allowing different Singer groups.

For arbitrary projective planes, [compensated clocks](notes/1159/relojes.md) with [two grouping rules](notes/1159/grupos.md) yield [a cap of $e\log q-(e+1/2)\log\log q+O(1)$](notes/1159/techo.md). The [growing-degree estimate](notes/1159/charlier.md) uses Charlier polynomials. For order eleven the [minimum of 21](notes/1159/once.md) and [classification at 21](notes/1159/klein.md) are computer-assisted. Reproduce both enumerations and the independent exclusion search with the flag --1159. The standard checks verify the explicit transformations in [klein.py](experiments/1159/klein.py).

## 600 · The worst-case cost of lowering the triangle cap

Suppose that every edge of a graph lies in at least one and at most $r$ triangles. For $1\le j<r$ consider the smallest fraction of edges that must be deleted to leave a subgraph with between one and $r-j$ triangles on every remaining edge. Maximizing this loss over graphs gives order
$$
                  \Theta\!\left(\frac{j+\log r}{r}\right)
$$
with absolute constants. For every $r\ge2$, one example on $6r$ vertices with at least $3r^2$ edges witnesses the lower bound simultaneously for all j, even if the lower triangle requirement is dropped from the output. The [proof](notes/600/extraccion.md) uses a prescribed distance between binary words and a construction with shared witnesses. The one-step upper bound and a previous claim of a lower bound are due to [Juanfran Alcántara](https://erdosproblemaday.com/submission/grz42y). Our lower bound is proved independently of that claim. See the [first review](notes/review-600-3.md) and the [compact examples](notes/review-600-4.md).

The original question compares two maxima at fixed r. Nothing requires the smaller maximum to be attained inside an example for the larger cap. A second line of work gives [saturated dense graphs](notes/600/saturacion.md) and [a larger common-neighbor requirement](notes/600/plantilla.md) that obstruct another approach based on adding edges.

For $\log r=o(j)$ and $j=o(r)$ a [second construction](notes/600/conectores.md) gives the leading constant $3/2$ multiplying $j/r$. If the output graph may have edges outside all triangles, the leading constant drops to $1/2$. In that variant, the [book size reduction](notes/600/libros.md) relates the full range of proportional changes to an extremal density.

For the original question of a divergent gap at fixed triangle bound, we obtain a [sufficient condition on the number of edges in a single triangle](notes/600/vecindades.md). Some [nearly regular graphs](notes/600/esfera.md) resist adding an edge or copying a neighborhood. We show how to [replace a neighborhood without copying one](notes/600/sustitucion.md) to improve these examples. The unrestricted gap is still unknown.

### Comparing different extremal graphs

Let $F_j(n)$ be the maximum number of edges on n vertices when each edge lies in one to $j-1$ triangles. An [extraction from a fixed graph](notes/600/cociente.md) always retains at least half the edges when moving from $j=3$ to $j=2$. This fraction is sharp. By changing the vertex multiplicities while keeping the same order, the [refinement](notes/600/dobles.md) proves $F_3(n)/F_2(n)\le23/12$ for $n\ge3000$. The question of convergence to one is open. See the [finite checks](experiments/600/check_ratio.py).

The [regular examples](notes/600/doble-regularidad.md) show that having the same degree at every vertex and the same number of triangles on every edge still allows substantial losses under deletion. In the one-triangle case, our [regularization](notes/600/regularizacion.md) and [degree theorem](notes/600/grados.md) produce every regular degree $2D$ with $1\le D\le cF_2(n)/n$ and $3\mid nD$ for all sufficiently large n, with an absolute constant $c>0$.

### Uniform gains over entire intervals

For each fixed ratio $1<R<2$, there are infinitely many intervals of orders with endpoint ratio R on which $F_3(j)-F_2(j)\ge c_R F_2(j)/\log j$ holds throughout. In the [precise statement](notes/600/intervalos.md), the sum of the reciprocals of their integer centers up to N grows at least as a positive constant times $\log\log N$. The argument combines a [spectral estimate](notes/600/espectro.md) with [rounding by signs](notes/600/signos.md). The [endpoint result](notes/600/frontera.md) reaches $[x,2x]$ with a smaller gain, for example $F_2(j)/(\log j)^{1+\epsilon}$ with any fixed $\epsilon>0$. The proof leaves open whether the difference tends to infinity along all orders. For the earlier window result see [Alcántara](https://erdosproblemaday.com/submission/grz42y).

### Higher triangle counts

For each fixed $r\ge2$ and $\epsilon>0$, the [moving minima theorem](notes/600/moviles.md) gives a set of centers whose reciprocals have divergent sum. On the whole window of radius $n/(\log n)^{1+\epsilon}$ about each such center n, the gap at order j is at least $F_r(j)/(\log j)^{2+\epsilon}$. For at least one index in each block $[r,2r-2]$, the [block estimate](notes/600/bloques.md) reaches exponent one for the radius and the relative gain, with constants depending on the block. See also [how two families of centers are linked](notes/600/alternativa.md). The [examples for duplication](notes/600/sobrecarga.md) explain a quadratic loss in that method. The [numerical profiles](notes/600/perfiles.md) show a limitation of the comparisons alone. Their entries are abstract functions and do not assert existence of extremal graphs.

### Witnesses and stability

If $F_{r+1}(n)-F_r(n)$ stays bounded along a subsequence for a fixed r, then in each neighborhood of any optimum for $F_r(n)$, strictly more than half of the pairs must have at least $r+2$ common neighbors, with a uniform positive margin for all sufficiently large orders along that subsequence. See the [proof](notes/600/mitad.md), the [underlying restrictions](notes/600/testigos.md) and [sunflower argument](notes/600/petalos.md). A separate [second-order cost calculation](notes/600/coste.md) concerns one duplication scheme.

[The five-witness test](notes/600/cinco.md) gives additional constraints for the first gap. The [replacement construction](notes/600/eficiencia.md) raises every degree by an unbounded factor in a family that resists the specified vertex duplication operation. It uses an asymptotically vanishing fraction of deletions at each vertex. These graphs are far from extremal.

The [finite tests](notes/600/ensayos-finales.md) cover replacement operations and the small witness counts. A [strict sublinear estimate](notes/600/eficiencia-estricta.md) bounds the number of insertions per deletion by $o(z)$ under the conditions of that construction.

## 644 · An upper bound for eight sets

Suppose every eight distinct sets in a family of $k$-sets admit a transversal of at most two points. We show that the whole family has a transversal of at most
$$
               \left\lfloor\frac{77k}{100}\right\rfloor+7
$$
points. The improvement over the coefficient $7/9$ in [López Sanz's note](https://erdosproblemaday.com/submission/sbvvhc) is $7/900$. We do not claim a solution for seven or prove that the normalized maximum converges for eight.

The [proof](notes/644/limite77.md) eliminates six intervals of pair intersection sizes. In one interval we select a third set by spending different amounts of the available budget on the two sides of a pair. Some tests choose a fourth set before allocating the remaining exclusions. The [certificate](experiments/644/band77_masks.json) consists of 26 fixed regions and 24 uses of adaptive tests. The [main program](experiments/644/band77.py) checks fractional assignments at 291 vertices counted with multiplicity and tests all 101 relevant directions in the four remaining coordinates. The [second program](experiments/644/recheck_band77.py) and the [permutation test](experiments/644/permutations77.py) use different encodings. All three rely on Z3 for exact linear arithmetic. They are not proof-assistant formalizations.

### Restricted asymptotic statements

Partition the ground set into blocks. A full profile family contains every set realizing one of the allowed vectors of block counts. For fixed r, if every group of at most r members has a two-point transversal, our [amplification argument](notes/644/amplificacion.md) separates two sufficient conditions for convergence of the restricted maximum divided by k. One limits the number of blocks touched by each set. The other requires many unused points in each block it touches. The mixed theorem permits arbitrarily many blocks. The proof uses two different rounding rules and builds on [Plasma's analysis of profile convergence](https://erdosproblems.ai/wiki/research/erdos_644/block_profile_convergence).

For $r=7$ the [four-query argument](notes/644/cuatro.md) gives a three-quarter bound with an error depending on the largest block, the block count and any excess above four-fifths occupancy. The [refinement](notes/644/dimension.md) removes the restriction on the number of blocks in a range of sizes. The [alternative using five profiles](notes/644/cinco.md) recovers the coefficient $3/4$ when the largest block is $o(k)$, the smallest tends to infinity and each demand in a block of size n is at most $65(n-1)/81$. Its [rational certificate](experiments/644/five.py) checks a piecewise affine inequality on a polyhedral subdivision. Arbitrary families need not enjoy the required symmetries.

### Permitted bases, costs and substitutions

The [ordered argument](notes/644/secuencias.md) bounds the transversal number by $\lfloor(3k+9)/4\rfloor$ for rank-k matroid bases with the seven-set property. Earlier work of [Plasma AI](https://erdosproblems.ai/wiki/research/erdos_644/matroid_base_families) already obtained the coefficient in this special case. The [exchange argument](notes/644/preferencias.md) also applies when a cost constraint discards some bases. It gives the same limiting coefficient as for complete families for each fixed local sample size r. The [weighted proof](notes/644/sustituciones.md) allows arbitrary local families substituted for the elements of the matroid when their maximum rank is sublinear in the total rank budget. Some [correlated choices](notes/644/acoplamiento.md) are allowed under a common distribution condition at each stage. See the [counterexamples to relaxing that condition](notes/review-644-15.md) and the [finite checks](experiments/644/ordered.py). The choice of a suitable auxiliary matroid for all families remains open.

### Every solution of a fixed weight to parity equations

Let $x_v$ be arbitrary binary vectors attached to n points. Include every k-subset for which their sum is a prescribed vector. Set $r=\dim\operatorname{span}\{x_u+x_v\}$. If the family satisfies the local seven-set condition, the [affine theorem](notes/644/rango-afin.md) gives $\tau\le\lceil(3k+3)/4\rceil$ under either hypothesis

* $k\ge4r+13$, with no bound on n
* $n\le93k/52$, with no restriction on r.

We construct all seven witnesses together. The proof uses a [lemma on independent pair differences](notes/644/paridad.md), a packing of three disjoint bases and a choice of representatives of prescribed weight modulo four. Earlier [work by Plasma](https://erdosproblems.ai/wiki/research/erdos_644/coding_refinement) ruled out one sufficient distance condition for counterexamples. The new theorem uses the entire affine layer. It does not cover arbitrary subfamilies. See [finite tests](experiments/644/affine.py) and [additional arithmetic checks](experiments/644/affine_bounds.py), the latter run with the optional Z3 tests.

### Arbitrary predicates and dense sections

The [predicate theorem](notes/644/predicados.md) permits any set of allowed binary sums when $3k\ge20r+22$, with r as defined above. It also gives the three-quarter bound with the same rounding when $n\le177k/100$ and there are at most $2^{k/500}$ permitted sums.

For a separate class the [exact result](notes/644/exacto.md) gives the maximum for every $k\ge9$. Distinguish up to $\lfloor3k/4\rfloor$ points. For each realized intersection with those points, assume more than six sevenths of all completions to size k are present. Writing $k=4u+s$ for $0\le s\le3$, the maximum is respectively $3u,3u+2,3u+2,3u+3$. A complete family attains the maximum. The proof uses [three selected traces](notes/644/trazas.md). The [optional arithmetic checks](experiments/644/groups.py) cover inequalities in both arguments.

### Seven sets and the Helly number

If every empty intersection has a witness of size at most h, then for fixed $h\ge2$ the [adaptive selection argument](notes/644/contraccion.md) gives
$$
 \tau=O_h\left(k\left(\frac{\log\log k}{\log k}\right)^{1/(h-1)}\right)
$$
with the original local requirement on seven sets. It still gives $o(k)$ whenever $h=o(\log\log k)$. The proof uses [an entropy increment and a reduction to large traces](notes/644/entropia.md). This answers a subsidiary question about $h=3$ in the [Plasma notes](https://erdosproblems.ai/wiki/research/erdos_644/helly_and_chromatic_reduction). A [weaker proof using Euclidean norm](notes/644/helly.md) and a [finite check](experiments/644/helly.py) are included. The example of all k-subsets on a suitable ground has Helly number at least $k+1$. The bound therefore does not decide either question in the unrestricted problem.

### The size of critical subfamilies

Without any Helly bound, if $\tau\ge\epsilon k$ then for any fixed h there is a [subfamily with growing transversal number](notes/644/extraccion.md) in which every intersection of at most h sets has size at least $(\epsilon/5)^h k/4$. There must be [minimal empty intersections of intermediate sizes](notes/644/espectro.md), even when the Helly number is linear.

More generally, call a subfamily q-critical if it is inclusion-minimal among families needing more than q points. For fixed q the [weighted selection argument](notes/644/varios.md) shows that a linear example must have at least $\lfloor\epsilon k/(2(q+1))\rfloor$ pairwise row-disjoint q-critical subfamilies of size greater than $c q\log\log k$, for some $c>0$ depending on $\epsilon$. This includes q equal to two. See the [separation example](notes/644/criticas.md) and the [exact checks of the weight updates](experiments/644/critical.py).

## 711 · A lower bound and restrictions on short unions of progressions

Let $P(n)$ be the shortest interval length in consecutive integers guaranteeing distinct multiples for every prime up to n, regardless of the starting point. Write R for the largest number of consecutive odd primes starting at three whose product is at most n and $\theta=\log_2(4/3)$. The [two-digit construction](notes/711/cuadrados-primos.md) gives

$$
 P(n)\ge n2^{R/2}\exp\left(\left(\frac{\log 2}{2\theta}+o(1)\right)
             \frac{(\log n)^\theta}{(\log\log n)^2}\right).
$$

Montero Canete’s earlier bound is stronger. The following comparison is only with [Chen and Korsky, Theorem 1.3 and §5](https://arxiv.org/pdf/2607.26450v2#page=6). Both use the same leading constant. A [tree of digits](notes/711/arbol-digitos.md) and the [restriction to units](notes/711/unidades.md) give $P(n)\gg n 2^{B(x)/2}/\sqrt{\log n}$ with all profitable levels in the stated model, where $B(x)$ and x are defined in the tree argument. We also give an [optimality criterion for the second digit](notes/711/segunda-cifra.md) and a [different construction using a hyperbola](notes/711/hiperbola.md). The upper bound asked for by Erdős remains open.

The [exact hypotheses](notes/711/extremos.md) involve M prime steps of comparable size, progressions of length L in one short interval and a union of cardinality at most M. When $M=n^{1+o(1)}$ and $L=n^{1/3+o(1)}$, certain three-edge paths in the incidence graph must then have at least $M^{2-o(1)}$ distinct endpoint pairs. This is the largest possible exponent, conditional on the assumed configurations. A [weighted statement](notes/711/distribucion.md) rules out concentrating positive probability on a set smaller by any fixed power of n under the specified sampling rule. The arguments use a [joint moment over multiplicative characters](notes/711/cocientes.md). See the [first counting estimate](notes/711/colas.md), [intermediate divisors](notes/711/divisores.md) and [background](notes/711/fuentes.md). This does not lower the known exponent for arbitrary intervals.

For [quadratic starts in a dense band](notes/711/cuadraticos.md) we prove the upper constant $(\log 2)/2$ in the exponent on the scale $\log n/\log\log n$. The construction of [Chen and Korsky](https://arxiv.org/pdf/2607.26450v2#page=7) attains constants arbitrarily close to this value. A [conditional entropy bound](notes/711/levantamientos.md) also treats functions specified independently on prime components of a smooth squarefree modulus.

Other restrictions concern [sparse steps](notes/711/dispersion.md), [starts of bounded oscillation](notes/711/oscilacion.md) and [reversing binary digits](notes/711/invertidas.md). A [construction for geometrically spaced layers](notes/711/simbolos.md) explains why that subcollection alone can be too small for Hall's condition. With [recoverable coordinate observations](notes/711/coordenadas.md), bounded multiplicity r and disjoint layers, the upper bound is $(\log L)^2\le(\log r+o(1))\log M$. The note gives examples approaching the leading constant for $r=2$.

For two distinct positions, a [bound using paths of length d](notes/711/particion.md) counts equations $tp-uq=z$ for comparable distinct prime steps and nonzero integer coefficients of absolute value at most L. The [common neighbor bound](notes/711/vecinos.md) deals with length two. The [digit chain](notes/711/bloques.md), [residue entropy](notes/711/prefijos.md) and [transition](notes/711/transiciones.md) arguments require extra structure on the starting terms. A [finite example](notes/711/ternaria.md) gives $F(761)\ge1596$. The [independent check](experiments/711/prueba_ternaria.py) finds 46 primes but only 45 eligible positions in an interval of 1595 integers.

The [entropy profile of a walk](notes/711/paseo.md) describes positions and steps sampled along a bounded walk in a hypothetical near-critical configuration. It also treats independent prime moduli. The walk need not return to its start.

### Repeated residues and mixed energy

[Mixed energy](notes/711/mixta.md) bounds the number of triples satisfying a fixed integer linear equation with all three coefficients nonzero. One position has degree at least D and the other two may be arbitrary. When the last two coefficients are units modulo every step, the bound is $2M^2/D$, where M is the number of prime steps and also bounds the union size. This strengthens the [earlier energy argument](notes/711/energia.md). See also [the order of visits](notes/711/orden.md), [projections with three coordinates](notes/711/tres-dimensiones.md), [synchronization](notes/711/sincronia.md) and [list prediction](notes/711/listas.md). These results do not handle all starting residues at the scale needed in the question.

### Projection bounds with repeated outputs

The [multiplicity argument](notes/711/multiplicidad.md) transfers a cardinality bound on a projection to a bound on the underlying set of pairs in terms of the largest output multiplicity. A [functional version](notes/711/pesos.md) gives a weighted estimate for all fibers. In a hypothetical critical configuration with $M=L^{3+o(1)}$ prime steps, a [pair of linked jumps](notes/711/brazos.md) has endpoints that escape any prescribed $L^\lambda$ pairs for fixed $\lambda<5.43453$ with probability tending to one, under the distribution specified there. There is also a common choice of jump ratio that works across transitions, allowed to vary with L. A [finite program](experiments/711/multiplicidad.py) checks smaller examples and the earlier witness at 761.

The [section estimate](notes/711/secciones.md) and [simultaneous closures](notes/711/rectangulos.md) identify what concentration would require. Observing two trajectories [at different times](notes/711/desfase.md) raises the exponent for the common jump ratio to $5.50284691\ldots$ and for the fixed ratio one to $5.26108869\ldots$. The same method rules out positive prediction accuracy below the list-size exponent $0.26108869\ldots$ in the critical regime specified there.

The [common modulus](notes/711/modulo-comun.md) and [label estimate](notes/711/coste-etiqueta.md) refine the trajectory bounds. See also [cyclotomic restrictions](notes/711/ciclotomia.md), [reconstruction](notes/711/curvas.md) and [incidences with curves](notes/711/interseccion.md). In hypothetical compressed families of prime-step progressions, covering a fixed fraction of the rows requires [many points](notes/711/centros.md), at least [a constant times the row length times $\log n$](notes/711/centros-densos.md) in the dense regime.

The [expected number of actual positions](notes/711/posiciones.md) limits the random tree strategy even for fixed subsets of the steps. For arbitrary starts, we give a [projection estimate](notes/711/etiquetas.md) and an [entropy comparison with random erasures](notes/711/borrados.md). When the steps can be represented while preserving short relations, [local growth](notes/711/bolas.md) and [the rank of homogeneous evaluations](notes/711/hilbert.md) bound the size of the union directly. This leaves the case of general sets of steps.

Using [relations from actual closed walks](notes/711/circuitos.md) can distinguish progressions that are indistinguishable from the steps alone. For prime steps we compare incidences with uniform intervals in [sums and differences](notes/711/fases.md) and [polynomial phase tests](notes/711/weyl.md).

## 778 · A simultaneous strategy for a set of orders of density one

In game (i) Alice starts. Each player takes one edge on each turn. Bob wins whenever his largest clique is at least as large as Alice's. Our [proof](notes/778/densidad.md) gives Bob a win for all but
$$
           O\left(N\sqrt{\frac{\log\log N}{\log N}}\right)
$$
orders up to N, using the [uniform estimates](notes/778/ventanas.md). The previous lower density of $3/4$ is due to [Malekshahian and Spiro](https://arxiv.org/abs/2410.18304). We adapt Beck's methods for clique games so that the same moves build a blue clique and prevent a larger red one. The strategy keeps pairs of edges in reserve for red threats. It uses a single expression combining the two colors to decide where Bob should play outside those reserves.

Write
$$
 f(n)=2\log_2 n-2\log_2\log_2 n+2\log_2\mathrm e-3,\qquad k=\lfloor f(n)\rfloor .
$$
For sufficiently large n with the distance from $f(n)$ to the nearest integer at least $C\sqrt{\log\log n/\log n}$, the strategy achieves a blue clique of size k and forbids any red clique of size $k+1$. Here C is a sufficiently large absolute constant. There could still be infinitely many exceptional orders. See the [adversarial reading](notes/review-778-4.md) and [uniformity review](notes/review-778-5.md). The [identity check](experiments/778/potential.py) exhausts the five-vertex states. Only the symbolic proof addresses the asymptotic theorem.

### Sharper estimate and simultaneous robustness

The [refined strategy](notes/778/cascada.md) reduces the upper bound on the number of exceptional orders up to N to $O(N\log\log N/\log N)$. It organizes the sets of endangered red cliques by their overlapping edges, [building on a first refinement](notes/778/bosque.md). With a fixed positive margin in the lower threshold, Bob can also ensure that any set of edges meeting all his final blue k-cliques has size $\Omega(n^2/(\log n)^2)$. The [robustness proof](notes/778/transversal.md) allows that set to be chosen after the game. An earlier [restricted-list estimate](notes/778/listas.md) selects the list in advance.

A [necessary condition for a first-player win](notes/778/biparticion.md) uses a bipartition of the remaining board. The [obstruction to paired transfers](notes/778/transferencias.md) concerns a particular strategy class.

An [obstruction involving the outer vertices](notes/778/exterior.md) concerns transfers that try to deduce a win solely from strict advantage inside a designated board. It allows play outside that board to depend on the history.

### Forcing moves at specified vertices

The [one-centre estimate](notes/778/centro.md) leads to a [strategy for an entire cut](notes/778/corte.md) in part of the critical range. Under its size and clique-mass hypotheses Bob prevents a red clique of size $s+1$ and obtains a blue clique of size $s-1$. Unless he obtains a blue clique of size s, Alice must spend at least $(ac-o(1))n^2/s^2$ moves on the cut by the end of the first stage, for the parameters a and c of the theorem. The strategy leaves a possible strict win for Alice.

### The two sides of a prescribed cut

The [blue strategy](notes/778/reloj.md) is combined with [exposure](notes/778/exposicion.md), [promotion](notes/778/promocion.md) and [two-sided control](notes/778/bilateral.md). The [label estimate](notes/778/etiquetas.md) and [tuples](notes/778/tuplas.md) give restrictions on possible red threats. In the critical range stated in [the price argument](notes/778/precio.md), Bob can get a blue clique of size s and ensure that each red clique of size $s+1$ has at least a constant times $\log\log n$ vertices on each side of his prescribed cut. This leaves open whether he can exclude all such red cliques.

The [stopping threshold](notes/778/parada.md) and [interpolation](notes/778/interpolacion.md) extend the cut strategy down to mass $C n^2/\log n$. In another range we study [the remaining free edges](notes/778/huecos.md). [Allocating pairs during the game](notes/778/turnos.md) forces each surviving red clique to have had many previous contacts with related threats. Excluding all of these cliques would require a further argument.

The [two admission thresholds](notes/778/dos-alturas.md) and [a variant at the cubic logarithmic scale](notes/778/tres.md) also preclude a red clique one vertex larger than the remaining obstruction in the range stated there. In the degree game (iii), after the first red edge Bob can [specify the maximizing endpoint in a surviving red win](notes/778/selectores.md), as a function of the margin. A [game with one extra token](notes/778/ficha.md) supplies necessary conditions in smaller orders. [Finite minimax checks](experiments/778/token.py) cover the token game through order six.

### Completing a free star

[Removing edges at one vertex](notes/778/radios.md) gives necessary conditions on any counterexample. For [a completely free star over a fixed colored board](notes/778/ultima.md), both colors can have a strict win when moving first. The minimum size of the fixed board is nine by finite enumeration. The [four-clique argument](notes/778/doble-estrella.md) first gives a lower bound of $4k-6$ for equal prior clique numbers k. The last two sections improve this to $4k-5$ and to $4k-3$ if both colors have a common winning opening. See also [coincident openings](notes/778/coincidencia.md). The option for the nine-vertex board also runs the [star enumeration](experiments/778/laststar.cpp) and checks the recorded output.

### Degree game

The [values after removing edges](notes/778/intervalos.md) give necessary conditions for a first-player win in version (iii). A [small minimax calculation](experiments/778/degree.py) tests positions with initial scores. The clique strategy for version (i) does not decide this version.

### The nine-vertex board and constraints on fixed replies

On $K_9$, Bob can keep Alice from building any red four-clique. By the end he has 18 edges, so some vertex has at least four blue neighbors. If there is no blue triangle, those neighbors give Alice a red four-clique, a contradiction. Hence Bob can prevent a strictly larger red clique. The [proof](notes/778/nueve.md) explains the certificate of 43,833 exceptions to a default response rule, the potential cutoffs and the treatment of irrelevant moves. The [optional search](experiments/778/maker.cpp) is separate from the [verifier](experiments/778/check9.cpp). Neither a general winning strategy nor priority for the auxiliary Maker–Breaker computation is claimed.

We also give obstructions to switching early to a fixed pairing in the [clique game](notes/778/parejas.md) and the [maximum degree game](notes/778/estrellas.md). They do not exclude adaptive responses.

The [retrospective choice of a core](notes/778/retrospectiva.md) places conditions on [a triangular opening](notes/778/triangular.md). Use --margins to repeat the finite calculations for [two auxiliary games](notes/778/ficha.md).

### A separate game with offers

Waiter offers $q+1$ edges. Client chooses one and Waiter takes the rest. Waiter wants the maximum Client degree as large as possible. The [equal-score construction with barriers](notes/778/ofertas.md) and [upper bound with stopped weights](notes/778/constante.md) give the fixed-bias asymptotic. In the complete graph for $q\log n=o(n)$ the optimal maximum degree D satisfies
$$
          (q+1)D=n-1+(1+o(1))\sqrt{qn\log(nq)} .
$$
The [uniform proof](notes/778/variable.md) covers regular boards as well. When $q\sim tn/\log n$ for a fixed positive t, we obtain [$D\sim c n/(q+1)$](notes/778/transicion.md) where $c>1$ solves $c\log c-c+1=t$. Under the alternating rules of Erdős 778(iii), Bob can [limit Alice's maximum degree](notes/778/regulares.md) to $(n-1)/2+(1/2+o(1))\sqrt{n\log n}$. This one-sided guarantee leaves the comparison of the two players' maxima unsettled.

## 153 · A universal bound of 30.672

Let $A$ be a Sidon set of $n$ integers. Write $s_1<\ldots<s_t$ for the sums of unordered pairs from $A$, including doubles, so $t=n(n+1)/2$. For every sequence of such sets with $n\to\infty$,

$$
\liminf_{n\to\infty}\frac1t\sum_{i<t}(s_{i+1}-s_i)^2 \ \ge\ 30.672 .
$$

The [endpoint argument](notes/153/extremos.md) charges a difference according to where both marks lie. The extra information improves our previous bound of 30.5841. The proof builds on the earlier estimate below. For the stronger bound, run

~~~sh
python3 -E -s -B experiments/153/extremos/check.py
~~~

The program checks the integer inequalities on 9,735 cells per half and 38 strips at each end. The [review](notes/review-153-18.md) gives a separate way to integrate each correction. The proof uses fixed data. Neither the optional numerical search nor an assumption about its convergence is needed.

### Base estimate of 30.5841

This gives a small improvement on [the bound of about 30.582098 by mrm-vdb](https://github.com/mrm-vdb/sidon-gap-bounds/blob/main/proof.md). We use that author's six shifts, local inequalities, weights and approximate macroscopic breakpoints. Our certificate controls the integration error of a projected test function using bounds on its primitive. It uses an explicit fine-scale partition and a new vector. The question asks for divergence to infinity, which this bound does not imply.

[Proof in Spanish](notes/153/cota.md) · [Review of 30.584](notes/review-153-7.md) · [Review of 30.5841](notes/review-153-8.md)

The following two exact verifiers read the supplied vector. The second reconstructs the local inequalities and integration grid independently. Neither uses floating point or external data. The [search program](experiments/153/independent/search.cpp) is optional. Use the explicit arguments in the proof to reproduce the search.

~~~sh
python3 -E -s -B experiments/153/independent/check_30584.py
python3 -E -s -B experiments/153/independent/alternate.py
~~~

### A lower bound stable under arbitrary Sidon extensions

Let $B$ be a set of size $k$ with unique ordered nonzero differences in a product of $d$ cyclic groups of total order $M$. Put $r=M-1-k(k-1)$ and $E=(k+r)/M$. Take canonical representatives in each coordinate and apply any integer linear form injective on $B$. If an integer Sidon set $A$ of size $n$ contains a translate of that image, the mean squared gap $Q(A)$ of its ordered sumset satisfies

$$
Q(A)\gg_d (k/n)^2\log(1/E)
$$

for sufficiently small $E$. In particular $Q(A)$ diverges when $d$ is fixed, $E\to0$ and $n=o(k\sqrt{\log(1/E)})$. The added elements are unrestricted apart from the Sidon condition. One example is an integral encoding of a full parabola over a prime field with a vanishing fraction of its points removed.

The argument uses small boxes to separate missing modular differences from differences affected by carries. A second-moment estimate transfers this control to any interval of the integer line. It extends the cyclic setting in [Davis, §5](https://itsdavis.com/solved-conjectures/results/erdos-153-sidon-gaps/exponential-patterns/) and uses the localization idea in [Liu's corrected note](https://leon2k2k2k.github.io/erdos153_corrected.pdf). The additional hypothesis on $B$ is essential to this argument.

[Proof](notes/153/cajas.md) · [Review](notes/review-153-1.md)

The [sampling theorem](notes/153/recortes.md) applies when the full integer image $H$ itself is Sidon. For fixed $0<\varepsilon<1/6$, keep each of its points independently with probability $\alpha\ge k^{-1/3+\varepsilon}$. With probability tending to one the lower bound above, with a constant now depending also on $\varepsilon$, holds for **every** Sidon extension of the sample chosen after sampling. A uniform sample of at least $k^{2/3+\varepsilon}$ points also works. See [simultaneous unions of classes](notes/153/clases.md), a [limitation of local estimates](notes/153/barrera-local.md) and a [criterion involving missing differences](notes/153/diferencias.md).

A [separate obstruction](notes/153/ramas.md) concerns integer encodings $Rx+y$ on a common $p$ by $p$ grid, with $p$ prime and $R\ge p$. Assume a branch of at least $\alpha p$ points on one parabola modulo $p$, with fixed $\alpha>0$. Suppose for every fixed $\varepsilon>0$ a bounded number of parabolas covers all but $\varepsilon p$ marks for all sufficiently large $p$. The mean squared gap diverges even for arbitrary subsets of the parabolas, including [different curvatures](notes/153/curvaturas.md). See also [projective lines](notes/153/rectas.md), [projective coordinates](notes/153/cartas.md) and a [finite-cost relaxation for fixed shifts](notes/153/bernoulli.md).

## 195 · A necessary condition on each ray

Every order of $[0,N]\cap\mathbb Z$ avoiding ordered four-term arithmetic progressions has $\gg N^2$ pairs $x<y$ with $y>3.505x$, $x\ge N/50000$ and $y$ occurring before $x$, for sufficiently large $N$. It follows that an avoiding listing of all integers would have this property on **each** ray independently. The [proof](notes/195/semirrecta.md) combines a finite obstruction on 301 points with affine rescaling. The [verifier](experiments/195/check_chains.py) checks 3,000,611 binary resolutions without a SAT solver. The [search procedure](experiments/195/SEARCH.md) is optional.

For adjacent intervals of equal size, the [thresholds 20 and 26](notes/195/frontera.md) are sharp for forcing at least one comparison in an earlier interval using the order of the later one, respectively with unrestricted and odd step. If the earlier interval is in binary order, exponentially many possible continuations are required to accommodate all choices of binary preferences.

### A finite extension test for signed, one-sided enumerations

The question is whether every bijection from the nonnegative integers onto the integers contains a four-term arithmetic progression as a subsequence, allowing either sign of the step. Consider a finite prefix $P$ and a binary order $T$ which resolves comparisons at the lowest differing bit according to a preference for each residue node. Append the unused integers outside a set $V$ in order $T$, then $V$ in reverse order.

For fixed $P,T$, if any such completion avoids all four-term progressions, a unique least $V$ exists under inclusion and lies within $[-3M,3M]$ for $M=\max(\{0\}\cup\{|a|:a\in P\})$. The proof is a finite closure procedure. It also decides existence when both $T$ and $V$ may vary. For $P=(0,1,5,6)$, $V=\{2,4,10\}$ works for suitable preferences, while no division into two rays with opposite preferences works. These auxiliary orders need not have order type $\omega$. Obtaining an exhaustive nested chain of suitable prefixes would suffice for avoidance.

[Odd steps and the example](notes/195/tres-partes.md) · [All steps](notes/195/cola-finita.md) · [Earlier two-ray test by Davis](https://github.com/1337isnot1337/solved-conjectures/blob/675654f67f240d08a3d9f348ec715cf3192c9b31/research/erdos-195-signed-monotone-progressions/SPLIT-TAILS.md)

For the different model in which the free nonnegative ray in $T$ precedes the negative ray in reverse $T$, we prove a [sharp threshold](notes/195/umbral.md). In any binary residue node normalised to the integers with no negative prefix entries, the largest nonnegative prefix value in the second child is at most 8. A prefix in such a node can cover 0 through 8, but cannot cover 0 through 9. The proof uses an unbounded descent argument and [seven finite certificates](experiments/apex_check195.py) with 144 contradiction leaves. Both sharpness examples have [independent finite checks](experiments/split_exact195.py).

The [splicing lemma](notes/195/empalme.md) reduces a sufficient extension property to the single prefix $(0)$. For each fixed $A$, it would suffice to cover $[-B,A]$ for arbitrary $B$ by admissible prefixes starting at 0 with all further nonnegative entries before the negative ones, and a bound on the nonnegative entries independent of $B$. The [descent proof](notes/195/descenso.md) rules out that base property. The conditional argument records a failed strategy.

## 734 · Approximate designs for every large order

For fixed $\varepsilon>0$ and all sufficiently large $n$ there is a family of blocks on $n$ points of sizes comparable to $\sqrt n$, each size used $O_\varepsilon(\sqrt n)$ times. Two blocks have at most four points in common. Each pair of points lies in zero, one or two blocks. The points can be partitioned into groups of size comparable to $\sqrt n$ so that for each point and each group, at most a proportion $\varepsilon$ of that group violates the required pair count with this point. The constants depend on $\varepsilon$. [Construction](notes/734/dos-plantillas.md) · [Control of the exceptions](notes/734/tolerancia.md). Erdős's problem requires every pair to be covered exactly once.

### Rigidity for designs with two possible columns

Suppose $G$ is a group of order $q$, $m\asymp q$ and $f_i:G\to\{0,1\}$ for $1\le i\le m$. For each pair of rows let $t_{ij}=t_{ji}$ satisfy

$$
f_i(h)f_j(h)+f_i(t_{ij}h)f_j(t_{ij}h)=1\qquad(h\in G).
$$

Suppose each translation occurs a bounded number of times per row. At least $q/2-O(1)$ columns contain a one in every row. For the developed designs specified in the note this forces a block size of multiplicity $\Omega(n)$, incompatible with the desired $O(\sqrt n)$. An explicit family illustrates why a bounded loss in the number of columns is necessary.

The proof obtains a common approximate support from a Gram matrix bound and a tensor factorization, then uses the subgroup generated by quotients of the translations to make the conclusion exact up to a bounded error. The hypothesis on the two possible columns is an additional restriction. For earlier geometric obstructions see [López Sanz](https://github.com/llopez-s/erdos-734-sloped-designs/tree/main/projective) and [Davis](https://itsdavis.com/solved-conjectures/results/erdos-block-size-multiplicity/proof/).

[Main proof](notes/734/rigidez.md) · [Earlier logarithmic bound](notes/734/dos-opciones.md) · [Examples](notes/734/testigos.md) · [First review](notes/review-734-1.md) · [Second review](notes/review-734-2.md)

If the number of complete columns is $q/2-\ell$, then [a sharp counting argument](notes/734/constante.md) gives $\ell(m-2\ell+1)\le q/2$ for sufficiently large $q$. The [labelled examples](notes/734/etiquetas.md) explain the effect of rounding.

A [separate obstruction](notes/734/frobenius.md) holds over $\mathbb F_q$, $q=2^d$. Require every block meeting multiple rows to lie in a graph of the form $z=s x^{2^a}+c$, where $a$ belongs to a bounded list of exponents in $[0,d-1]$ and each pairwise difference of exponents is coprime to $d$. Every pair of distinct points in the plane must lie in exactly one block. The largest multiplicity of a block size then exceeds $q^{1+1/512}$ for sufficiently large $q$. This allows arbitrary fragments and has no translation assumption. The [two-size example](notes/734/mixta.md) illustrates the limits of concentration. The linear and quadratic case overlaps with [earlier work by López Sanz](https://github.com/llopez-s/erdos-734-sloped-designs/tree/main/mixed).

The [extension to arbitrary characteristic](notes/734/todos-frobenius.md) permits all $d$ exponents simultaneously in $q=p^d$, with bound $q^{1+1/2048}$ for the same exact pair coverage on the full plane. [Pencils of lines](notes/734/haces.md) and [an incidence inequality for covers](notes/734/inflacion.md) address abstract designs without field coordinates.

For abstract designs the [triangle estimate](notes/734/triangulos.md) shows that for a fixed first side of size at least $\eta\sqrt n$, the second side reveals vanishing information about any encoding of the third with $o(n)$ labels. The information about the identity of the third side nevertheless stays bounded away from zero if $M=O(\sqrt n)$. The note specifies the distribution and growth conditions.

## 864 · The proposed constant for a family of exponential constructions

Let $p$ tend to infinity through primes, let $Q\le\mathbb F_p^*$ have index $\ell=o(p^{1/12})$ and order $h$, and let $K$ be abelian of order $n=o(h)$. Suppose $G=K\times Q\times\mathbb F_p$ is cyclic of order $M$, identified with the residues modulo $M$. For an exceptional sum $s$, write $s_0$ for the $K$ coordinate of its residue. Choose $A\subset K$ with $A\cap(s_0-A)=\varnothing$ and a single branch $(i,u,\alpha_i u+\beta_i)$ for each $i\in A$, where $u\in Q$ and $\alpha_i\ne0$.

Take any set $T$ of integers in an interval of length $\lambda M$, with $\lambda$ bounded above and away from zero. For each $x\in T$, require either $x$ or $s-x$ to lie on one of the branches after reduction. If every unordered sum, including doubles, is unique except possibly $s$, then

$$
|T|\le (2/\sqrt 3+o(1))\sqrt{\lambda M}.
$$

Arbitrary deletions, individual sign choices, half-integral centres and collisions modulo $M$ are allowed. A separate modular theorem works for $\ell=o(p^{1/4})$ and describes its extremal case at fixed $K,\ell$. The restrictions on the source of the candidates do not follow from the one-exceptional-sum condition. See also the [prior analysis of specific fibre constructions](https://erdosproblems.ai/wiki/research/erdos_864/obstructions).

Read the [modular proof](notes/864/fibras.md), [integer lifting and mixing estimate](notes/864/acarreos.md) and [asymmetric extension](notes/864/asimetria.md) in this order. [Review 1](notes/review-864-1.md) · [Review 2](notes/review-864-2.md) · [Review 3](notes/review-864-3.md)

A [second approach](notes/864/singer.md) treats a Singer difference set $D$ of size $q+1$ in $[0,v-1]$ with $v=q^2+q+1$. When $0<w<v$ and $w/v\to\varepsilon>0$, deleting points to destroy all solutions of $d_1+d_2+d_3-d_4=w-v$ in $D$ requires at least $(\varepsilon/5-o(1))q$ deletions. The argument gives the proposed constant under [a condition on the magnitudes and actual diameter](notes/864/diametro.md). For a general integer Sidon set with size asymptotic to $\sqrt v$, the [exceptional-shift estimate](notes/864/desplazamientos.md) permits $o(\sqrt v)$ exceptional shifts. The [limitations](notes/864/limites.md) include an obstruction to a general enlargement argument.

Without assuming an ambient modular construction, a [necessary condition close to the known upper endpoint](notes/864/involuciones.md) forces a positive proportion of duplicated modular differences in the paired magnitudes. Two notes describe [a limitation of moment arguments](notes/864/momentos.md) and [an extension to sequences of weights](notes/864/perfiles.md). Consistency of these moments alone does not construct integer sets.

For a different model, let $G$ map onto $\mathbb F_p^*\times\mathbb F_p$ with kernel of order two, and let $D=\{(x,x):x\in\mathbb F_p^*\}$. Suppose $T\subseteq G$ projects into $D\cup(s-D)$ and has at most one repeated unordered sum in $G$. Then $|T|\le (8/5)(p-1)+O(p^{3/4})$. The [double cover proof](notes/864/doble.md) gives the golden ratio in place of $8/5$. The [additional correlation](notes/864/quinta-arista.md) gives the stated improvement. This hypothesis concerns modular sums.

For templates $A,B$ in the product of an interval of length $L$ with a finite abelian group carrying uniform probability, if $A+A$, $A+B$ and $B+B$ are disjoint, then the [template bound](notes/864/ranuras.md) gives $|A|+|B|\le 2L/3$ in the measurable case. Both sets must be nonempty. There is a sharp boundary correction for discrete intervals.

The [weighted template](notes/864/intensidades.md) allows a weaker restriction on mixed sums. In another modular model with two exponential branches in opposite classes modulo three, we analyze [a third class without opposite pairs](notes/864/tercera.md) and prove a [bound of $4/\sqrt5$ in units of $p$](notes/864/pares-ordenados.md) when this third class has at least $\varepsilon p$ points. The estimates for [directions](notes/864/direcciones.md) and [points on one irreducible curve](notes/864/curvas.md) allow opposite pairs under geometric restrictions. All three classes use the ambient group specified in those notes.

## Further results and limitations

* **153.** There are restrictions on [polynomial](notes/153/polinomios.md) and [exponential](notes/153/exponenciales.md) constructions and on [packing translates of quadratic graphs](notes/153/derivadas.md). The notes on [traces](notes/153/traza.md), [joint moments](notes/153/caos.md) and [phases](notes/153/fases.md) test how much the moment constraints alone can imply.
* **195.** [Simultaneous inversions](notes/195/simultaneas.md) link the two rays under a sparsity hypothesis. In the [second-ray prefix model](notes/195/segunda.md), covering the first $m$ indices of that ray alone forces radius at least of order $m^2$ and length at least of order $m^{2\log_2\phi}$, where $\phi$ is the golden ratio. The later [descent argument](notes/195/descenso.md) rules out unbounded coverage in this model. The [review](notes/review-195-10.md) excludes even the first 35 indices.
* **734.** [Exchanging corners of rectangles](notes/734/esquinas.md) gives spectral restrictions on any exact solution. The [weighted](notes/734/pesos.md) and [median](notes/734/medianas.md) arguments explain a [limitation](notes/734/banda.md) of using only the row and column subspace. The [finite example](notes/734/experimento-esquinas.md) checks inertia counts in a separate model.
* **864.** The [span algorithm](notes/864/tramos.md) addresses finite symmetric examples. The [stability argument](notes/864/estabilidad.md) and [sixth moment](notes/864/energia.md), with a [refinement](notes/864/soporte.md), give necessary conditions near the upper endpoint. They do not exclude that endpoint.

## Quantitative obstruction to opposite binary orders

The [counting argument for 195](notes/195/masa.md) applies to any finite set $S$ containing the integers from $-m$ through $m-1$. For every order $T$ on integer labels defined by independent priorities in the binary residue tree, there are $\gg m^2$ pairs $a<b$ in $S$ with $a<_T b$ for which

$$
 3a-2b<2a-b<0\le 2b-a<3b-2a
$$

and all four displayed continuations are outside $S$. The proof also allows holes and remote labels. The statement is independent of the order in which the labels of $S$ were visited. If $S$ is the set of a prefix of a hypothetical four-free enumeration, this forces at least that many future comparisons to disagree with $T$ on the right or its reverse on the left. An unrestricted continuation can mix the residue classes. See the [finite set proof](notes/195/mixto.md), [review](notes/review-195-13.md), [finite control](experiments/195/mass.py) and [related priority results by Ledesma Márquez](https://erdosproblemaday.com/submission/vgyc36). We do not claim an improvement over his exact coverage thresholds for the additional priority rules studied there.

The [two-child argument](notes/195/dos-hijos.md) localizes quadratically many of these pairs among those **already separated by the first** $\log_2\log_2(R/K)+O(1)$ **bits**, where $R=\max_{v\in S}(1+|v|)$ and $K$ is the scale of the occupied central interval. The [depth examples](notes/195/profundidad.md) show this precision is optimal up to a bounded additive error for unordered sets. The [translation step](notes/195/traslaciones.md) first fixes the source class at the enlarged modulus. See the [finite tests](experiments/195/depth.py).

## Construction attempts and limitations

* **153.** [Digital memory](notes/153/digitos.md), [quadratic control digits](notes/153/tres-cifras.md) and [rounding smooth profiles](notes/153/curvas-suaves.md) restrict three possible ways of building examples. The [ordered group construction](notes/153/lexicografico.md) permits freedom that does not directly transfer to the integers.
* **734.** The [diagonal obstruction](notes/734/diagonales.md) explains why one cannot impose exact coverage within the indicated class of additive templates. The [sphere construction](notes/734/esfera.md) addresses the margins only.
* **864.** [Mixing on Singer sets](notes/864/mezcla-singer.md) permits [arbitrary heights](notes/864/alturas.md) under the stated residue hypotheses. Separate notes treat [two mixed branches](notes/864/ramas-mixtas.md) and near-full occupation for [Ruzsa](notes/864/altura-paridad.md) and [Singer](notes/864/paridad-singer.md). A [three-pair inequality](notes/864/tercera-pareja.md) proves the conjectured constant in those two models for profiles with nonnegative integrated covariance. The [profile checks](experiments/864/covarianza.py) illustrate the limitation of the sign hypothesis. The unrestricted upper bound is still open.

## Reproduction and provenance

From the repository root run `python3 check.py` with Python 3.10 or later and assertions enabled. The scripts check finite examples, the numerical certificate for 153, the branching proof for 195 and intermediate identities. The asymptotic estimates rest on the written proofs. No network access is required once dependencies are installed. Use the options above to include the computer-assisted results for eight sets, the nine-vertex game and perfect B-colourings. The optional searches use C++ and in some cases Z3.

Daniel Alegria Lino commissioned and directed the search. OpenAI Codex (GPT-6) and GPT-6.3 Astra agents with high reasoning effort carried out the literature searches, mathematical development, drafting, coding, testing and adversarial readings. A different agent reviewed each argument from the one that developed it. The reports refer to the drafts they read. [Corrections](REVIEW.md) identify the changes incorporated here. These are same-family AI checks. Formal verification covers only the statements identified in the four scope notes. No independent human refereeing or certification of priority is claimed.

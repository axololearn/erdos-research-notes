# Partial results on four Erdős problems

Daniel Alegria Lino · 29 December 2026 · Research notes for external review

For problem 153 we give a universal numerical bound. Other results cover special cases or give necessary or sufficient conditions. **The general questions remain open in this work.** The proofs, review reports and corrections are in Spanish. The verifiers use Python's standard library. Optional searches use C++17 or C++20 and, for problem 195, Z3.

| Problem | Main argument | Checks |
| --- | --- | --- |
| [153. Squared gaps in a Sidon sumset](https://erdosproblemaday.com/problem/153) | [A universal lower bound of 30.672](notes/153/extremos.md) | [Endpoint certificate](experiments/153/extremos/check.py) and [additional calculation](notes/review-153-18.md) |
| [195. Progressions in a permutation of the integers](https://erdosproblemaday.com/problem/195) | [Large inversions on each ray](notes/195/semirrecta.md) and [opposite binary orders](notes/195/masa.md) | [Resolution certificate checker](experiments/195/check_chains.py) |
| [734. Repetition of block sizes](https://erdosproblemaday.com/problem/734) | [Approximate designs for every large order](notes/734/tolerancia.md) | [Incidence counts](experiments/734/dos_plantillas.py) |
| [864. At most one repeated sum](https://erdosproblemaday.com/problem/864) | [Exponential fibres in integer intervals](notes/864/asimetria.md) | [Finite groups](experiments/864/fibras.py) and [integer lifts](experiments/864/acarreos.py) |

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

From the repository root run `python3 check.py` with Python 3.10 or later and assertions enabled. The scripts check finite examples, the numerical certificate for 153, the branching proof for 195 and intermediate identities. The asymptotic estimates rest on the written proofs. No external package or network access is required.

Daniel Alegria Lino commissioned and directed the search. OpenAI Codex (GPT-6) and GPT-6.3 Astra agents with high reasoning effort carried out the literature searches, mathematical development, drafting, coding, testing and adversarial readings. A different agent reviewed each argument from the one that developed it. The reports refer to the drafts they read. [Corrections](REVIEW.md) identify the changes incorporated here. These are same-family AI checks. No independent human refereeing, proof-assistant verification or priority certification is claimed.

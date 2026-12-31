# Machine-checked statements

These files prove selected finite statements associated with open Erdős problems. See the coverage notes for [151](../notes/151/lean.md), [153](../notes/153/lean.md), [195](../notes/195/lean.md), [600](../notes/600/lean.md) and [644](../notes/644/lean.md). The number of declarations includes short auxiliary lemmas. None of the full open problems is proved here.

For [475](../notes/475/lean.md), the reductions for 59 and 67 are conditional on a finite family of ordering claims. The coverage of those families is checked separately in C++.

For [295](../notes/295/lean.md), formal coverage includes the prefix exchange, finite charging inequalities, recurrence bounds and arithmetic of the list-size estimate. The analytic inputs and the application to harmonic sums remain in the written proofs.

For [19](../notes/19/lean.md), Lean checks the two rectangles and simultaneous rematching from Hall's theorem, several counting steps, the numerical reduction to two equality cases and contradictions given the local agreement and witnesses. The passage from a geometric precolouring to all of those hypotheses remains part of the written argument.

The [new palette lemma for 19](../notes/19/paleta.md) includes a proof of bipartite edge colouring from Hall's theorem. For [761](../notes/761/lean.md) the verified statements include the discrete adjacency test and an induced forest criterion. For [835](../notes/835/lean.md) they include the numerical contradiction from the normalized local counts and mixed-core assumptions. The individual notes specify the remaining written arguments.

For [pairs and triples on fifteen points](../notes/19/lean.md), Lean proves the implication from a nonzero coefficient of an incidence polynomial to a proper list colouring, and verifies several inequalities behind the colour budgets. The finite enumerations, the combinatorial reductions and the overall EFL statements have not been formally verified.

For [149](../notes/149/lean.md), the formal checks include a finite sum comparison for the colour budgets, the two-triangle contradiction given the local counts and estimates for the Hall argument. For [128](../notes/128/lean.md), they include bounds for the two layers, selection of a good edge from the counting inequalities, and estimates about the remaining vertices. The overall colouring, geometric and graph reductions and the rational interval programs are outside Lean.

For [64](../notes/64/lean.md) the formal checks include graph and packing lemmas and local bounds. For [107](../notes/107/lean.md) they include the tree bound for a five-point cup. For [149](../notes/149/torneo.md) they include the tournament reduction and weight transfer in P149Tournament. The graph conclusions, the geometric and SAT reductions and the C++ enumeration have no complete formal proof here.

For [982](../notes/982/lean.md) P982Grid contains an interpolation bound, the two-to-one counting step, a finite-order automorphism argument and inequalities for the angular grid. For [149](../notes/149/estrellas.md) P149Cut verifies numerical bounds for Hall obstructions, lists and exceptional colors. These are partial checks. The graph constructions, geometry, C++ search and interval programs have no complete Lean verification here.

For [23](../notes/23/lean.md) the checks include the table of sixteen independent sets with distinct indices and the weighted Grötzsch example. For [167](../notes/167/lean.md) they include combinatorial and arithmetic lemmas for triangles, block states and Cayley labels. For [580](../notes/580/lean.md) they include the choice of a second position, simultaneous moves of independent blockers and the last incidence bounds. These checks do not formalize the full notes.

For [1192](../notes/1192/lean.md) the checks include finite field, energy and arithmetic lemmas. [P1192Flow](Erdos/P1192Flow.lean) verifies algebraic steps of the effective estimate and the final inequality of the asymptotic estimate. The analytic and probabilistic proofs are written arguments outside Lean.

For [uniform projections](../notes/1192/rectas.md), [P1192Planes](Erdos/P1192Planes.lean) checks the weighted rectangle inequality and the algebra in the variance argument for planar components. Interpolation, geometry and point counts are written proofs.

Additional Lean checks are indexed by [problem 23](../notes/23/lean-signos.md), [problem 475](../notes/475/lean.md) and [problem 580](../notes/580/lean.md). They cover specified identities, bounds and finite steps. The graphon approximation, the enumeration through 251 and the full tree embedding arguments are not formalized.

Additional checks are described for [107](../notes/107/lean.md), [128](../notes/128/lean-local.md) and [982](../notes/982/monge-lean.md). Further formal steps for 982 accompany the [rank](../notes/982/rango.md) and [rotation](../notes/982/rotacion.md) arguments. The statements proved in Lean cover only parts of these arguments.

Further checks are described for [64](../notes/64/lean.md), [810](../notes/810/lean.md) and [835](../notes/835/lean.md). The full passage from a simple 5-regular base to a cycle in its pentagonal truncation is formalized. For intersecting pentagons Lean checks the calendar tables and the length calculations. The decomposition and reconstruction in that more general setting are on paper.

See the additional [hexagon checks](../notes/64/lean.md), [cycle-set calculations](../notes/84/lean.md), [two-star positions](../notes/778/dos-estrellas.md) and [column responses](../notes/778/columnas.md). These formal arguments address selected component lemmas.

See [interval translations and numerical cutoffs](../notes/470/lean.md) and [order restrictions](../notes/195/lean.md). The finite searches and the complete pen-and-paper proofs are outside these Lean statements.

For 461 see [the finite inversion, mixture and factorial test](../notes/461/lean.md). For 470 see [exact subset sums for 1155](../notes/470/lean.md). The asymptotic and additive arguments are on paper. For 64 the [new list lemma](../notes/64/lean.md) assumes the existence of an unavoidable list.

## Edition 45

See [44](../notes/44/lean.md), [261](../notes/261/lean.md) and [616](../notes/616/lean.md) for the scope of each proof. These modules check individual results and steps. The 50 million sweep runs separately in C++. The estimates on curves, asymptotic arguments and full hypergraph comparison are not certified end to end in Lean.

## Edition 46

The [312 guide](../notes/312/lean.md) describes the algebraic and finite parts, including growth under multiplication of subspaces. For 635 see [height §5](../notes/635/puros.md), [endpoints §4](../notes/635/extremos.md), [search §4](../notes/635/estados.md) and [triples](../notes/635/triples.md). Lean checks selected steps and finite certificates. Neither asymptotic result is fully formalized.

## Edition 47

See [243](../notes/243/lean.md), [635 §8](../notes/635/impuro.md) and [839](../notes/839/lean.md). Verification covers selected algebraic, counting and finite statements. The tail estimates, path classification and infinite constructions remain on paper.

## Edition 48

See [963](../notes/963/lean.md), [667](../notes/667/lean.md) and [1146](../notes/1146/comprobaciones.md). Lean checks selected counting, recurrence and averaging steps. The finite classifications, graph constructions, Diophantine estimates and asymptotic conclusions are outside these modules.

## Edition 49

See [1146](../notes/1146/control.md) for the finite summation and separation statements and [963](../notes/963/lean.md) for selected steps in the obstruction. The Diophantine inputs, asymptotic estimates and construction of the full family remain on paper.

## Edition 50

See [1146 §6](../notes/1146/acoplamiento.md) for exact uniformity from bit flips and the interval estimate. For [1210](../notes/1210/lean.md) the formal part covers two finite inequalities for the variance and the finite matrix correction for unit distributions. The analytic estimates and the two main arguments remain on paper.

## Edition 51

The new formal parts cover [51 valuation identities and list bounds](../notes/51/control.md), [719 inequalities, triple sums and the comparison of two orientations](../notes/719/lean.md), [963 parity and cost](../notes/963/lean.md) and [667 positive correlation](../notes/667/lean2.md). The linked notes identify the steps still on paper.

## Edition 52

The new modules check [the exchange of prime factors, marked moments and margins](../notes/51/alcance.md) and [a tournament calculation and two saving criteria](../notes/719/lean2.md). The analytic inputs, the selections of primes and the random constructions remain on paper.

## Edition 53

The new [719 modules](../notes/719/lean2.md) check algebraic estimates and the propagation to higher ranks conditional on the initial covering bound. Establishing that initial case uses the written argument, external inputs and Python. For 51 the [finite lemmas](../notes/51/topes.md) concern incidences, valuations and the factorial construction. Sieve estimates and asymptotics remain on paper.

## Edition 54

The [transfer module](../notes/51/control2.md) verifies finite grouping, selection, interval bounds and a product identity. For 238 see the [formal scope](../notes/238/lean.md) of the norm, run-length, moment and affine-copy arguments. The sieve inputs, asymptotic assertions and applications remain on paper.

## Edition 55

The [crossing module](Erdos/P357Cross.lean) proves the weighted accounting and the global estimate **given** a local prefix inequality. Two separate C++ programs verify the finite case used in the proof. That computation is outside Lean. The [control note](../notes/357/control.md) details which algebraic and interval steps of the other partial results are formalized.

## Edition 56

The scope notes for [1200](../notes/1200/lean.md), [467](../notes/467/lean.md) and [85](../notes/85/lean.md) distinguish the formal lemmas from the analytic and combinatorial arguments on paper. For 357 see [P357Exp](Erdos/P357Exp.lean) for the incidence estimate with short differences and [P357Lift](Erdos/P357Lift.lean) for several finite steps in lifting the row data. The Fourier and interpolation arguments are on paper.

## Edition 57

The [scope note](../notes/317/lean.md) records the finite steps formalized for interpolation, divisibility, grids, simultaneous row minima and correction by a pair of reciprocal terms. The probability limits, prime estimates and the complete assembly of the proofs are on paper.

## Edition 58

See the [three-cut scope](../notes/317/lean-ternas.md) for digit costs and algebra. P749, P749Hardy and P749Shift concern finite steps in counting, summation and transfer. The asymptotic arguments and the conditional existence implication are paper proofs.

## Edition 59

[P749Circle](Erdos/P749Circle.lean) relates uniform caps before and after rounding and proves a transfer estimate. [P749Cover](Erdos/P749Cover.lean) proves the obstruction of twelve points over the real unit interval including the rational certificates. The sufficient criterion uses analytic arguments on paper. See also the partial coverage for [273](../notes/273/lean.md) and [1206](../notes/1206/lean.md). The C++ searches and the stochastic analysis are outside Lean.

## Edition 60

See the exact scope for [158](../notes/158/lean.md) and [1056](../notes/1056/lean.md). Selected identities and combinatorial steps were formalized. The incidence estimates, distribution of phases and asymptotic conclusions use paper proofs.

## Edition 61

See [454](../notes/454/lean.md) for local counting, contraction and sequence lemmas. For 677 [P677Critical](Erdos/P677Critical.lean) proves the degree loss given two unmatched roots, double multiplicity from critical factors, radical inequalities and exponent arithmetic. [P677Local](Erdos/P677Local.lean) and [P677Symbols](Erdos/P677Symbols.lean) treat local permutations, matrix extension and symbol identities. The [other notes](../notes/677/balance.md) specify the scope of the remaining four modules. The abc theorem is an external input. The global arguments on densities, heights, local signs and critical values are paper proofs.

## Edition 62

See [963](../notes/963/lean.md), [635](../notes/635/raiz.md), [25](../notes/25/lean.md) and [719](../notes/719/lean3.md) for scope. In particular [P963Profile](Erdos/P963Profile.lean) refutes a list of 1869 explicit clauses of the profile formula. Its automatically generated projections for those clauses and 59 blocks count in the declaration audit. The proof that every mathematical counterexample produces such a valuation uses the paper arguments and separate calculations. None of the general Erdős statements is claimed here.

## Edition 63

See the scope notes for [616](../notes/616/lean2.md), [839](../notes/839/lean.md), [461](../notes/461/lean.md) and [25](../notes/25/lean.md). [P839Types](Erdos/P839Types.lean) covers the four residue conditions and running rounding. [P839Gaps](Erdos/P839Gaps.lean) covers an internal gap bound and phase separation in §7. The new modules verify selected finite and algebraic steps only. In particular the extra omission argument, the construction avoiding polylogarithmic lengths, the estimates by Jordan weights and the asymptotic statements on congruences are paper proofs.

## Edition 64

[P635Powers](Erdos/P635Powers.lean) and [P635Band](Erdos/P635Band.lean) cover sixteen arithmetic and accounting lemmas. The asymptotic matching theorem remains a paper proof. See the scope notes for [195](../notes/195/lean3.md), [1210](../notes/1210/lean2.md) and [25](../notes/25/lean.md). [P357Return](Erdos/P357Return.lean) covers selected steps in the quadratic construction bound. None of the full catalogue problems is formalized as solved.

## Reproduce the checks

With Python 3.10 or later and Lean's elan toolchain manager installed, start in this directory. The manifest pins Mathlib to commit b19a33db3379b26e9dd8e640ee93c4f0548fca0a and the toolchain file selects Lean 4.37.0. A first run needs network access to fetch the toolchain, the dependencies and prebuilt Mathlib files. The cache command is optional if you build the dependencies from source.

```sh
lake exe cache get
python3 verify.py
```

The script checks that every source file under Erdos is explicitly imported, builds the library, runs [Audit.lean](Audit.lean), then replays the project modules with Lean's leanchecker. The audit rejects new axioms and checks the transitive dependencies of **all** project constants, including private helpers. It permits only the standard axioms propext, Classical.choice and Quot.sound. The count printed by the audit only includes public named theorems. For the individual dependencies run `lake env lean Audit.lean` after building.

The development checks used the pinned toolchain and a local copy of the dependencies with their cached build products. The replay checks project declarations against that environment. It does not rebuild the compiler or recheck all of Mathlib. Checking the correspondence with a written argument, deciding historical priority and assessing a conjecture's status require separate work.

Two modules for 195 contain proof terms generated from finite deductions. The generator, input files and comparisons appear in the [reproduction instructions](../notes/195/lean.md#reproducción). No external SAT solver is needed to check the Lean files. To start reading without generated deductions, see [the definitions for orderings](Erdos/P195Listing.lean) and [the existence theorem for transversal witnesses](Erdos/P644Complete.lean).

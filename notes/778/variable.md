# Uniform deviation below the transition in the Waiter–Client degree game

Research note for external review, 29 December 2026. This combines the [stopped weights](constante.md) with [offers involving few candidates](transicion.md). The model and the initial equal-score strategy are from [Krivelevich and Trumer](https://arxiv.org/abs/1807.11109). The game is auxiliary to [Erdős 778](https://erdosproblemaday.com/problem/778).

## 1. Result

Let G be any simple d-regular graph on n vertices. In each round Waiter offers $Q=q+1$ unused edges, Client takes one, and Waiter takes the others. Any residue of fewer than Q edges goes to Waiter. Write $D_q(G)$ for the largest degree of Client's final graph under optimal play, with Waiter maximizing it and Client minimizing it. Write $h=\log n$ and assume that $q\ge1$ is an integer with $q h=o(d)$. Uniformly over these graphs and biases,
$$
 \begin{aligned}
 R&=\log(n\sqrt{q/d}),\\
 QD_q(G)&=d+\sqrt{2qdR}
               +O\left(qh+\sqrt{qd/h}\log h\right).                   \tag{1}
 \end{aligned}
$$
In particular for $K_n$ the main term beyond $n-1$ in $QD_q(K_n)$ is $\sqrt{qn\log(nq)}$, with relative error tending to zero. For $q=n^{a+o(1)}$, $0\le a\le1$, subject to the stated hypothesis, the coefficient of $\sqrt{qn\log n}$ tends to $\sqrt{1+a}$. All logarithms are natural.

## 2. Client

Use the proof of [the fixed-bias upper bound, §§2–5](constante.md#2-pesos-y-estados-de-un-turno), with the following parameters
$$
          \lambda=\sqrt{2R/(qd)},\quad T=n\sqrt{q/d}\,h^4 .
$$
Here $h/2\le R\le h$ for large n and $q\lambda=o(1)$. We detail the dependence on q. For $|q u|\le 1/2$ and $Y=q$ with probability $1/Q$, $Y=-1$ otherwise, we have
$$
        \psi(u)=\log\mathbb E e^{uY}
                 =qu^2/2+O(q^2|u|^3).
$$
This follows by Taylor expansion using $\mathbb E Y=0$, $\mathbb E Y^2=q$ and $\mathbb E|Y|^3\le q^2$. In particular $0<\beta=\psi(\lambda)/\lambda<1$ eventually.

In that proof the exact multipliers for Client's choices hold for every q. In an offer covered by active vertices, a possible increase at the inactive secondary endpoint j of the selected edge is at most $O(Mq\lambda W_j)$, where $M=O(h)$ is the number of copies. At the first putative crossing of $2nM$ the ratio of all such costs to $nM$ is therefore
$$
                 O(q\lambda n M^2/T)=O(h^{-3/2}).
$$
This uses only simplicity of G, since a given active representative can have any other vertex as a secondary endpoint at most once. There are at most $k=2nM/T=O(\sqrt{d/q}\,h^{-3})$ vertices that ever reached T. The subset-sum estimate there uses $4Q$ as the coefficient of $j(2k-j)$ and allows a single increment of q. With the actual integer count of these vertices in that estimate, this gives
$$
 Q D_q(G)-d\le \lambda^{-1}\log(2MT)+O(q(1+k))+\beta d .
$$
Since $\beta d=qd\lambda/2+O(qh)$, this proves the desired upper bound. This part applies also to graphs of maximum degree d for the maximum over vertices of $Qd_{\rm Client}(v)-d_G(v)$.

## 3. How to group an arbitrary offer size

Choose $b=\lfloor n/(5h)\rfloor$ candidates with at least $d(1-1/h)$ neighbours outside the candidate set at every candidate, as in [the regular graph argument, §4](regulares.md#4-cota-inferior-con-ofertas-en-grafos-regulares). Equivalently, sample $\lfloor n/(2h)\rfloor$ vertices. Conditional on sampling a vertex, its expected number of sampled neighbours is at most $d/(2h)$. By averaging and Markov's inequality at least b vertices in some sample have at most $d/h$ such neighbours. Keep b of them. Each candidate has its own disjoint list of edges to noncandidates.

Use the integers
$$
         g=\min(Q,\lceil h^2\rceil),\qquad
         r=\left\lfloor\frac{dg}{Q}(1-3/h)\right\rfloor .
$$
There will be r stages, each candidate used at most once per stage. In each full block of g candidates, offer edges only from their lists. Use either $\lfloor Q/g\rfloor$ or $\lceil Q/g\rceil$ edges per member, giving one extra edge to exactly $Q\bmod g$ members when this remainder is nonzero. Whichever edge Client chooses, precisely one member receives a Client edge.

If a vertex has participated in a blocks and used w edges of its list, let $E=w-aQ/g$. We may always arrange
$$
                              E\le 2\sqrt{rh}.                         \tag{2}
$$
For $g=Q$ the error is zero. Otherwise put $\theta=\sqrt{h/r}$, which tends to zero. At each offer choose the members receiving an extra edge so as to minimize the sum of $\exp(\theta E-\theta^2 a)$ over candidates after the assignment. This change is independent of Client's choice. If instead the extra edges were assigned to a uniform subset of the prescribed size, the change X in each participating E would have mean zero and $|X|\le1$. For small $\theta$, $\mathbb E e^{\theta X}\le1+\theta^2\le e^{\theta^2}$ by Taylor's formula. Thus the minimum never increases the sum, initially b. This proves (2) for every prefix.

In particular there are enough edges for the rule. For $Q>g$ we have $g=\lceil h^2\rceil$, $d/(qh)\to\infty$ and
$$
          \sqrt{rh}/(d/h)\le \sqrt{g h^3/(Qd)}=o(1).
$$
Consequently $rQ/g+2\sqrt{rh}\le d(1-1/h)$ eventually. This argument can be applied to the numerical assignment before actually taking the edges, so feasibility is inductive. Also $\sqrt{rh}=O(\sqrt{qd/h})$ when $Q>g$, since $g h^2/(qQ)=O(1)$ then.

## 4. A virtual walk

Write $p=g-1$. In this section p is an integer, not a probability. Give a candidate virtual score $g j-a$ after a blocks with j Client edges. Within a complete block with equal initial virtual scores, one gains p and the others each lose one. As in [the equal-score process](ofertas.md#2-candidatos-y-barreras), stop a candidate upon crossing an upper or lower barrier. In each stage group the remaining candidates by virtual score and use all complete blocks in each group. Leave the fewer than g remaining candidates per score unused for that stage.

For a sufficiently large absolute constant A choose integer barriers H and $-L$ by
$$
 H=\left\lceil\sqrt{2pr(R-10\log h)}-Aph\right\rceil,\qquad
 L=\left\lceil3\sqrt{prh}\right\rceil .
$$
Note $r/(ph)\to\infty$. In particular H is positive for large n. Let $P_s(x)$ be the probability of hitting or overshooting H before reaching $-L$ or below and within s steps of a walk started at x, moving by p with probability $1/g$ and by $-1$ otherwise. Count successes already stopped with weight one. With s stages remaining the sum of $P_s$ over the candidates is preserved by each complete block when s decreases by one, by the recurrence for this walk. For the skipped candidates at x, the loss is at most $p(P_s(x)-P_{s-1}(x))$, nonnegative by monotonicity. Summing over s first, the loss is at most p at each interior x. Thus at least
$$
                     bP_r(0)-p(H+L-1)                               \tag{3}
$$
candidates hit H. This argument uses no randomness of Client's play.

## 5. Uniform tail bound

Write $S_r=gZ-r$ where $Z$ has binomial law with r trials and success probability $1/g$. For every integer j with $H\le s=gj-r\le H+\sqrt{pr/h}$ Stirling's formula gives
$$
 \Pr[Z=j]\gg \sqrt{p/r}\exp\left(-\frac{s^2}{2pr}
                                       -C\frac{|s|^3}{pr^2}\right)   \tag{4}
$$
with absolute constants. Indeed $j/r=(1+s/r)/g$ and $s/r=o(1)$ uniformly. The binary relative entropy in the binomial exponent has third derivative bounded by $O(g^2)$ on the segment between $1/g$ and $j/r$. Its quadratic term times r is $s^2/(2pr)$. Both j and $r-j$ tend to infinity and the Stirling prefactor is comparable to $\sqrt{p/r}$.

The error in the exponent of (4) is $O(\sqrt{p/r}\,h^{3/2})$. Subtracting $Aph$ from $\sqrt{2pr(R-10\log h)}$ reduces the quadratic exponent by at least $cA\sqrt{p/r}\,h^{3/2}$ for an absolute $c>0$ once n is large, since $ph=o(\sqrt{prh})$. The rounding and the width $\sqrt{pr/h}$ cost $O(1)$ in the quadratic exponent. Choose A to absorb the cubic error. There are $\gg\sqrt{r/(ph)}$ eligible values of j, so
$$
                \Pr[S_r\ge H]\gg e^{-R} h^{19/2}.
$$
The probability of crossing the lower barrier by time r is at most $\exp(-(9/2+o(1))h)$. In fact use the nonnegative martingale $\exp(-u S_j-j\psi_p(-u))$ stopped at the first such crossing or r, with $u=L/(pr)$ and $\psi_p$ defined as in §2 with p in place of q. Then $pu=o(1)$ and $rp^2u^3=o(h)$, giving the claim. Subtraction bounds $P_r(0)$ from below by a constant times $e^{-R}h^{19/2}$. Hence
$$
 bP_r(0)\gg\sqrt{d/q}\,h^{17/2},\qquad
 p(H+L-1)=O(\sqrt{d/q}\,h^{9/2}).
$$
The second bound uses $p\le g\le 2h^2$ and $r\le dg/Q$. Expression (3) is positive.

## 6. Return to the real scores

At a candidate that reaches H, the real score $Qj-w$ is at least $(Q/g)H-E$. Waiter now offers every possible full block of Q remaining incident edges at this vertex. Each block contributes zero to its score, and at most q more incidences can be lost in the rest of play.

Finally
$$
 \left(\frac Qg\right)^2pr
        = dQ(1-1/g)(1+O(1/h))=dq(1+O(1/h)).
$$
For the first equality the floor in r gives a relative error $O(Q/(dg))=O(1/h)$, and for the second either $g=Q$ or $1/g=O(h^{-2})$. Together with (2), the zero error when $g=Q$, and $(Q/g)ph\le Qh$, this proves the lower side of (1). $\square$

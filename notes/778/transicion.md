# The transition constant in the Waiter–Client maximum degree game

Research note for external review, 29 December 2026. This concerns [Question 5.3 of Krivelevich and Trumer](https://arxiv.org/pdf/1807.11109#page=24), arising here from work on [Erdős 778](https://erdosproblemaday.com/problem/778). The two games have different rules. The present argument is independent of the [fixed-bias estimate](constante.md).

## Theorem

On the edges of $K_n$, Waiter offers $Q=q+1$ previously unoffered edges each round. Client selects one and the others go to Waiter. Any final residue of fewer than Q edges goes to Waiter. Waiter maximizes and Client minimizes the maximum degree in Client's graph. Denote its value by $D_q(n)$.

For any sequence of integer biases such that $q\sim t n/\log n$ with $0<t<\infty$ fixed,
$$
              D_q(n)=(c(t)+o(1))\frac n{q+1},\qquad
                  c(t)\log c(t)-c(t)+1=t,\quad c(t)>1 .             \tag{1}
$$
All logarithms are natural. In particular $c(1)=e$. The function $I(c)=c\log c-c+1$ is continuous and strictly increasing from zero to infinity on $[1,\infty)$.

The idea for the lower bound is to use many edges at a single candidate vertex per offer. Thus, although the offer size has order $n/\log n$, only a power of $\log n$ candidates need to have identical scores. This controls the rounding losses in the equal-score process of [Krivelevich and Trumer, §3.2](https://arxiv.org/pdf/1807.11109).

## Upper bound

For $a>0$ put $u=(e^a-1)/Q$. If vertex v has Client degree $j_v$ after $r_v$ incident edges were offered, give it weight
$$
                          e^{a j_v}(1+u)^{-r_v}.
$$
When s offered edges touch v, the expected multiplier of its weight for a uniform choice is $(1+su)/(1+u)^s\le1$. Client can always choose an edge for which the sum of all weights does not increase. At the end the sum is at most n. Since $r_v\le n-1$, for every v
$$
             a j_v\le\log n+(n-1)\log(1+u)
                       \le\log n+(n/Q)(e^a-1).
$$
Set $a=\log c(t)$ and use $(Q/n)\log n=t+o(1)$ to obtain the upper side of (1).

## Lower bound

Fix $1<c<c(t)$. Put $b=\lfloor n/\log n\rfloor$, $g=\lceil(\log n)^2\rceil$, $r=\lceil Q/g\rceil$ and $T=\lfloor(n-b)/r\rfloor$. Choose b candidate vertices and reserve for each candidate its edges to all noncandidates. These lists are disjoint. We have $Q\ge g$ for large n and
$$
                T/g\sim n/Q\sim (\log n)/t,\qquad T=O_t((\log n)^3).
$$
Run T stages. At the start of a stage, group candidates by their current Client degrees j. Split each group into blocks of g and a remainder of size less than g. Use one offer per complete block, with either $\lfloor Q/g\rfloor$ or $\lceil Q/g\rceil$ fresh edges from each member's list so that the total is Q. No candidate is used more than once at a stage and $Tr\le n-b$, so these offers are legal. The members of a block go from g copies of j to one copy of $j+1$ and $g-1$ copies of j, regardless of which edge is selected. Candidates left over stay put.

Write $K=\lceil c n/Q\rceil$ and let
$$
      P_s(j)=\Pr[j+\operatorname{Bin}(s,1/g)\ge K].
$$
With s stages remaining sum $P_s(j)$ over all candidates. In a complete block the sum is preserved by the binomial recurrence. At each stage the total loss at the remainders is bounded by $g(T+1)$ because $0\le j\le T$ and the summands are in $[0,1]$. Thus the final number having Client degree at least K is at least
$$
                    bP_T(0)-gT(T+1).                                \tag{2}
$$
The binomial here is a deterministic counting device and makes no assumption about how Client plays.

To see that (2) is positive, put $\mu=T/g$ and note $K/\mu\to c$. In the binomial probability at K, use
$\log (T)_K=K\log T+O(K^2/T)$ for the falling factorial,
$\log K!=K\log K-K+O(\log(K+1))$ and
$(T-K)\log(1-1/g)=-\mu+O(K/g+T/g^2)$. These estimates apply since $K=O_t(\log n)$ and $K/T\to0$. They give
$$
   \log P_T(0)\ge\log\Pr[\operatorname{Bin}(T,1/g)=K]
          =-\mu I(K/\mu)+o(\log n)
          =-\big(I(c)/t+o(1)\big)\log n .
$$
As $I(c)<t$, the first term in (2) grows at least as a positive power of n. The second is only polylogarithmic. Once a candidate has degree K the remaining edges can be offered arbitrarily. This proves the lower bound for every $1<c<c(t)$ and hence (1). $\square$

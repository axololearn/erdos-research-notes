# Un segundo término para el tope en planos proyectivos arbitrarios

29 de diciembre de 2026 UTC. Prueba candidata para [Erdős 1159](fuentes.md). Usamos [la selección y el recorte por haces](haces.md) y [el empaquetamiento con plazas de control](empaquetamiento.md).

## Teorema

Para todo plano proyectivo finito de orden q suficientemente grande existe un conjunto S de puntos de tamaño
$$
              |S|=q(\log q-\log\log q)+O(q)
$$
que encuentra toda recta L con
$$
       1\le |S\cap L|\le
           \mathrm e\log q-(\mathrm e-\tfrac12)\log\log q+O(1).       \tag{1}
$$
Las constantes son absolutas y se usan logaritmos naturales. Sigue siendo una cota logarítmica.

## 1. Preparar el conjunto

Escribir $x=\log q$, $\Delta=q+1$, $v=q^2+q+1$, $K=2^{\lfloor\log_2(x/100)\rfloor}$ y fijar $\rho=4$. Elegir independientemente cada punto para T con probabilidad
$$
             p=\mu/\Delta,\qquad \mu=x-\log x+20 .
$$
Usar el recorte de [haces, §2](haces.md#2-recorte-por-cada-recta) con umbral
$$
       k_0=\left\lceil\mathrm e x-(\mathrm e-\tfrac12)\log x+A\right\rceil,
                   \qquad k=k_0+64                                   \tag{2}
$$
donde A es una constante positiva que se elegirá suficientemente grande. Se obtiene un conjunto U de tope $k_0$. Usar F, B y D como en (2) de aquella nota con $k_0$ en lugar de k.

Para cualquier $\epsilon>0$ fijo, aumentando A se consigue
$$
              \mathbb E(F+x B+D)\le\epsilon q .                      \tag{3}
$$
En efecto, para $J=|T\cap L|$ se tiene por la misma estimación binomial
$$
   \Pr(J=k_0)\ll x^{-1/2}
       \exp\{-\mu-k_0\log(k_0/(\mathrm e\mu))\}.
$$
La tangente a $y\log(y/\mathrm e)$ en $y=\mathrm e$ da $k_0\log(k_0/(\mathrm e\mu))\ge k_0-\mathrm e\mu$. Así
$$
      \mu+k_0\log(k_0/(\mathrm e\mu))\ge x-\tfrac12\log x+A-20(\mathrm e-1).
$$
Las series geométricas de la prueba de [haces](haces.md) siguen siendo válidas porque $k_0/\mu\to\mathrm e$. Esto da (3).

Sea $\mathcal H$ la familia de rectas vacías en U. Cuando $B\le q/x$, el cálculo de [haces, (5) y (6)](haces.md#2-recorte-por-cada-recta) se usa de nuevo con el evento medible en el exterior de cada recta, dando
$$
         \mathbb E[|\mathcal H|\mathbf1_{B\le q/x}]
              \le v\exp(-\mu+1)+\mathbb E F
              \le v e^{-19}x/q+\epsilon q .
$$
Fijar una constante $\gamma>0$ tan pequeña que
$$
         8\gamma e^{6(\rho-1)}\exp(256(\rho-1))<1/4
$$
y tomar $\epsilon<\gamma/10$. Por Markov, Chebyshev para $|T|$ y $K>x/200$, para q suficientemente grande existe una realización con
$$
  F\le\gamma q,\quad D\le q,\quad B\le q/x,\quad
  |\mathcal H|\le qK/16,\quad \big||T|-q\mu\big|\le q.                \tag{4}
$$
En efecto, los tres primeros fallan con probabilidad conjunta de su unión menor que $1/10$, el cuarto conjuntamente con $B\le q/x$ falla con probabilidad menor que $1/10$ y el último con probabilidad $o(1)$. Fijarla y poner $a_L=|U\cap L|$,
$$
              \Phi_0=\sum_L\rho^{a_L-k}\le F\le\gamma q.
$$
Las rectas que deben recibir plazas de control son
$$
      \mathcal J=\{L:k-a_L\le h\},\qquad
      h=\left\lceil\frac{8\log x}{\log\log x}\right\rceil.
$$
Como $h=o(\log x)$ y $k>h$, se tiene $\mathcal J\cap\mathcal H=\varnothing$ y $|\mathcal J|\le\rho^h\Phi_0\le qK/16$ para q grande.

## 2. Cubrir las vacías y controlar los excesos

Aplicar el [lema de empaquetamiento](empaquetamiento.md) a estas dos familias para obtener W. Es disjunto de U porque cada punto de W pertenece a una recta vacía. El conjunto $U\cup W$ respeta el tope k en cada recta de $\mathcal J$ por las 64 plazas reservadas. Poner $m_L=|W\cap L|$. La cota conjunta del lema implica
$$
       \mathbb E\binom{m_L}{j}\le \frac{6^j}{j!}
              \qquad (0\le j\le k+1)
$$
pues $k+1\le\lceil4x\rceil$. También da $\mathbb E|W|\le 6v/\Delta\le7q$.

En las rectas fuera de $\mathcal J$, de margen $r=k-a_L>h$, quitar de W tantos puntos como excedan el margen. Se puede hacer simultáneamente eligiendo los puntos por recta y borrando la unión de los elegidos. El número Z de puntos borrados tiene esperanza a lo sumo
$$
    \sum_{L\notin\mathcal J}\mathbb E (m_L-r)_+
        \le \sum_{L\notin\mathcal J}\frac{6^{r+1}}{(r+1)!}
        \le x^{-4}\Phi_0 .
$$
La primera mayoración usa $(m-r)_+\le\binom m{r+1}$. Para la última, $\rho^r6^{r+1}/(r+1)!$ decrece para $r\ge h$ y en h vale $x^{-8+o(1)}$ por Stirling. Denotar por $W'$ lo que queda. Cada punto de W pertenece a lo sumo a K rectas de $\mathcal H$. Así el número H de vacías en $U\cup W'$ cumple
$$
                    \mathbb E H\le8q+K\mathbb E Z\le9q.
$$

Además $U\cup W'$ tiene tope k. Para su potencial $\Phi=\sum_L\rho^{|(U\cup W')\cap L|-k}$ usar que
$$
      \rho^{|W'\cap L|}\le\sum_{j=0}^k \binom{m_L}j(\rho-1)^j
$$
por la fórmula binomial y $|W'\cap L|\le\min(m_L,k)$. Se deduce
$$
                  \mathbb E\Phi\le e^{6(\rho-1)}\Phi_0 .
$$
Por Markov existe una realización con $H\le128q$, $|W|\le64q$ y $\Phi\le8e^{6(\rho-1)}\gamma q$ simultáneamente.

## 3. Completar

La [reparación de haces, §3](haces.md#3-existencia-simultánea-y-reparación) añade un punto en cada recta todavía vacía manteniendo el tope y multiplicando el potencial a lo sumo por $1+2(\rho-1)/q$, siempre que el potencial previo sea a lo sumo $q/2$. Por la elección de $\gamma$, tras a lo sumo $128q$ pasos el potencial sigue siendo menor que $q/4$. La inducción se mantiene y se cubren todas las rectas. En (4) se perdió a lo sumo D al pasar de T a U, y las adiciones posteriores fueron a lo sumo $|W|+H$. Esto da el tamaño afirmado y por (2) el tope de (1). $\square$

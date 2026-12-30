# Un intervalo corto alrededor de cualquier centro racional de altura algo mayor

30 de diciembre UTC. [Antecedentes](frontera.md). Se amplía [franjas](franjas.md), conservando una proporción positiva. La nueva entrada es una estimación cuadrática sobre primos que integra simultáneamente en las frecuencias de Mellin y suma sobre caracteres de conductor pequeño. El peso que localiza el producto queda fuera de esa estimación.

## 1. Enunciado y reducción

Fijar $K>0$, $J\ge0$ y $\theta$ bajo las condiciones de [centro (1) o (3)](centro.md). Existen $\delta,\kappa>0$ tales que se puede tomar **cualquier** centro racional reducido $h/q$ con
$$
                    1\le q\le N^\delta,\qquad |h|\le qN^{1+\delta}.
$$
Si se elige una clase $b_p$ por primo usado hasta N, a coste recíproco total $\le K$, y los primos desviados, aquellos con $qb_p\not\equiv h\bmod p$, tienen coste $\le J$ hasta $N^\theta$ y $\le\kappa$ por encima, quedan al menos $\kappa N$ posiciones sin cubrir.

En caso contrario tomar una sucesión con N tendiendo a infinito y $\delta,\kappa\to0$. Retirar las excepciones desviadas por encima del corte, perdiendo a lo sumo $2\kappa N$ aciertos. Así $q=N^{o(1)}$, $|h|\le qN^{1+o(1)}$ y bastará probar que quedan $\gg N$ posiciones sin cubrir en la sucesión. Usaremos $L=\log N$. Llamar Q a los desviados restantes. Como en [racional §2](racional.md), se busca representar
$$
                     qn-h=\sigma c\,p_1 p_2 m
$$
con signo $\sigma$ y con $c=1$ salvo que $2\in Q$ y q sea impar, cuando $c=2$ y se retira el 2 de Q. Los tres factores deben ser coprimos con q y con todos los primos usados, incluso el dos si se retiró así. El signo se elige de modo que los valores positivos de $\sigma(qn-h)/c$, para n real en $[1,N]$, contengan un intervalo $[X,X+qN/10]$ con $qN/10\le X=N^{1+o(1)}$. Esto es posible tomando el lado más largo.

Tomar $0<\eta<1/8$ fijo tan pequeño que $\log(1/(4\eta))>K+2$. Como en franjas §1 hay $\gg L$ bandas diádicas disjuntas $(M,2M]\subset[N^\eta,N^{1/4}]$ que conservan $\gg M/L$ primos admisibles. Los primos que dividen a q son demasiado pequeños para intervenir. Fijar dos bandas buenas de escalas $M_1,M_2$, permitiendo que sean la misma, con recuentos $Z_i\asymp M_i/L$. Para $Y=X/(M_1M_2)$ se tiene $Y\ge N^{1/2-o(1)}$. Tomar m en $I=(Y/8,3Y]$.

## 2. Localización

Sea $\lambda=qN/(10X)\le1$. Ponderar cada terna por $W(\log(p_1p_2m/X))$, donde $W(u)=w(u/\lambda)$ y w es una función fija lisa no negativa, no nula, de soporte compacto en $(0,1/2)$, acotada por uno. El soporte implica que el producto está en el intervalo de §1 y para cada elección de los dos primeros factores todos los posibles valores reales del tercero con peso positivo están en I.

Usar la inversión $W(u)=\int_{\mathbb R}\widehat W(t)e^{itu}dt$ con el factor de normalización incluido en la transformada. Para todo entero fijo j positivo,
$$
        |\widehat W(t)|\ll_j \lambda (1+\lambda |t|)^{-j}.
$$
Poner $U=L^5/\lambda=N^{o(1)}$ y $H=U^2 q^2 L^{10}=N^{o(1)}$.

Para un carácter primitivo $\chi$, incluyendo el trivial de conductor uno, escribir
$$
 P_i(\chi,t)=\sum_{p\ \text{admisible en banda }i}\chi(p)p^{it},
 \qquad S(\chi,t)=\sum_{m\in I\ \text{admisible}}\chi(m)m^{it}.
$$
Afirmamos que para $\epsilon=\eta/10$,
$$
     \sum_{\chi:\,\mathrm{cond}(\chi)\le H}
       \int_{|t|\le N^\epsilon}|P_i(\chi,t)|^2dt\ll (M_i/L)^2 .     \tag{1}
$$
Y, para $|t|\le U$, en los mismos caracteres,
$$
  S(\chi,t)=\mathbf1_{\chi=1}\, A\int_I x^{it}dx
                        +o(Y\varphi(q)/q),\qquad A\asymp\varphi(q)/q.  \tag{2}
$$
El coeficiente real A, independiente del carácter y de la frecuencia, puede depender de las bandas y de los primos usados. Todos los errores son uniformes.

## 3. La estimación sobre primos

Escribir $M=M_i$ y $T=N^\epsilon$. Para un intervalo de enteros de longitud $R\ll M/T$ dentro de la banda se tiene
$$
      \sum_\chi\left|\sum_{p\ \text{admisible en el intervalo}}\chi(p)\right|^2
                                \ll (M/(TL))^2 ,                  \tag{3}
$$
con los mismos caracteres que en (1).

Usar un mayorante de [Selberg](https://kskedlaya.org/ant/chap-selberg.html). Para $Z=N^\epsilon$, poner
$$
 G=\sum_{j\le Z}\mu(j)^2/\varphi(j)\gg L,\qquad
 a_d=\frac dG\sum_{j\le Z,\ d\mid j}\frac{\mu(j/d)\mu(j)}{\varphi(j)},
 \qquad B(n)=\left(\sum_{d\le Z,\ d\mid n}a_d\right)^2.
$$
La cota de G se sigue incluso del conteo de enteros libres de cuadrados por unión sobre cuadrados $d^2$ con $d\ge2$. Así $a_1=1$, $|a_d|\le d$ y $B(p)=1$ para los primos de la banda. Por inversión y la identidad $\sum_{j\mid m}\varphi(j)=m$,
$$
 \sum_{d,e}\frac{a_da_e}{[d,e]}
   =\sum_{j\le Z}\varphi(j)\left(\sum_{j\mid d} a_d/d\right)^2=1/G .
$$
Luego la suma de B sobre el intervalo es $R/G+O(Z^4)\ll M/(TL)$.

Para caracteres distintos el producto de uno con el conjugado del otro es no principal módulo el mínimo común múltiplo de sus conductores. Sumarlo con peso B cuesta $O(Z^4 H^2)$ por expansión, pues al exigir que n sea múltiplo de $[d,e]$ se obtiene o bien cero siempre o bien una suma de carácter de período a lo sumo $H^2$ y media cero.
La matriz de filas $\chi(n)\sqrt{B(n)}$ tiene por tanto Gram de norma $O(M/(TL))$ por suma de filas en valor absoluto, pues $Z^4H^4=o(M/(TL))$. Aplicarla al indicador de primos admisibles en el intervalo, de norma cuadrada a lo sumo la suma de B, da (3).

Por Plancherel, para cada carácter
$$
  \int_{|t|\le T} |P_i(\chi,t)|^2dt
  \ll T^2 \int_{\mathbb R}
     \left|\sum_{p\ \text{admisible en banda }i,\,u<\log p\le u+1/T}\chi(p)\right|^2du .
$$
En efecto al transformar la función dentro del cuadrado se obtiene la suma de primos con el factor de la transformada de un intervalo de longitud $1/T$, de módulo $\gg1/T$ en $[-T,T]$. La última integral está sobre longitud acotada y las ventanas de enteros tienen longitud $O(M/T)$. Sumar (3) prueba (1).

## 4. El factor ordinario

Sea $\psi$ el indicador de coprimalidad con los primos usados que **no** dividen q. Así la admisibilidad es $\psi(m)\mathbf1_{(m,q)=1}$. Escribir $a=\mu*\psi$. Por [racional §3](racional.md), ahora sin coste de los divisores de q,
$$
      \sum_d |a(d)|/d\ll_K1,\qquad
      \sum_{d\le x}|a(d)|\ll_K x/\log(2x).
$$
Su soporte es coprimo con q.
Poner $B_0=H^5=N^{o(1)}$. Desarrollar $\psi=1*a$. Para $d\le Y/B_0$, en el cofactor $m/d$ aparece el producto de $\chi$ con el indicador de coprimalidad con q. Si el carácter no es trivial este producto tiene media cero porque su carácter primitivo no es trivial. Para el trivial la media es $\nu=\varphi(q)/q$. Por periodicidad y sumación parcial con la frecuencia t, el error de sustituir por la integral multiplicada por la media, por d, es $O(qH(1+U))$. En total cuesta $O(Y q H(1+U)/B_0)=o(Y\nu)$, quedando el principal en (2) con
$$
                         A=\nu\sum_{d\le Y/B_0}a(d)/d .
$$

Los d restantes cuestan como máximo, escribiendo $j=m/d$,
$$
 \ll_K \frac{Y}L \sum_{j\le3B_0,\ (j,q)=1}\frac1j
          \ll_K \frac{Y}L\nu\log(6B_0q)=o(Y\nu).
$$
Para la segunda desigualdad multiplicar la suma por $\sum_{e\mid q}1/e\ge\prod_{p\mid q}(1+1/p)\gg1/\nu$. Los productos $je$ son distintos y no superan $3B_0q$. Para ver que $A\gg\nu$, repetir la estimación trivial en carácter y frecuencia sin la condición de coprimalidad con q. Esto da $\sum_{m\in I}\psi(m)=(A/\nu)|I|+o(Y)$. El miembro izquierdo es $\gg_K Y$ por el mismo argumento de Erdős–Ruzsa y Davis de racional §2. Así queda (2).

## 5. Distribución de los productos

Sea $\mathcal D$ la familia de productos sin repetición de primos de Q, incluido uno. Fijar $0<d_*<1/2$, $D=N^{d_*}$. Con $A_d(b)$ el peso total de las ternas cuyo producto es b módulo qd y Z el peso total sin congruencia, afirmamos que
$$
  Z\asymp \lambda X\nu/L^2,\qquad
  \sum_{d\in\mathcal D,\, d\le D}\max_{(b,qd)=1}
        |A_d(b)-Z/\varphi(qd)|=o(\lambda X/(q L^2)).               \tag{4}
$$
Para un carácter primitivo la suma ponderada sobre los productos es
$$
    C(\chi)=\int\widehat W(t) X^{-it}P_1(\chi,t)P_2(\chi,t)S(\chi,t)dt .
$$
Entre los de conductor hasta H cambiar S por el término principal de (2) en **toda la integral** cuesta en suma de valores absolutos $o(\lambda X\nu/L^2)$. En $|t|\le U$ basta (2), $|\widehat W|\ll\lambda$, (1) y Cauchy. Entre U y $N^\epsilon$ usar (1) con la cota $O(\lambda L^{-10})$ para la transformada y $O(Y)$ para la diferencia. Basta $\nu\gg 1/L$ por Mertens. Finalmente la integral de la transformada en valor absoluto más allá de $N^\epsilon$ es $O(1/(\lambda N^\epsilon))$, que admite la estimación trivial $O(H^2 X)$ para la suma de los demás factores.

Para el carácter trivial el principal tras invertir es
$$
       A\sum_{p_1,p_2}\int_I W(\log(p_1p_2x/X))dx
                  \asymp \nu Z_1 Z_2 \lambda Y.
$$
La suma es sobre las bandas admitidas y cada integral es comparable con $\lambda Y$ por el soporte de w y el cambio de variable. Así se obtiene la primera parte de (4).

Por ortogonalidad, como en racional §4, en la segunda parte de (4) cada carácter no trivial se sustituye por el primitivo que lo induce, pues **cada factor admisible es coprimo con qd**. El peso total por primitivo de conductor l es a lo sumo
$$
            \ll_K \min(1/\varphi(q),1/(l\nu)).
$$
De aquí que los conductores hasta H cuesten $o(\lambda X/(q L^2))$.

Para $R<l\le 2R$ mayores, a t fijo, aplicar la [gran criba multiplicativa](https://kskedlaya.org/ant/chap-largesieve2.html) a $P_1P_2$ y S por separado. El primero tiene longitud $O(M_1M_2)$ y coeficientes acotados por dos por unicidad de la factorización. Poniendo $M=M_1M_2$, el peso por primitivo y Cauchy dan
$$
 \ll_K\frac{X}\nu\left(1/R+1/\sqrt M+1/\sqrt Y+R/\sqrt X\right).
$$
La estimación es uniforme y la integral de $|\widehat W|$ es acotada. Sumar las bandas desde H hasta $qD$ basta por $1/H=o(\lambda\nu/(qL^2))$, $M\ge N^{2\eta}$ y $qD/\sqrt X=N^{d_*-1/2+o(1)}$. Así se prueba (4).

## 6. Conclusión

Por (4), el peso de los productos para los que n es entero es $(1+o(1)) Z/\varphi(q)\asymp N/L^2$. Entre ellos usar las probabilidades proporcionales al peso. La aplicación de [racional §5](racional.md) se conserva íntegra, con $d_*$ elegido como en [centro §3](centro.md). En particular $qb_d-h$ es una unidad módulo qd por definición de desviación, c lo es por el tratamiento del dos y el término de error de (4) dividido por el normalizador es $o(1)$. La criba de [sucesos](sucesos.md) deja una proporción positiva. Esto da $\gg N/L^2$ ternas supervivientes por pareja de bandas, ya que cada peso es a lo sumo uno.

Sumar las $\gg L^2$ parejas de bandas. El valor de n determina un entero positivo de tamaño $N^{1+o(1)}$, por lo que hay $O_\eta(1)$ posibilidades para los dos factores primos ordenados, incluso permitiendo repetición. Estos determinan las dos bandas y m. Por tanto las posiciones supervivientes son $\gg N$, como se requería. Se ha obtenido existencia de los exponentes y constantes sin calcularlos. El argumento deja abierto el caso de un centro común de altura arbitraria del teorema chino.

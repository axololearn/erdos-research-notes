# Toda roja superior necesita muchos centros y muchas jugadas de precio alto

29 de diciembre de 2026 UTC. Prueba candidata de IA para [Erdős 778 (i)](https://erdosproblemaday.com/problem/778), con [lectura adversarial de IA](../review-778-27.md). Sin revisión humana o formal. Se usa la penalización de n-tuplas de [tuplas §1](tuplas.md#1-tuplas-sin-aristas-comunes), sin el lema de etiquetas. La nueva regla fija el precio de una arista antes de una ronda y permite que la misma arista cambie de categoría entre rondas.

## Resultado

Sean $x=\log n$, $A_s=\binom ns2^{-\binom s2}$ y f como en [reloj](reloj.md). Fijar $0<\kappa<1$ y $0<a_0<1-\kappa$. Hay $b_0>0$ y $C_0$ constantes, dependientes sólo de esos dos parámetros, con lo siguiente. Para todo n suficientemente grande, si $|s-f(n)|\le2$ y
$$
                         n^2/x^\kappa\le A_s\le n^2,
$$
fijar de antemano un conjunto U de $h=\lfloor a_0n\log x/s\rfloor$ centros y llamar B a su complemento. Bob puede construir una clique azul de tamaño s y a la vez determinar durante la partida un conjunto E de aristas rojas **entre U y B** con
$$
                   |E|\le C_0\, n^2(\log x)^2/x^2,
\qquad |E\cap E(Q)|>b_0 s\log x
              \quad\text{para cada clique roja Q de tamaño }q=s+1.        \tag{1}
$$
Aquí $E(Q)$ denota las aristas de Q. Por consiguiente cada una de esas cliques usa más de $b_0\log x$ vértices en U y más de $b_0\log x$ en B. Al contar las aristas de Q entre U y B basta observar que su extremo en el lado más pequeño tiene a lo sumo s vecinos en el otro.

## 1. Precios

Mantener de [bilateral](bilateral.md) y [tuplas](tuplas.md) las definiciones de $k=s-1$, $N=\binom{|B|}2$, $a=\binom k2$, $g=a/N$. Elegir constantes
$$
             a_0+\kappa<m<\ell<1,\qquad m<\nu<1,\qquad
             \sigma=(1-\ell)/8.
$$
Usar el mismo $T_0=n^3/x^{1+m}$, $L=\lceil\ell\log x/g\rceil$, y los mismos parámetros de pareja y terna que en bilateral. Fijar
$$
       c_1=\min(\sigma/4,(1-\nu)/4),\qquad
       0<\zeta<\min(c_1,\nu-m,\ell-m),\qquad
       K_0> 20\ell/(a_0\zeta).
$$
Para n grande usar
$$
      Y=\zeta\log x,\qquad \delta=K_0/\log x<1/2,
        \qquad b_0=0.001/K_0,\qquad d=\lfloor b_0 s\log x\rfloor.
$$
En [tuplas §1](tuplas.md#1-tuplas-sin-aristas-comunes) se usa ahora este Y, que crece. La justificación se da abajo.

Usar el tablero grande y las reservas de [exposición](exposicion.md). El potencial rojo W es el de aquella nota con estas tres modificaciones.

1. La excepción antes de entrar en el historial consiste en superar d jugadas rojas grandes **caras entre U y B** en la primera etapa. Al terminarla no se ignoran más cliques. Las aristas de esas jugadas caras, desde la apertura inclusive, forman E.
2. Una jugada roja grande de esa clase multiplica los términos que aún la exigen por $2-\delta$. En todas las demás jugadas rojas grandes el factor sigue siendo dos, incluso en las baratas. Toda azul grande anula los términos que aún la exigen.
3. En una descripción de j bloques más la raíz, en vez del factor por las duplicaciones omitidas en exposición usar al inicio
$$
                        (1-\delta/2)^{-(1+3j)d}.
$$
En una descripción realizada cada arista exigida con descuento se asigna a una clique vigilada que la exigía en ese instante. A cada una se le asignan a lo sumo d, de modo que el coste cubre todo el descuento hasta la entrada. Las demás excepciones por aristas sin jugar o reservadas siguen pagadas por el presupuesto original de [cascada](cascada.md). El factor por miembro es a lo sumo $\exp(\delta d)\le n^{0.01}$ para n grande, ya que $s/x\to 2/\log 2$. Por la misma suma de exposición §1,
$$
                W_0\le n^{-0.99+o(1)}.
$$
También se conservan $J\le n^2W$ para las reservas ya pagadas por entradas y la exclusión de una primera entrada mala si $W_{\rm malas}<1$.

Las aristas grandes libres en B siempre están disponibles para Bob y las grandes libres dentro de U siempre son activas exteriores, sin descuento rojo. Entre U y B, **antes de cada ciclo**, calcular $W_u$ como la suma de los valores de términos que requieren todavía u. Con $\lambda=n^{3.65}$ declarar una arista cara si
$$
                         \lambda W_u\ge T/(Nx),
$$
y barata en otro caso. Las caras son activas y las baratas neutras para el reloj y la discrepancia. Clasificar del mismo modo antes de la apertura. La clasificación se mantiene durante el ciclo. Sólo Bob está restringido a jugar en B o en las activas cuando juega en grande. Una respuesta roja grande barata causa un aumento. La apertura nunca da aumento. Cambiar de etapa tras el primer ciclo que, incluidas sus reservas, alcanza L aumentos o deja a lo sumo $Nx^{-\nu}$ aristas grandes libres en B.

## 2. Holgura por cada arista cara jugada

Usar P y R de bilateral con las n-tuplas ya indicadas. La cuenta I suma c por azul grande exterior activa y resta c por roja de esa clase, con c el multiplicador común de las aristas libres del núcleo al abrir el ciclo y uno para la apertura. Esta cuenta y el potencial
$$
                       V=P+(T/N)I-R-\lambda W
$$
son los de [promoción](promocion.md). Las reglas de las actualizaciones usan sólo la clasificación del ciclo, sin coste retrospectivo. El máximo de Bob es el de [bilateral §2](bilateral.md#2-discrepancia), con un cambio. Para las caras entre U y B sustituir $\lambda W_u$ en la carga por
$$
                         (1-\delta/2)\lambda W_u .
$$
En las aristas interiores a U el sumando del máximo sigue siendo $\lambda W_u$. Las cargas de R incluyen los dos signos en las activas como en bilateral.

En un ciclo azul u y roja v denotar $b_e'=1$ si e es cara y cero en otro caso. Antes de las reservas el incremento de $-\lambda W$ es
$$
   \lambda W_u-(1-\delta b_v')\lambda W_v+
                          (1-\delta b_v')\lambda W_{uv} .
$$
El último término no es negativo. En un ciclo sin aumento, por comparación de las dos cargas queda por tanto la holgura de al menos
$$
               (\delta/2)\lambda (b_u' W_u+b_v' W_v)                     \tag{2}
$$
además de la cota antigua. Se han usado las cargas previas a la azul en ambos sumandos, incluso si se comparten términos. En un ciclo con aumento queda la misma holgura de la azul comparando con el promedio en B, menos el coste de la roja barata que es a lo sumo $T/(Nx)$. Se aplica el descuento de R de bilateral y luego se actualizan T y los multiplicadores. Esto conserva el incremento anterior $gV$ salvo error polilogarítmico y el coste indicado. En efecto la cuenta I no baja en un aumento, y las actualizaciones de P no usan los valores de W. La apertura sólo cuesta el límite habitual $n x^{O(1)}+\lambda W_0$ además del valor inicial de W.

Sea M' el número de jugadas grandes caras entre U y B **de ambos colores**, sin la apertura. Dividir por T tras cada ciclo, conservando (2). Cada cara gana por lo menos $\delta/(3Nx)$ tras normalizar, pues el factor adicional en T es como máximo $1+g$. Así, mientras $J\le n^{1.4}$, en cada prefijo después de un ciclo y durante sus trámites,
$$
       V/T \ge 1-o(x^{-6})-L/(Nx)+\delta M'/(3Nx).                       \tag{3}
$$
Los otros errores de exposición y tuplas, incluido el coste de $n^{1.1}$ por reserva, siguen siendo $o(x^{-6})$ al dividir por $T_0$. Por el saldo de promoción se tiene
$$
            V\le S+(T/N)I\le (1+O(x^{-4}))T.                            \tag{4}
$$
Las demostraciones de (3) y (4) no usan que la condición de actividad de una arista libre sea permanente. Cada jugada exterior activa añade o resta el c del ciclo en I y deja de estar libre, y una neutra causa el aumento. Siempre $|I|\le hn$.

Se obtiene de nuevo $R\le 2T$, $W\le n^{-0.65+o(1)}$ y $J\le n^{1.35+o(1)}$ por la inducción de exposición, lo que valida todos los prefijos. Además,
$$
            M'\le \frac3\delta (L+O(N x^{-3}))
                               \le 4L/\delta                           \tag{5}
$$
para n suficientemente grande. Esto prueba la cota de tamaño en (1). No se deduce de una cota de precios en un solo instante. Se cobra cada arista jugada en la desigualdad acumulada.

## 3. Errores que cambian en el núcleo

Poner $\xi=x^{-3}\log x$. Por (3) y (4) se obtiene (1) de bilateral con $O(\xi)$ en lugar de $O(x^{-4})$, pues $L/(Nx)=O(\xi)$. Para el error sumado en las parejas, el exceso positivo sigue acotado por $O(aT x^{-4})$ y el firmado inferior es $-O(aT\xi)$ usando $V\le S+(T/N)I$. Se conserva (2) de bilateral y las estimaciones de discrepancia histórica con $|I|\le hn$. En la sección 3 de esa nota, sustituir $x^{-4}$ por $\xi$ en (5) y (6). Las cotas relativas de tercer momento no cambian porque $\xi=o(x^{-\sigma})$.

En concreto al pasar a $F$ de densidad $\Delta=|F|/N\ge x^{-\nu}$, las pérdidas tras Cauchy y la división por $\Delta$ están acotadas por una constante por
$$
           (k\Delta)^{-1/2}+x^{-\sigma/2}
            +\sqrt{\xi}/\Delta+\sqrt{x^{-2+\nu}\log x}
            +\frac{\log x}{x\Delta}.
$$
Se ha incluido la pérdida por el balance histórico. Son $O(x^{-2c_1})$ por la elección de $c_1$. En la ley de las bases al cambiar se tiene por tanto
$$
                     \mathbb E |\log z_C|\ll x^{-2c_1}\log x
                                     =o(x^{-\zeta}).                   \tag{6}
$$

## 4. Conjuntos prohibidos de tamaño creciente

Tomar todos los H de tamaño $\lfloor Yn/s\rfloor$ en la penalización (2) de tuplas, con $p=1-x^{-\zeta}/2$. Al inicio la probabilidad de evitar H para una base uniforme es
$$
       \binom{|B|-|H|}k/\binom{|B|}k
                        =\exp(-Y+o(1))=(1+o(1))x^{-\zeta}.
$$
Se usa que $k(|H|/|B|)^2=O((\log x)^2/x)=o(1)$ e igualmente $k|H|/|B|=Y+o(1)$. El coste esperado por H es a lo sumo $T_0\exp(-\Omega(n x^{-\zeta}))$ y la cantidad de H es $\exp(O(n(\log x)^2/x))$. El coste inicial total sigue siendo despreciable. Las estimaciones de recorte, cargas y actualización de tuplas §1 son independientes de p. Al final, con $p'=1-x^{-\zeta}/4$, la contradicción por muestreo usa $(p'/p)^n\ge\exp(\Omega(n x^{-\zeta}))$, que supera $\exp(x^{O(1)})$. Así la masa de bases que tocan H es a lo sumo $p'T$. Como $S/T=1+O(\log x/x)$, las bases que evitan cualquier conjunto de ese tamaño o menor tienen masa $\gg x^{-\zeta}T$, incluso retirando las que tienen $z_C>2$ por (6).

Para cada centro tomar como vecinos prohibidos los extremos en B de **todas** las jugadas grandes de corte hasta el cambio, de ambos colores, y los de todas las reservas anteriores del corte. La suma de los tamaños está acotada por
$$
                     1+L+4L/\delta+2J
                         < \tfrac12 hYn/s
$$
para n grande, pues la razón del término principal al producto $hYn/s$ tiende a $4\ell/(K_0a_0\zeta)<1/5$. Una proporción positiva de los centros tiene menos de $Yn/s$ vecinos prohibidos. Conservar las bases que evitan esos vecinos, quedando todos los radios grandes libres.

## 5. Cierre

La masa simple inicial en el segundo tramo de exposición es ahora
$$
                      H_*\gg h2^{-k}T x^{-\zeta}.
$$
Las cotas de pérdida en los cuatro casos de reloj §7 son todavía $o(H_*)$. Las tres primeras razones respecto de $h2^{-k}T$ cuestan una potencia de x dividida por n, o $O(x^{-49})$ en el caso de coincidencia grande en un mismo centro. La cuarta usa $2^{-k}\mu_2 a=n^{-1}x^{O(1)}$. El coeficiente adicional de exposición sigue costando $o(H_*)$ por la cota polilogarítmica de las cargas por arista.

Si se llegó a L, se tiene $H_*/n^2\gg x^{\ell-m-\zeta}\log x\to\infty$. Si se llegó por las aristas libres, $H_*\gg n^2 x^{-m-\zeta}\log x$ y quedan a lo sumo $Nx^{-\nu}+hn=o(H_*)$ jugadas. El presupuesto del segundo tramo se mantiene. Se obtiene la clique azul y se excluye cada roja q que no se ignoró, probando (1).

La conclusión admite una roja q repartida entre los dos lados del corte con muchos golpes caros. El supuesto $A_s\le n^2$ se usa para pagar la defensa roja, y el límite $\kappa<1$ para los parámetros del núcleo.

# Basta controlar el segundo primo de exponente uno

30 de diciembre UTC. Extensión del caso $r=1$ de [escalas](escalas.md). Usamos también [mixto](mixto.md), [diferencias](diferencias.md) y [espectro](espectro.md). Véase [la revisión de los §§3–5 y su continuación](../review-25-segundo.md), con las entradas que usa.

## 1. Enunciado

Para un entero q denotar por $p_2(q)$ el segundo mayor primo de exponente exactamente uno, o uno si hay menos de dos. En el problema 25, con la activación en q y a lo sumo una clase arbitraria por módulo, si
$$
                      \log p_2(q)\le C\sqrt{\log q}               \tag{1}
$$
para todo q suficientemente grande de la lista y con C fijo, entonces la unión activada tiene densidad natural igual a la masa profinita de la unión U de clases completas. Se admite que el producto de todos los primos pequeños, incluso los de exponente uno, sobrepase la frontera anterior de [escalas §7](escalas.md).

Sea X el extremo del intervalo $[1,X]$, $Y=\log X$ y $W=(C+1)\sqrt Y$. Las partes poderosas mayores que $Y^8$ se descartan a coste $o(1)$ como allí. Los primos bajos son los que no superan $e^W$. Salvo un prefijo fijo, cada módulo restante es $bp$ con b bajo y p un primo alto o el número uno. La parte b **no** tiene por qué ser menor que $e^W$. En toda la prueba los costes de descarte se dan en proporción de enteros hasta X. Una clase activada aporta a lo sumo el recíproco del módulo.

## 2. Sumas lisas y extremo cercano a X

Para cada entero fijo $h\ge0$ se tiene con $L(b)=(\sum_{\ell^a\parallel b}\sqrt{a\log\ell})^2$
$$
          \sum_{b\text{ bajo}}\frac{(1+L(b)/W)^h}b\ll_h W.          \tag{2}
$$
Se usa Mertens para la suma de $1/b$ sobre todos los bajos. Al desarrollar la potencia $2h$ de la suma de raíces se agrupan los factores por primo. Si k puestos corresponden a un mismo primo se paga
$$
   \sum_{\ell\le e^W,\ a\ge1}(a\log\ell)^{k/2}/\ell^a
                       \ll_k W^{k/2}
$$
por Chebyshev y la suma acotada sobre $a\ge2$. El coste de imponer potencias de primos distintos en la suma de $1/b$ es a lo sumo el producto de sus recíprocos. Esto da (2).

Fijar una constante diádica grande R. Separar primero $0\le\log(X/p)< RW$. Aquí $p>X^{1/2}$ para X grande. Para esta parte sola la densidad incremental sobre un prefijo fijo se controla por el segundo corte de escalas §7. Damos los detalles pues cambia el conjunto de b.

La suma de los recíprocos de los p en cuestión es $O(RW/Y)$ por intervalos diádicos. Tomar K grande fijo y bajar el corte a $w=W/K$, escribiendo $b=uv$ con u en primos hasta $e^w$ y v en los restantes primos bajos. Para X grande v es libre de cuadrados. Sobre todos los b bajos las condiciones $\log u>K^{1/4}w$ o $\omega(v)>K$ cuestan en recíprocos
$$
                 O\left(W(K^{-1/4}+(1+\log K)/K)\right).
$$
En efecto las primeras medias, normalizando por la suma de recíprocos, son $O(w)$ y $O(1+\log K)$ por los mismos cálculos que allí. Al multiplicar por el coste de p el resultado tiende a cero con K para R fijo.

En lo que queda, tomar $W'=K^{1/4}w$. Para $q=u(vp)$ la parte alta tiene rango a lo sumo $K+1$. Descartar los que incumplen escalas (5). Para cada u,v la suma de recíprocos de los p que caen en la banda problemática es $O((W'+L(u))/Y)$, pues $p>X^{1/2}$ y el ancho logarítmico es $O(W'+L(u))$. El coste suma $O(K(W')^2/Y)=O_C(K^{-1/2})$ por Mertens en v y escalas (8) en u. Para los restantes se aplica directamente escalas (6). Con la exclusión del prefijo hasta M, su contribución tiende a cero al enviar primero X y después M a infinito para K,R fijos.

## 3. Los otros tamaños y su espectro

En los tramos
$$
                 sW\le\log(X/p)<2sW,\qquad
                       s=R,2R,4R,\ldots,\quad s\le Y/W,
$$
descartar si $L(b)>W\sqrt s$. La suma de los recíprocos de los p en el tramo está acotada por
$$
                       O\left(\frac{s W}Y(1+\log s)\right).
$$
Para $2sW\le Y/2$ se usan intervalos diádicos y $p\ge X^{1/2}$. En otro caso $s\gg_C\sqrt Y$ y basta Mertens incluyendo el posible 1. Por (2) con $h=8$ el coste total del descarte es
$$
                  O_C\left(\sum_{s\ge R\text{ diádico}}
                                  (1+\log s)s^{-3}\right)=o_R(1).
$$

Sea V el complemento de la unión hasta M, fijo, y $\beta=\mu(U\setminus U_M)$. Denotar por $f_s$ el indicador en el producto bajo x y alto y de V intersectado con la unión de todas las clases restantes mayores que M de estos tramos **desde R hasta s**, inclusive. Son indicadores crecientes en s con esperanza a lo sumo $\beta$. Al fijar las coordenadas de V y las altas, cada sección es una unión con coste de soporte bajo a lo sumo $\sqrt s$ en los pesos de diferencias §3 normalizados por W. En las demás coordenadas bajas descomponemos según soportes T. Por espectro (2)
$$
               \sum_{w(T)>t}\|(f_s)_T\|_2^2
                             \ll \exp(-c t/\sqrt s).                \tag{3}
$$
Se omiten los puntos del prefijo y se asigna disjuntamente cada n restante cubierto a un único testigo del tramo correspondiente, con masa asignada $\rho_s$.

En cada tramo aplicar la expansión de escalas §2 con corte $S=s/100$ y los pesos normalizados por W. Aquí $w(J)\le\sqrt s$ en cada testigo J y $A_J^2\ll\sqrt s$. En (3) de aquella nota basta cambiar $S+1$ por $S+\sqrt s$, restringiendo los R de la expansión a peso a lo sumo $\sqrt s$ (esos subconjuntos se designarán aquí por H para no confundir con el extremo R). La demostración no cambia, y el factor por orden $k=|H|$ es
$$
           \left(16\sqrt{A_J}(S+\sqrt s)^{3/4}/S\right)^k
                         (k!)^{-1/20}\le 2^{-k}
$$
si R es suficientemente grande. En diferencias (7) se puede usar $D_s=4W(S+\sqrt s+1)$, incluyendo las coordenadas del prefijo que para X grande pesan menos de uno. Se cumple $10D_s\le sW$ para R grande. Por tanto, al sumar sobre los órdenes positivos del tramo s su contribución en valor absoluto es
$$
                         \ll \sqrt{\rho_s}\,e^{-c'\sqrt s}
$$
por (3) y el cálculo de escalas §3. El total es $o_R(1)$.

## 4. El orden cero de denominador alto no trivial

Sea $g_s$ la componente de orden cero de la expansión anterior, es decir el multiplicador $\psi_s(w(T))$ en los soportes bajos de $f_s$. Para las frecuencias de denominador alto exacto p primo del tramo actual, $f_{s/2}$ es independiente de la coordenada p, pues en los tramos anteriores ningún módulo contiene ese primo. Poner $f_{R/2}=0$. Por tanto, para ese conjunto de frecuencias, $g_s$ se puede reemplazar por el mismo multiplicador aplicado a $f_s-f_{s/2}$. En la evaluación condicionada en la clase de parte alta p sólo aparecen el denominador 1 y el denominador p. Usando diferencias (7) para la función proyectada sobre los denominadores altos p del tramo, el coste total de los denominadores no triviales está acotado por
$$
           O\left(\sum_s\sqrt{\rho_s}\|f_s-f_{s/2}\|_2\right)
                   \ll\sqrt\beta .
$$
Se usaron la ortogonalidad de los incrementos de indicadores crecientes y la disjunción de los enteros asignados. El posible valor 1 como parte alta no aporta en este paso.

## 5. El denominador alto uno

Escribimos $\mathbb E_a$ para la media de $n\le X$ con y independiente y uniforme en las coordenadas altas, evaluando x en n. La media $\mathbb E$ usa Haar también en las bajas. Demostraremos, uniformemente en s,
$$
             \mathbb E_a|g_s-f_s|^2
                \ll_M e^{-c'\sqrt s}+Y^{-4}.                       \tag{4}
$$
La dificultad es que un mismo b puede ocurrir en muchísimas condiciones. Las cuentas siguientes conservan la parte alta al promediar.

Poner $D=Y/8$. Proyectar en los soportes bajos de peso sin normalizar a lo sumo D (peso normalizado a lo sumo $D/(4W)$), dejando intactos como parámetros los bloques que deciden V. Llamar P a la proyección y $F=Pf_s$. Las frecuencias bajas de F y de $g_s$ tienen denominador $\ll_M e^D$, pues $4Ws/100\le D$. Por (3) y la meseta hasta $s/200$,
$$
                   \mathbb E |F-g_s|^2\ll e^{-c'\sqrt s}.
$$
Para cada y, la norma de coeficientes en valor absoluto de F o $g_s$ es $\ll_M e^D$ por Cauchy y el recuento de fracciones de espectro §6. Por tanto el paso a $\mathbb E_a$ en esta desigualdad cuesta $O_M(e^{4D}/X)$, usando el denominador del producto de dos frecuencias para controlar la media.

Enumerar las clases $C_i$ usadas hasta s, con $q_i=b_i p_i$. Poner $B=\max(1,\max_i b_i)$, de modo que $\log B\le W\sqrt s\le\sqrt{WY}=O_C(Y^{3/4})$. Sea $J_i$ el conjunto de bloques bajos de la clase, fuera de los reservados para V. Se tiene
$$
               \mathbb E\, f_s(1-F)^2
                   \ll Y^{27}\exp(-c D/(W\sqrt s)).
$$
En efecto se mayoriza por la suma de $1_{C_i}1_V(1-F)^2$ y en cada clase con V vale $f_s=1$. Se aplica espectro (3) fijando antes y y los parámetros de V, y condicionando en $J_i$, de peso a lo sumo $4W\sqrt s$. Cada término cuesta a lo sumo una constante por $9^{|J_i|}\exp(-cD/(W\sqrt s))/q_i$. La suma se acota por espectro §§7 y 9. Se puede transferir la **mayorante** a la media aritmética. Para cada y hay $N(y)$ índices habilitados por su condición alta. Sus factores bajos de clase y V tienen norma de coeficientes $O_M(1)$ y denominador $\ll_M B$. El error total es
$$
                 \ll_M B e^{4D}\mathbb E_y N(y)/X .
$$

Para controlar el complemento usar
$$
 h_i=1_V\prod_{j<i}(1-1_{C_j}),\qquad
 H=\sum_i1_{C_i}P h_i .
$$
En Haar, como en espectro §5,
$$
 \mathbb E(H-f_s)^2
 \le\sum_{i,j}\mathbb E\,1_{C_i\cap C_j}|P h_i-h_i|^2
 \ll Y^{27}\exp(-cD/(W\sqrt s)).
$$
Las secciones de $h_i$ son constantes o complementos de uniones de igual coste. Se usa la estimación condicional con $J_i\cup J_j$, y los mínimos comunes múltiplos se toman sobre los módulos **completos**. Por (3), $\mathbb E(F-f_s)^2$ satisface también esta cota. Transferimos ahora $\mathbb E|H-F|^2$. La norma de coeficientes de $H-F$ es $\ll_M(1+N(y))e^D$ y los denominadores son $\ll_M B e^D$. El error queda acotado por
$$
  O_M\left(B^2 e^{4D}\mathbb E_y(1+N(y))^2/X\right)=X^{-1/2+o(1)}
$$
porque
$$
 \mathbb E_y N(y)^2\le\sum_{i,j}\frac1{[p_i,p_j]}
       \le B^2\sum_{i,j}\frac1{[q_i,q_j]}\ll B^2Y^3,
$$
usando corchetes para el mínimo común múltiplo y el producto de Euler con factor $1+3/p+O(p^{-2})$. Esto controla además el error anterior. Como H se anula fuera de $f_s$, allí $|F|^2=|H-F|^2$. Sumando ambos dominios se obtiene (4), pues $D/(W\sqrt s)\gg_C Y^{1/4}$.

## 6. Cierre

El denominador alto uno aporta la suma sobre n asignados de $\mathbb E_y g_s(n,y)$ dividida por X. Por (4) sustituir cada término por el de $f_s$ cuesta en total
$$
         O\left(\sum_s e^{-c''\sqrt s}\right)+o_{X\to\infty;M}(1).
$$
La constante del exponencial es independiente de M, pues la dependencia de M en §5 sólo afectaba a los errores de transferencia. Por disjunción y monotonía el resultado es a lo sumo $\mathbb E_a f_{s_{\max}}\le\beta+o(1)$. Para esta última comparación basta reemplazar por F del último tramo usando las cotas anteriores para $F-f_s$, transferir la media lineal de F y recordar que P conserva la integral.

Por §§2–5 la proporción total por encima del prefijo tiende a cero al enviar sucesivamente X, M, K y R a infinito. Los prefijos finitos por sí solos dan la cota inferior $\mu(U)$ en el límite. Esto prueba el enunciado. El paso de §4 usa de modo esencial que un primo alto pertenezca a un solo tramo. Con dos primos altos por módulo los denominadores parciales pueden reaparecer en muchos tramos y el argumento no da el 25 general.

## 7. Ejemplo y comprobaciones que quedan abiertas

Para distinguir (1) de una condición sobre el producto, tomar $b_j$ producto de los primeros j primos y elegir un primo $p_j$ entre $b_j$ y $2b_j$. Con $q_j=b_jp_j$, el logaritmo del segundo primo es de orden $\log j$ por el teorema de los números primos, pero al retirar una cantidad fija de los mayores primos queda un producto cuyo logaritmo es asintótico a $(\log q_j)/2$. Esta lista por sí sola tendría suma recíproca finita. Para evitar esa explicación trivial se puede ampliar a **todos** los módulos de la forma $bp$ con b libre de cuadrados y p primo mayor que $\exp((\log b)^2+1)$ y que b. La segunda condición basta para identificar p, la primera asegura (1), y para cada b fijo diverge la suma de recíprocos de los módulos correspondientes. Juntar ambas familias conserva (1) y hace inaplicable el criterio de producto de escalas §7. Este ejemplo compara hipótesis, sin reclamar que la nueva prueba sea la única posible para la familia resultante.

Para la revisión independiente conviene comprobar primero la correspondencia de las proyecciones de §3 con [diferencias (7)](diferencias.md), después el uso de denominadores de un solo tramo en §4, y finalmente las dos transferencias distintas de §5. La desigualdad para $f_s(1-F)^2$ se transfiere mediante la suma de mayorantes, mientras que para el complemento se transfiere el cuadrado de la diferencia de dos polinomios de Fourier.

Más directamente tomar todos los $q=bp$ con p primo grande y b producto de primos distintos entre $\exp(\sqrt{\log p}/2)$ y $\exp(\sqrt{\log p})$. Para cualesquiera r y C fijos, positivos con r entero, restringir b a exactamente $m>2C+r$ factores, m fijo. Tras quitar r primos el logaritmo restante supera $C\sqrt{\log q}$ para p grande ya que $\log q\sim\log p$. La suma de recíprocos de tales b tiende a $(\log 2)^m/m!$ por Mertens pues la contribución de las repeticiones tiende a cero. Por tanto para cualquier r y C la subfamilia que rebasa el criterio antiguo tiene suma recíproca divergente, mientras (1) vale uniformemente para la familia entera.

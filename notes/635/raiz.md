# Por debajo de la raíz mediante una aproximación racional común

31 de diciembre UTC. [Problema 635](frontera.md). El argumento de [mínimo](minimo.md) deja de funcionar al bajar de la raíz por dos motivos. El presupuesto de un par puede ser negativo y distintos grupos de potencias grandes pueden usar el mismo testigo. Para el primero añadimos capacidad en las marcas, al modo del [artículo de interiores de López Sanz](https://github.com/llopez-s/erdos-635-odd-neighborhoods/blob/930e1c5a66bd05f5890500f58fb80bdd2bece1bb/interior.tex). Las colisiones que importan aquí ocurren junto al borde y todas determinan **el mismo número racional**. El segundo motivo se trata con una exclusión cerca de N.

## 1. Resultado

Fijar el entero $t\ge2$ y tomar N suficientemente grande según t. Escribir
$$
  T=\operatorname{mcm}(1,\ldots,t-1),\quad L=\log N,\quad P=\sqrt N,\quad
  \delta=\frac1{10000(1+\log(8T^2))},\quad
  W=N^{1/2-\delta},\qquad B=12\delta L.
$$
Sea $S\cup R$ una unión disjunta independiente de pares en $[1,N]$ como en [ampliar](ampliar.md). Conservar las reservas de R de coeficiente a lo sumo $N^{1/100}$ y denotar **por Z** su conjunto de marcas reservadas. Para S pedir lo siguiente.

1. Cada $y=Dw\in S$ tiene parte impar $w\ge W$ y $y\ge N/4$. D es su parte diádica.
2. Si dos primos distintos al menos W dividen a y, entonces $N-y>N^{1/2+20\delta}$.

Escribir $V=\Gamma_N(S)\setminus Z$, $C(y)=2\log(w/(TP))$ y $G(y)=\max(C(y)-B,0)$. Llamar terminal a y si $N-y<w$. Sea
$$
  H=\sum_{\substack{y\in S\ {\rm terminal}\\ w(y)=p^j,\ p\ {\rm primo},\ j\ge1}}
  \left[\min\{\log w(y),\,\log p+\log(w(y)/W)\}-G(y)+E(y)\right]_+
$$
con $[a]_+=\max\{a,0\}$. Aquí $E(y)=0.08L$ si R no es vacío, $j=2$ y $p\ge W$, y es cero en otro caso.

**Teorema.** Se cumple
$$
          (L+B)(|S|-|V|)\le H+L/4 .
$$
Si $H\le 3L/4$ hay una inyección por aristas para $S\cup R$. Así ocurre, en particular, sin terminales de parte impar potencia de primo en S. El enunciado deja abiertos el régimen de partes impares menores, la condición de dos primos cerca del borde y el coste de terminales arbitrarios.

## 2. Presupuesto por progresiones

Para $d=\ell^i\ge t$ potencia de primo impar, usar los múltiplos $S_d,V_d$ como antes. Para $d>N^{0.01}$ decir que d es malo si $|V_d|<2|S_d|$. En ese caso falta un paso superior ordinario, la progresión está saturada por los ordinarios, el mínimo tiene parte impar d, y $d\ge W$.

Precisamos los cambios en el [§1 de ampliar](ampliar.md). Para excluir una reserva en una marca inferior basta $D\le N/W<N^{0.97}$, pues el primo reservado es mayor que $N^{0.97}$. El otro posible usuario de su paso primo sigue excluido por independencia. Por tanto ninguna pérdida al quitar Z tiene módulo mayor que $N^{0.01}$. Para un módulo pequeño siempre está disponible la compensación en el mínimo, con $w\ge W>d$. En un origen de pérdida con $D>N^{2/5}$ el cociente $b=w/d$ cumple $N^{0.48}\le b<N^{0.6}$. En el caso compuesto el nuevo salto $hd\le N^{0.31}<W$ tampoco alcanza la marca del mínimo en esa cuenta. Para b primo siguen sirviendo las dos marcas en la cuenta de b. Se mantienen las separaciones y los traslados. Con $c(v)$ el coste que queda en v, tenemos $0\le c(v)\le 0.08L$. Si $c(v)>0$, entonces
$$
  D(v)\le N^{2/5},\quad N-v>N^{0.98},\quad
  \text{algún impar en }[3,N^{0.6}]\text{ divide a }v .
$$
En particular $G(v)\ge c(v)$ para N grande. Si $A(V)$ es la suma de $\log\ell$ por cada elemento de $V_d$, sumando sobre d, lo anterior da
$$
        A(V)\ge 2\sum_{v\in S}\log(w(v)/T)
                  -\sum_{d\ {\rm malo}}\log\ell-\sum_{v\in S}c(v).
$$
Estamos usando sólo la cuenta de vecinos. El pago de las potencias malas se hará en §5.

## 3. Marcas con capacidad extra

Cada elemento de V contribuye a $A(V)$ a lo sumo L. Permitimos una aportación adicional B por elemento. Queremos entregar a cada v de S la cantidad $J(v)=[B-C(v)]_+$ con cargo a sus marcas $v\pm w(v)$ en rango. Sólo intervienen puntos con $J(v)>0$, que llamaremos medios. Tienen
$$
  W\le w(v)<TP e^{B/2}\le N^{1/2+7\delta},\qquad
  N^{1/2-8\delta}\le D(v)\le N^{1/2+\delta}.
$$
Todas sus marcas pertenecen a V porque ninguno de los dos factores de una marca alcanza el primo de una reserva. Cada solicitud es a lo sumo $B+2\delta L+2\log T$.

Dos coeficientes distintos $D\pm1,F\pm1$ de marcas de puntos medios tienen mcd a lo sumo $N^{10\delta}$ por resta tras multiplicar el menor diádico por la razón entre los diádicos. Tres coeficientes distintos no pueden dividir una marca, pues su mcm es al menos su producto dividido por los tres mcd por parejas, mayor que N. El coeficiente en una marca determina el par que la aporta, pues los diádicos son grandes. Por tanto en el grafo de puntos medios que comparten marcas todo grado es a lo sumo dos. Dos vértices no pueden compartir ambas marcas, por la media.

**Si las dos marcas de $Dw$ se comparten**, los coeficientes de los otros dos usuarios son idénticos. En efecto si fueran distintos, quitando a cada uno su mcd con el propio $D\pm1$ se obtendrían dos divisores de w cuyo mcm superaría a $N^{1/2+7\delta}$ por las mismas cotas. Llamar $F+\sigma$ al coeficiente repetido, con $\sigma=\pm1$. Divide a $2w$, por lo que $w=(F+\sigma)m$ con m impar, $m\le N^{16\delta}$. Los otros dos vértices son
$$
                  F(D-1)m,\qquad F(D+1)m.                          \tag{2}
$$
Se tiene $F\ne D$ pues si no el centro se repetiría. Si uno de (2) también tiene grado dos, su otro vecino tiene que ser $D(F-\sigma)m$ por la misma regla. Su marca con coeficiente $D\mp1$ coincide con la otra marca del segundo vértice de (2) si está en rango. De modo que la componente tiene tres o cuatro vértices. En el segundo caso las cuatro marcas posibles son $(F\pm1)(D\pm1)m$ y puede faltar la mayor de ellas.

**Un vecino adicional por pareja de la forma (2).** Elegir $\epsilon$ de modo que $3\mid D+\epsilon$. Poner $r=3^{\nu_3(m)+1}\le 3m$. Desde $Y=F(D+\epsilon)m$ usar el paso inferior $s=(D+\epsilon)m/r$ entero y mayor que t. El nuevo vecino es
$$
               z=(rF-1)(D+\epsilon)m/r .                          \tag{3}
$$
No es reserva por el tamaño de sus factores antes de dividir por r. Ningún coeficiente $E+\eta$ de las marcas de puntos medios divide a z. En efecto el mcd con $rF-1$ es a lo sumo $1+rN^{9\delta}$ por resta tras ajustar las potencias de dos. La diferencia no se anula porque r es impar mayor que uno. Si $E+\eta\ne D+\epsilon$, el producto de esta cota por $N^{10\delta}m$ es menor que $E+\eta$, contradicción al dividir $rz$. Si son iguales, para que divida z se necesitaría $r\mid m$, imposible.

Los vecinos adicionales son distintos entre parejas distintas. Si dos expresiones (3) coinciden, $D+\epsilon$ divide a $r(r'F'-1)(D'+\epsilon')m'$. El mismo argumento de tamaños, ahora con el factor adicional $r\le 3N^{16\delta}$, fuerza $D+\epsilon=D'+\epsilon'$. Después de cancelar este factor,
$$
                     m F-m'F'=m/r-m'/r'.
$$
El lado izquierdo es múltiplo de $\min(F,F')$ y el derecho menor en valor absoluto. Por imparidad de m y $m'$ coinciden F y $F'$, y m y $m'$. Se trata de la misma pareja. En las componentes de cuatro vértices usamos (3) para las dos parejas, intercambiando D y F en la segunda.

## 4. Suma de las solicitudes

Cualquier componente de tamaño $k\le4$ con al menos $k+1$ vecinos contados en §3 cubre sus solicitudes. En efecto $k(2\delta L+2\log T)\le B$. Sólo se requiere la suma de capacidades. Quedan cubiertas todas las componentes de cuatro, las de tres con a lo sumo un terminal y las de dos o uno sin terminales. No puede haber dos terminales adyacentes, por los intervalos disjuntos de [reservas](reservas.md), válidos antes de ampliarlos para cualquier coeficiente diádico.

* En un terminal aislado sólo falta a lo sumo $[2\log(TP/w)]_+$. Hay a lo sumo uno con $w<P/2$, por separación de sus partes diádicas mayores que P en el intervalo de longitud $P/2$ junto a N. Éste cuesta a lo sumo $2\delta L+2\log T$. Para $P/2\le w<TP$ hay $O_t(1)$ terminales pues están en una franja de longitud TP y son múltiplos de una potencia de dos común mayor que $P/(2T)$. Cuestan $O_t(1)$ en total.
* En la componente de tres con dos terminales, éstos son (2) con $\sigma=-1$, y $2F<D-1$ porque el menor es terminal. Hay tres vecinos con la elección adicional. La falta positiva implica
$$
          m^3(F-1)(D^2-1)< T^3 N^{3/2}.
$$
Como $N\le 2mFD$ para N grande por terminalidad, al cuadrar resulta $m^3D/F=O_t(1)$. Así m y la razón $D/F$ son acotados, D y F comparables con P según t, y hay $O_t(1)$ ternas de parámetros. Cada una deja $O_t(1)$ sin cubrir por tener las tres partes impares comparables con P.

**Parejas con terminal.** Quedan las componentes de dos con el terminal $Dw$ y el otro vértice $Fv$, que comparten
$$
       z=(D-1)w=(F+\epsilon)v,\qquad
       \frac{wv}{z}=\frac{a}{b}
$$
en términos irreducibles impares. Tenemos $b\mid\gcd(D-1,F+\epsilon)$ y $b\le N^{10\delta}$. La falta positiva en los dos vecinos exige $wv<T^2N$. Como $z>N/2$, se cumple $a/b<2T^2$ y el coste por pareja no supera $2\log(2T^2b)$.

Todas estas parejas dan la misma aproximación racional a N. En efecto $w=(F+\epsilon)a/b$ y
$$
             |N-DF a/b|\le w+D a/b<N^{1/2+8\delta}.
$$
Dos aproximaciones distintas estarían separadas por al menos $\min(DF,D'F')/(bb')\ge N^{1-36\delta}$ por divisibilidad diádica. Así $DF a/b$ es constante, y por imparidad también lo son DF, a y b por separado.

Poner $r_0=\max(\log2,\log b)$, $K=\log(2T^2)$. Dos valores distintos de $\log D$ distan al menos $r_0$, ya que $b\mid D-1$ y la razón diádica entre dos D es uno módulo b. D determina F y hay a lo sumo dos signos por D, cada uno determinando la pareja. La falta total de las parejas es a lo sumo
$$
  4(1+9\delta L/r_0)(K+\log b)
      \le 4K+40\delta L+36\delta L(K/\log 2+1).
$$
Junto con los casos anteriores queda menos de $L/4$ por elección de $\delta$. En consecuencia $A(V)+\sum_v J(v)-L/4\le(L+B)|V|$. Combinando con §2 y usando $C(v)+J(v)=B+G(v)$ se llega a
$$
 (L+B)(|S|-|V|)\le L/4+\sum_{d\ {\rm malo}}\log\ell
                                      -\sum_{v\in S}(G(v)-c(v)).   \tag{4}
$$

## 5. Dos potencias grandes en un mismo vértice

Seleccionar la mayor potencia mala $d=\ell^i$ de cada base con pérdidas. Su coste por todos los niveles es a lo sumo $\min\{\log d,\log\ell+\log(d/W)\}$. Denotar el último múltiplo de d por $y=A b d$ con A diádico y b impar, nueva notación. Como antes $y\in S$ y $N-y<d$. Llamar doble a un punto de S divisible por dos potencias seleccionadas. No puede haber una tercera pues $W^3>N$.

Si $b=1$, y no es doble. Usar $G(y)$ y el término de H cuando $c(y)=0$. Si $c(y)>0$, se aplica el último caso de [ampliar](ampliar.md) con el siguiente ajuste. Tenemos $d>N^{0.98}$ y $i\ge2$. Para $i\ge3$ la cuenta total de niveles cuesta a lo sumo $L/3+(1/2+\delta)L$. Para $i=2$ con $\ell<W$ sólo cuesta el último nivel, a lo sumo $L/2$. En ambos casos $G(y)-c(y)\ge (0.96-12\delta-0.08)L-2\log T$ basta. Para el caso restante se incluyó E en H, pues ahora el nivel inferior puede ser malo.

Para $b>1$ se dispone de un segundo testigo $Y=y-bd\pm d\in S$ por saturación de los pasos ordinarios de d. Si ninguno de los dos testigos es doble, utilizar la prueba de [mínimo §3](minimo.md) con $d\ge W$. En la primera rama la razón $w(y)w(Y)/(T^2N)$ es mayor que $d/(32T^2)$, y en la segunda es mayor que $d/(2AT^2)$ con $A^3\le N/d$. Por ambas cotas
$$
    C(y)+C(Y)-\log d\ \ge\
       (1/6-5\delta/3)L-2\log(32T^2).
$$
Aun descontando $2B+0.16L$ queda margen para N grande. Los testigos no dobles no se vuelven a cobrar por otra base.

En un punto doble v los dos módulos elegidos están entre W y $N/W$. Como $w(v)\ge W^2$ se cumple
$$
            G(v)\ge(1-16\delta)L-2\log T .
$$
Si al menos un módulo no es primo, su coste es a lo sumo $(1/4+\delta/2+2\delta)L$, y el del otro a lo sumo $(1/2+\delta)L$. Por tanto $G(v)-c(v)$ cubre incluso ambos completos. Para cada grupo con tal testigo elegir un solo testigo de este tipo y darlo por pagado.

En todos los grupos pendientes con testigo doble, el punto doble es Y, de dos módulos primos. En efecto, por la segunda hipótesis, y está demasiado cerca del extremo para ser doble de dos primos. En Y dedicar a cada grupo a lo sumo la mitad de $G(Y)-c(Y)$. Usar también $G(y)$ entero pues y no es doble y $c(y)=0$ por cercanía al borde. Se tiene
$$
 w(y)\ge N-Y-2d > \tfrac12 N^{1/2+20\delta},\qquad
 G(y)\ge 28\delta L-2\log(2T).
$$
Si $c(Y)=0$, la suma cubre $(1/2+\delta)L$. Si $c(Y)>0$, entonces $N-Y>N^{0.98}$ y $w(y)>N^{0.98}/2$, con lo que basta incluso $G(y)$ solo. No hay reutilización del presupuesto.

Así los dos últimos términos de (4) suman a lo sumo H. Se obtiene la desigualdad anunciada. El argumento se aplica a todo subconjunto de S dejando fijas las reservas, y H no aumenta. Si $H\le3L/4$, la diferencia de cardinales es estrictamente menor que uno. Por Hall y la asignación separada de R queda probada la inyección.

## 6. Comprobaciones y límites

En [P635Root](../../lean/Erdos/P635Root.lean) se comprueban la unicidad por separación tras multiplicar en cruz, el balance de las solicitudes y las desigualdades para puntos dobles. [P635Reserved](../../lean/Erdos/P635Reserved.lean) trata la ventana de una reserva, la separación diádica como cota de un divisor común, la recuperación de pares de vecinos mediante conjuntos finitos y los márgenes numéricos de [reservas](reservas.md) y [ampliar](ampliar.md). Las desigualdades lineales sobre pesos se verifican con variables racionales. El recuento por niveles, el argumento de las componentes y la conclusión global son pruebas en papel.

Ejecutar `python3 experiments/635/root.py` para [ensayar](../../experiments/635/root.py) los desplazamientos por potencias de tres en tres escalas y la unicidad de la aproximación con cinco razones de partida en cada una. [Salida](../../experiments/635/root.txt). Se imponen condiciones de prueba específicas, sin pretender alcanzar el umbral asintótico ni la independencia global en el ensayo de colisiones.

Lecturas independientes por IA sobre [reservas](../review-635-marcas.md), [los traslados](../review-635-reservas.md), [el cambio a dos marcas](../review-635-doble.md), [las potencias grandes](../review-635-ampliar.md), [las componentes de §3](../review-635-rectangulos.md) y [los vértices dobles](../review-635-dobles.md).

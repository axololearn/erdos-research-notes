# Un resto de orden cuatro tercios en la traslación de las funciones de criba

30 de diciembre UTC. [Frontera](frontera.md). Se combinan el paso exacto de [uniforme](uniforme.md) y la contracción de [umbral](umbral.md), con la sugerencia del segundo lector del equipo de conservar una potencia adicional del coste en esa contracción. El desplazamiento en el argumento será ahora $2a$.

## 1. Resultado y alcance

En las [condiciones de reloj](reloj.md), para $u\ge1.99$ se tiene
$$
 f(u+2a)-C a^{4/3}\le\liminf g\le\limsup g\le F(u+2a)+C a^{4/3},       \tag{1}
$$
con C absoluto. En particular, para K fijo suficientemente grande y $a=e^{-K}$, las clases de coste a lo sumo K con primos hasta $N^{1/u}$ dejan al menos orden $a^{7/3}N$ posiciones sin cubrir en todo intervalo de longitud N suficientemente grande, tomando
$$
                             u=2-2a+C' a^{4/3}
$$
para cierta constante absoluta $C'>0$. Basta tomar $C'$ suficientemente grande ya que $f'(2+)=e^\gamma$ y $V(P)\gg a$. Así el máximo hueco para r primos elegidos con ese coste es $O_K(r^{2-2a+C'a^{4/3}})$ por el último argumento de umbral.

Como en las notas anteriores, el resto explícito describe el cambio de las funciones con a en el límite en N. No se afirma un resto uniforme que admita $K=K(N)$ creciente.

## 2. Errores de la recursión

Sea $U=1.99$, $p=4/3$. Usar las iteraciones $l_j,h_j$ de umbral §1. Definir para $w\ge U-1$
$$
   D(a,w)=\lim_{j\to\infty}\left((f(w+2a)-l_j(a,w))_+
                     +(h_j(a,w)-F(w+2a))_+\right).
$$
Los dos sumandos decrecen y su suma está acotada por $F(w)-f(w)$ por la monotonía de las funciones y las cotas iniciales. Poner $Q(a,w)=D(a,w)/a^p$.

Se tiene con alguna constante absoluta A
$$
 Q(a,w)\ \le\ A e^{-w}
    +\mathbf1_{w\ge U}\int_1^{1/a}v^p Q(av,wv-1)\,dv .               \tag{2}
$$
En efecto para $a\ge.005$ basta la caída factorial de $F-f$. Para $a<.005$ el error inferior se anula en $w<U$ y para $w\ge U$ se estima por la recursión (3) de uniforme con $\delta=2$, que vale si $w>1$. El error superior, para $w>2$, se estima por la recursión intercambiada. Se pasa al límite j por dominación para a fijo en ambas. Si $U-1\le w\le2$, el error superior está acotado ya en la etapa inicial por
$$
      (1/H_a(w/2)-F(w+2a))_+\ll a^2 .
$$
Basta la expansión uniforme de umbral §2 para el primer término y $F(w+2a)=2e^\gamma/(w+2a)$ pues $w+2a\le3$. Esto prueba (2).

## 3. Norma con peso

Para una función medible no negativa q definida en $[U-1,\infty)$ poner
$$
     M(q)=\int_U^\infty w^{p+1}e^{w/10}q(w)\,dw,\qquad
     Tq(w)=\frac{\mathbf1_{w\ge U}}{w^{p+1}}
                     \int_{\max(U,w-1)}^\infty(t+1)^p q(t)\,dt .
$$
Hay $\lambda<1$ con $M(Tq)\le\lambda M(q)$. Al intercambiar por Tonelli, el multiplicador relativo del integrando original a cada $t\ge U$ es
$$
    \frac{10(t+1)^p}{t^{p+1}}\left(e^{1/10}-e^{(U-t)/10}\right).
$$
Es continuo y tiende a cero. Para ver que siempre es menor que uno, basta probar
$$
       A(t)+B(t)> e^{1/10},\qquad
       A(t)=\frac{t^{p+1}}{10(t+1)^p},\qquad B(t)=e^{(U-t)/10}.
$$
La suma es convexa, pues $A''/A=p(p+1)/(t^2(t+1)^2)>0$ y $B''>0$. En tres se tiene
$$
  .2044<A(3)<.2045,\qquad .9039<B(3)<.9040 .
$$
Para la primera basta elevar al cubo. Para la segunda usar los polinomios de Taylor de órdenes tres y cuatro en $-.101$. La derivada de la suma en tres es $4A(3)/9-B(3)/10$, entre cero y $.0006$.
Luego la tangente da en todo $t\ge U$ una cota inferior mayor que $1.1083-1.01\cdot.0006>1.107$, mientras $e^{1/10}<1.106$ por la serie exponencial. Esto prueba la contracción.

## 4. Mayorantes independientes de a

En (2), para $w\ge U$ la parte donde $wv-1<U$ tiene integrando acotado por $v^p A e^{-(wv-1)}$ y sólo aparece si $w<U+1$, con $v<(U+1)/U$. Aumentando A a $A'$ absorbemos esa parte en $A'e^{-w}$.

Fijar $0<b\le1$ y poner
$$
       q_0=b^{-p}(F-f),\qquad q_{j+1}(w)=A'e^{-w}+Tq_j(w).
$$
Para todo $b\le a\le1$ se tiene $Q(a,w)\le q_j(w)$ por inducción, pues en (2) los nuevos valores $av$ pertenecen al mismo rango y el cambio $t=wv-1$ da exactamente el operador T tras extender el límite superior a infinito. No usamos la medibilidad del supremo sobre a.

Como $M(q_0)<\infty$ para b fijo, se tiene $\limsup_j M(q_j)\le A'M(e^{-w})/(1-\lambda)$. Además $Tq(w)\ll M(q)$ en todo el dominio por la cota de $(t+1)^p/(t^{p+1}e^{t/10})$ para $t\ge U$. Resulta $Q(a,w)\ll1$ independientemente de b, y se concluye (1).

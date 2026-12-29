# Ínfimo del exceso de ciclos cerca del punto crítico

29 de diciembre de 2026 UTC. Refinamiento de [bosques](bosques.md) con su notación. [Comparación](frontera.md). Para cada entero $d\ge3$ existe $\epsilon_d>0$ tal que si $1/(d-1)<p<1/(d-1)+\epsilon_d$, tomando el único $t\in(0,1)$ con
$$
             t=p(1-(1-t)^{d-1}),
$$
se tiene
$$
 \inf_{G:\ 2m\ge dn,\ m>0}\frac{\mathbb E Z(H)}m
   =y_*=\frac1d\mathbb E(\operatorname{Bin}(d,t)-2)_+ .            \tag{1}
$$
El ínfimo recorre grafos simples finitos. En particular si $s=\log(p(d-1))\downarrow0$, el miembro derecho es asintótico a $4(d-1)s^3/(3(d-2)^2)$. Lo que se mejora es la comparación con grafos irregulares. La cantidad de la derecha procede del árbol d-regular.

## 1. El coste local

En una iteración finita de [bosques (2)](bosques.md), sea b el grado del vértice considerado, $v_j=pu_j\in(0,1]$ las entradas multiplicadas por p y $w_j=1-\prod_{\ell\ne j}(1-v_\ell)$ las salidas. Con K como en esa nota, definir
$$
 y(v)=\frac1b\mathbb E\left(\sum_j \operatorname{Bern}(v_j)-2\right)_+,
 \qquad
 D_b(v)=\frac1b\sum_j\log\frac{(\min(b,K)-1)v_j}{w_j},
$$
con sumandos independientes en y. Por [bosques (4)](bosques.md) vale $D_b\le A_d y^{1/3}$.

**Lema.** Para $b=d$ e y suficientemente pequeño, a igual y el máximo de $D_d$ se obtiene con entradas iguales.

Escribir $v_j=r z_j$, con r su media, de modo que $\sum z_j=d$. Basta considerar $D_d>0$, pues en las entradas iguales es positivo para $r>0$. Ordenando de mayor a menor, la segunda cota de producto de [bosques §2](bosques.md) implica
$$
              v_1/v_3<(d-1)^{d/(d-2)},\qquad v_3^3\le d y.
$$
Por tanto $r\to0$ con y y el tercer $z_j$ está separado de cero. Para cada j el cociente $w_j/r$ se prolonga a $r=0$ como polinomio con valor $d-z_j$. Todos estos valores están separados de cero porque entre los índices distintos de j queda al menos uno de los tres mayores. Ninguna coordenada normalizada puede tender a cero manteniendo $D_d>0$, pues el correspondiente logaritmo tendería a menos infinito con el resto acotado por arriba. Así cualquier límite de z cuando $y\to0$ y $D_d>0$ tiene todas sus entradas positivas y cumple
$$
 0\le D(0,z):=\frac1d\sum_j\log\frac{(d-1)z_j}{d-z_j}\le0.
$$
La última desigualdad es la media aritmético-geométrica sobre los d menos uno vecinos distintos de j para cada j. La igualdad obliga a $z=\mathbf1$ dado que $d\ge3$. Esto localiza todos los candidatos con valor positivo en cualquier entorno prefijado de $\mathbf1$ cuando y es pequeño.

En tal entorno se tiene $y(rz)=r^3 P(r,z)$ con P polinómico y $P(0,z)=\sum_{i<j<k}z_i z_j z_k/d>0$, por desarrollo de las probabilidades. Fijar $h=y^{1/3}$ y resolver $h=rP(r,z)^{1/3}$ para r como función suave de h y z cerca de $(0,\mathbf1)$, usando que la derivada en r es positiva allí. El resultado en h cero es idénticamente r cero. Tras la sustitución, $D_d$ es suave incluso en h cero por la prolongación de $w_j/r$. El hessiano en $(0,\mathbf1)$ restringido a las direcciones $\sum \xi_j=0$ está dado por
$$
 -\frac{1-(d-1)^{-2}}{d}\sum_j\xi_j^2.
$$
Se obtiene derivando $D(0,z)$. Por continuidad hay una bola convexa fija alrededor de $\mathbf1$ en ese hiperplano donde el hessiano sigue siendo negativo definido para h pequeño. La simetría hace estacionario a $\mathbf1$ para todo h fijo. Esto prueba el lema.

## 2. Una recta de soporte

Para entradas iguales a r llamar $f(y)=D_d(r\mathbf1)$, con $y=y(r\mathbf1)$. Cerca de cero es una función analítica de $h=y^{1/3}$ por la inversión anterior. Se tiene
$$
 f(y)=\log\frac{(d-1)r}{1-(1-r)^{d-1}}=\frac{d-2}2r+O_d(r^2),
 \qquad y=\frac{\binom d3}{d}r^3+O_d(r^4).
$$
Así $f(y)=c_d y^{1/3}+O_d(y^{2/3})$ con $c_d>0$ y es estrictamente cóncava en algún intervalo $(0,y_0)$, como se ve derivando la serie en h. El cociente $(1-(1-r)^{d-1})/r=\sum_{j=0}^{d-2}(1-r)^j$ decrece estrictamente de $d-1$ a uno. Esto prueba la existencia y unicidad de t para p en el rango indicado, reduciendo $\epsilon_d$ si hace falta. Además $t\to0$ y $f(y_*)=s$. Se deduce la equivalencia cúbica de (1).

Sea $\lambda=f'(y_*)$, que tiende a infinito cuando $s\to0$ y satisface $\lambda y_*\sim s/3$. Para b igual a d, el lema y la concavidad dan
$$
                     D_d(v)\le s+\lambda(y(v)-y_*).              \tag{2}
$$
En efecto vale para $0<y<y_0$ tras reducir $y_0$ conforme al lema. Para $y\ge y_0$ vale también si s es bastante pequeño por la cota uniforme $D_d\le A_d y^{1/3}\le A_d$.

Poner $\alpha=d/(d-1)$ y para $b\ge2$ entero definir
$$
 g_b=\log\frac{\min(b,K)-1}{d-1}-\alpha(1-d/b).
$$
Se tiene $g_d=0$ y $g_b\ge\eta_d>0$ si $b\ne d$, por convexidad estricta de $x\log(x-1)$ entre 2 y K y por $g_b\ge\log((K-1)/(d-1))-\alpha>0$ para $b>K$, eligiendo K con desigualdad estricta. Como $\sup_{y\ge0}(A_d y^{1/3}-\lambda y)\to0$ y $s-\lambda y_*>0$, para s suficientemente pequeño (2) se extiende simultáneamente a todo b con $g_b$ sumado a la derecha.

## 3. Suma, poda y aproximación

Sean $m',n'$ los parámetros del núcleo de grado mínimo dos. En una iteración finita sobre ese núcleo
$$
 \sum_i b_i D_{b_i}(v_i)
 \ \ge\ 2m's+\alpha(2m'-dn')+\sum_i b_i g_{b_i}.
$$
En efecto después de restar el lado derecho sólo queda la suma de los logaritmos de entradas originales $u_j$ sobre salidas $w_j$, no negativa globalmente por la monotonía en las iteraciones. Aplicando la versión ampliada de (2) y pasando al límite,
$$
 \sum_i B_i\ge 2m'y_*+\alpha(2m'-dn')/\lambda ,
$$
con $B_i$ como en [bosques (3)](bosques.md). Cada vértice podado cuesta a lo sumo una arista. Por tanto $2m'-dn'\ge(d-2)(m-m')$. Como $\lambda y_*\to0$, el lado derecho domina $2my_*$. La cota inferior de (1) se sigue de [bosques (3)](bosques.md).

Para la otra dirección, tomar grafos d-regulares de cintura tendente a infinito, cuya existencia es el teorema clásico de Erdős y Sachs. En el árbol d-regular la iteración desde uno da $pu_j=t$ en el límite por monotonía y maximalidad del punto fijo. En cada grafo de cintura mayor que $2R+1$, la bola de radio R en toda raíz es igual a la del árbol. Al calcular el inverso del tamaño de la componente se puede acoplar la percolación dentro de esa bola. Si no llega a distancia R ambos tamaños son iguales. En otro caso ambos inversos son a lo sumo $1/(R+1)$. Así el único paso de desigualdad de [bosques §1](bosques.md), la comparación de los inversos, cuesta a lo sumo $n/(R+1)$ en esperanza total. Dividir por $m=dn/2$ y dejar crecer R demuestra la aproximación al ínfimo.

## 4. Qué sucesiones se aproximan al ínfimo

Reduciendo $\epsilon_d$ si es preciso, para cada p **fijo** del rango anterior, una sucesión de grafos admisibles tiende al ínfimo de (1) si y sólo si se cumplen las dos condiciones
$$
   2m/n\to d,\qquad
   \Pr\{\text{la bola de radio R en una raíz uniforme es la del árbol d-regular}\}
      \to1 \quad\text{para cada R fijo}.
$$
La suficiencia se sigue del mismo acoplamiento en bolas de §3. En las raíces excepcionales el inverso del tamaño sigue acotado por uno, y se usa $2m/n\to d$ al dividir por m.

Para la necesidad, en la extensión de (2) a grados $b\ne d$ se puede reservar la mitad de la brecha $g_b$, eligiendo $\epsilon_d$ menor. Sea $M$ la suma de los grados del núcleo distintos de d y $\Delta$ la suma sobre raíces del núcleo de la diferencia de inversos esperados entre el grafo y su árbol de recubrimiento. Las diferencias son todas no negativas por [bosques §1](bosques.md). Poniendo $\ell=m-m'$ y $z=n-n'$ resulta
$$
 \mathbb E Z-my_*
 \ge \Delta+\frac{\eta_d M}{4\lambda}
 +\frac{\alpha}{2\lambda}(2m-dn+d(z-\ell))
 +\left(\frac{\alpha(d-2)}{2\lambda}-y_*\right)\ell.
$$
En efecto $\mathbb E Z=\Delta+\sum_i B_i/2$ en el núcleo y se conservan los términos no negativos en la suma de §3. Todos los coeficientes son estrictamente positivos para s pequeño y p fijo. Por tanto $\Delta,M,2m-dn,z,\ell$ son $o(m)$ y $n\sim2m/d$.

Fijar R. Dentro del núcleo las raíces que a distancia a lo sumo R ven algún grado distinto de d son $O_{R,d}(M)$, contando hasta el primer vértice de grado distinto por caminos recorridos en sentido inverso. En las raíces restantes todas las bolas de radio R tienen tamaño a lo sumo $L=1+d+\cdots+d^R$. Si una de ellas contiene un ciclo, hay una contribución al menos
$$
                      \frac{\min(p,1-p)^{dL}p}{L(L+1)}
$$
a $\Delta$ por esa raíz. En efecto exigir abiertas todas las aristas internas de la bola y cerradas las de salida determina la componente entera con probabilidad al menos $\min(p,1-p)^{dL}$. Al explorarla como en [bosques §1](bosques.md) se prueban aristas sólo hacia vértices aún no descubiertos. Las aristas abiertas probadas forman un árbol sobre esa componente. Una arista adicional del ciclo queda sin probar y uno de sus levantamientos como hijo de una copia descubierta sigue disponible. En el acoplamiento se pueden generar primero todos los estados en el grafo y completar las ramas omitidas con variables nuevas independientes. Con probabilidad p ese hijo adicional está abierto y el árbol tiene al menos un vértice más. La diferencia de inversos es entonces al menos $1/(L(L+1))$.

Así hay $o(n)$ raíces con ciclo en la bola y grados locales iguales a d. Al restaurar los vértices podados hay a lo sumo z raíces nuevas y a lo sumo $\ell$ vértices del núcleo donde se conectan aristas restauradas. Entre las raíces regulares a radio R, cada punto de conexión puede afectar a lo sumo L de ellas por los caminos de grados d. Esto prueba la necesidad. En particular ningún grafo finito del rango alcanza el ínfimo, pues una sucesión constante violaría la condición de las bolas para R grande.

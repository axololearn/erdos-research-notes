# Muy pocos máximos de un producto consecutivo pueden cambiar por un mismo factor

30 de diciembre de 2026 UTC. Usamos $P=P_k$ como en [valores críticos](criticos.md). Estudiamos la pérdida de grado que aparece en (2) de esa nota. Para cualquier real $R>1$, uniformemente en R, y cualquier $\varepsilon>0$,
$$
    \#\{(v,w)\in\mathbb R^2:P'(v)=P'(w)=0,\
                   |P(w)|=R|P(v)|\}\ll_\varepsilon k^\varepsilon.      \tag{1}
$$
En particular el mcd B de aquella nota tiene grado $O_\varepsilon(k^\varepsilon)$. Si $g=\deg B$, su cota (3) admite el exponente $(2k-2-g)/k$ en lugar de $1+1/k$, con denominador $k^{2k-2-g}EG\|B\|$. Para una cota efectiva se calcula g por Euclides. El argumento asintótico de esta nota no da constantes prácticas.

Se emplean el método del determinante de [Bombieri y Pila](https://people.maths.ox.ac.uk/pila/Ovals.pdf) y la [definibilidad de la gamma positiva en la estructura o-minimal de van den Dries y Speissegger](https://doi.org/10.1112/S0024611500012648). Usamos la consecuencia de descomposición celular de que en una familia definible de subconjuntos de la recta el número de componentes conexas está acotado uniformemente. No se necesita un resultado de conteo para funciones de varias variables. El punto delicado son familias con R variable. En particular, limitarse al límite real ordinario cuando las dos alturas se acercan no bastaría.

## 1. Una interpolación de los máximos

Escribir $a=(k+1)/2$. Los puntos medios entre raíces consecutivas, medidos desde $-a$ y reflejados al semieje derecho, son
$$
   0\le x\le a-3/2,\qquad x\in a+1/2+\mathbb Z.
$$
En la celda de centro x, por reflexión de Euler y recurrencia,
$$
      \pi|P(-a+x+z)|=\Gamma(a+x+z)\Gamma(a-x-z)\cos(\pi z),
                        \qquad |z|<1/2.                             \tag{2}
$$
En efecto $P(-a+t)=\Gamma(a+t)/\Gamma(1-a+t)$ y el valor absoluto del seno de $\pi(a-t)$ es el coseno indicado. Hay un solo máximo en cada celda por Rolle.

Ahora dejamos variar x continuamente en ese intervalo y a sobre los reales grandes. Para $X=x/a$ sea $f_a(X)$ el máximo en $|z|<1/2$ del logaritmo del miembro derecho de (2), restando $2\log\Gamma(a)$ y dividiendo todo por a. Esta familia es definible en la estructura anterior, que incluye las funciones analíticas restringidas y la exponencial.

Poner $w_a(t)=\psi(a+t)-\psi(a-t)$, con $\psi$ la derivada logarítmica de gamma. Se tiene $0<w_a'(t)\le\pi^2/3$ para $|t|\le a-1$ por la serie $\psi'(y)=\sum_{j\ge0}(y+j)^{-2}$. Por tanto la función en z es estrictamente cóncava, con máximo único determinado por
$$
            \pi\tan(\pi z)= w_a(aX+z).                              \tag{3}
$$
El máximo depende analíticamente de X, también en los extremos por extensión local. La derivada $f_a'(X)=w_a(aX+z)$ es positiva para $X>0$, pues z es entonces positivo por el signo de la derivada en cero. En cero $z=f_a(0)=0$.

Por Stirling, uniformemente en $0\le X\le1-3/(2a)$,
$$
 f_a(X)=f(X)+o(1),\quad
 f(X)=(1+X)\log(1+X)+(1-X)\log(1-X).                           \tag{4}
$$
Basta comparar el valor en $z=0$ con el máximo sin el factor coseno. Mover los dos argumentos de gamma a lo sumo $1/2$ cuesta $O(\log a)$ antes de dividir por a. En compactos de $0<X<1$ también $f_a'(X)\to f'(X)=\log((1+X)/(1-X))$ uniformemente por (3) y la expansión de $\psi$.

## 2. No hay una relación polinómica de grado fijo

Los pares buscados dan, con a lo sumo cuatro elecciones de signos de posición, puntos de la cuadrícula de denominador $k+1$ en la gráfica
$$
 Y=g_{a,h}(X)=f_a^{-1}(f_a(X)+h),\qquad h=(\log R)/a>0.            \tag{5}
$$
El dominio es un intervalo, posiblemente vacío o un punto. Probamos que para cada d fijo y a suficientemente grande ninguna de estas gráficas con interior está contenida en una curva algebraica de grado a lo sumo d. Por analiticidad basta lo mismo para cualquier subintervalo abierto.

Supongamos lo contrario con $a\to\infty$. Tomando subsucesiones podemos suponer $h\to h_*\in[0,f(1)]$, donde $f(1)=2\log 2$. En cada paso usaremos que un polinomio de grado acotado, aun con coeficientes complejos, se puede normalizar a norma uno y extraer un límite no nulo. Si se anula sobre gráficas que convergen puntualmente en un intervalo fijo, el límite se anula sobre la gráfica límite.

**Caso interior.** Si $0<h_*<f(1)$, hay convergencia puntual por (4) en $0<X<X_0=f^{-1}(f(1)-h_*)$ hacia $Y=f^{-1}(f(X)+h_*)$. Cuando $X$ sube a $X_0$, con $t=X_0-X$ y $u=1-Y$,
$$
                u\log(1/u)\sim f'(X_0)t.
$$
Así $u\sim f'(X_0)t/\log(1/t)$. Esta función no satisface relación polinómica en t. En efecto, entre los monomios $t^i u^j$ con coeficiente no nulo tomar el de menor $i+j$ y, en caso de empate, menor j. Los demás son de orden estrictamente inferior en magnitud.

**Traslación infinitesimal.** Si $h_*=0$, reemplazar Y por $X+hZ$ en cada relación antes de normalizar. El grado sigue acotado y el nuevo polinomio es no nulo. Para $0<X<1$ la gráfica transformada converge por el teorema del valor medio a $Z=1/f'(X)$. Con $t=1-X$ se tiene $Z\sim1/\log(1/t)$, de nuevo imposible para una función algebraica por el mismo argumento, ahora con i y luego j mínimos.

**Extremo mayor.** Si $h_*=f(1)$, el dominio real puede contraerse a cero. Prolongamos la identidad al eje imaginario cerca de cero. Existe un disco fijo $|X|<\rho$ en que todas las $f_a$ con a suficientemente grande se prolongan holomórficamente, con $f_a\to f$ allí uniformemente en compactos y con f dada por (4) usando la rama real en cero. En efecto, en $|z|\le1/4$, $|X|\le\rho$,
$$
 w_a(aX+z)\longrightarrow \log(1+X)-\log(1-X)
$$
uniformemente por Stirling en un sector contenido en el semiplano derecho. Para $\rho$ pequeño el módulo de la derecha es menor que la mitad del mínimo de $|\pi\tan(\pi z)|$ en $|z|=1/4$. Por Rouché, (3) tiene exactamente una solución, simple, en ese disco de z. Depende holomórficamente de X, se identifica en cero con la rama real, y la expresión de la derivada da el límite al integrar desde cero. Sólo se usa análisis complejo para esta convergencia.

Las $f_a$ son pares con coeficientes reales, así que $f_a(is)$ es real para s real pequeño. En un segmento fijo $0\le s\le\rho'$ con $0<\rho'<\rho$, acortado si es necesario, decrece estrictamente por convergencia de la segunda derivada y $f''(0)=2$. Como $h\to f(1)$ desde valores menores que el máximo de $f_a$, $f_a(is)+h$ está en el interior de la imagen real de $f_a$ en ese segmento para cada a suficientemente grande. Aquí la desigualdad estricta en el extremo superior se debe a que la gráfica tenía dominio con interior. El inverso creciente es analítico en ese intervalo de valores. Por tanto la identidad polinómica se prolonga desde X real cercano a cero hasta $X=is$ a lo largo del segmento. Sustituir $X=is$ en los polinomios. Al pasar al límite para $0<s\le\rho'$ se obtiene una relación para
$$
                 Y=f^{-1}(f(1)+f(is)).
$$
Pero $f(is)=-s^2+O(s^4)$, de donde $u=1-Y\sim s^2/(2\log(1/s))$. Ahora el monomio dominante minimiza $i+2j$ y luego j. Esto termina los tres casos.

## 3. Conteo uniforme en la cuadrícula

Fijar d positivo y $M=(d+1)(d+2)/2$. Por §2 y la cota uniforme en familias definibles de una variable, cada polinomio no nulo de grado a lo sumo d corta la gráfica en $O_d(1)$ puntos para a suficientemente grande. Los coeficientes se toman como parámetros, al igual que a y h. Los dos extremos del intervalo se cuentan por separado.

Por la misma cota uniforme, partir el interior en $O_d(1)$ intervalos y puntos de modo que cada monomio $G(X)=X^i g_{a,h}(X)^j$, $i+j\le d$, tenga derivadas de signo constante o nulas hasta orden M en cada intervalo. Las derivadas de esta familia analítica en su dominio son definibles. A distancia al menos b de los extremos del intervalo,
$$
              |G^{(r)}(X)|\ll_d b^{-r},\qquad 0\le r<M.
$$
En efecto $|G|\le1$. Para $r>0$ tomar una diferencia finita de orden r y paso $b/(2r)$ en el lado en que $|G^{(r)}|$ sea mayor o igual que en X, posible por monotonía y signo. El teorema del valor medio para esa diferencia da la estimación.

Poner $q=k+1$. Los extremos a distancia $\le1/q$ cuestan $O_d(1)$ puntos de la cuadrícula. Cubrir el resto por $O_d(\log q)$ tramos diádicos de longitud a lo sumo b y distancia mínima b a los extremos. En un tramo, para M abscisas distintas en un subintervalo de longitud $\ell$, el determinante de sus M monomios es
$$
                O_d\big((\ell/b)^{M(M-1)/2}\big).
$$
Basta pasar de las filas de evaluación a las de diferencias divididas sucesivas. Las de orden r quedan acotadas por $O_d(b^{-r})$ por el valor medio y se extrae el producto de las diferencias de abscisas. Para puntos de la cuadrícula un determinante no nulo tiene módulo al menos $q^{-S}$ con $S=\sum_{i+j\le d}(i+j)=d(d+1)(d+2)/3$.

Dividir cada tramo en $O_d(q^{2S/(M(M-1))})$ subintervalos con $\ell/b\le c_d q^{-2S/(M(M-1))}$ para $c_d>0$ suficientemente pequeño. En cada uno todos los determinantes se anulan. Los puntos quedan en un solo polinomio no nulo de grado a lo sumo d por rango, así que hay $O_d(1)$ puntos. En total obtenemos
$$
              O_d((\log q) q^{2S/(M(M-1))}).
$$
El exponente tiende a cero con d. Tomarlo menor que $\varepsilon/2$ y absorber las longitudes acotadas prueba (1). La uniformidad se refiere a R incluso si depende de k. No se concluye que los conjuntos de valores críticos sean disjuntos, ni que el problema de los mcm esté resuelto.

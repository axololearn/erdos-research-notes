# Estabilidad de las marcas exponenciales frente a polinomios

[Contexto](exponencial.md) y [ventanas de primos de Cinna Davis](https://itsdavis.com/solved-conjectures/results/erdos-357-distinct-consecutive-sums/prime-windows/). Se trabaja con todos los índices de una racha, a diferencia del resultado para índices dispersos. La curvatura límite puede ser exactamente la exponencial, caso donde el criterio (3) de Davis deja de aplicarse.

## 1. Afirmación

Fijar $C\ge1$, $\delta>0$ y un entero $d\ge1$. Para $t\to\infty$ considerar, en $0\le i\le\lfloor\delta t\rfloor$, marcas enteras
$$
 X_i=b_t+t^2 F_t(i/t)+O(C),\qquad F_t(x)=A_t e^x+\int_0^x P_t(u)\,du ,
$$
donde el error tiene módulo a lo sumo C, $1/C\le A_t\le C$, $P_t=c_t+B_t$ es un polinomio real de grado a lo sumo d, $B_t(0)=0$ y los coeficientes están acotados por C en módulo. La norma de un polinomio es el máximo de los módulos de sus coeficientes. No hay cota para $b_t$. Pedir que los huecos sean positivos y estrictamente crecientes y que sean distintas todas las diferencias $X_j-X_i$ con $1\le j-i\le L(t)$, para cualquier función fijada $L(t)\to\infty$.

* Para **cualquier sucesión** admisible de parámetros y listas es necesario
$$
       \|B_t\|=O(1/t),\qquad |c_t|=O(t^{-\epsilon})
                                                               \tag{1}
$$
para algún $\epsilon>0$. En particular se excluye, para toda escala, una perturbación cuadrática de las marcas con coeficiente tendente a cero pero de módulo mucho mayor que $1/t$.
* Los t que admiten alguna lista tienen densidad cero en $[T,2T]$ cuando $T\to\infty$, tanto con medida exterior de Lebesgue como contando enteros. La elección del polinomio es libre para cada t, incluso tras conocer todas sus fases logarítmicas.

Esto permite aislar los coeficientes que podrían sobrevivir en escalas excepcionales. La exponencial sin perturbación está entre ellos.

## 2. Fases inversas

Pasar a una subsucesión con $A_t\to A$ y $P_t\to P$. En $0<x<\delta$ la pendiente límite $f(x)=Ae^x+P(x)$ es positiva y su derivada es al menos uno. En efecto el hueco de índice i, contando desde 1, es al menos i y dividido por t vale $f(i/t)+o(1)$ uniformemente. Comparar huecos de dos índices para obtener $f(y)-f(x)\ge y-x$ si $x<y$. El inverso g de f y el inverso local $g_t$ de $f_t=F_t'$ están bien definidos en cualquier compacto interior del intervalo de pendientes para t suficientemente grande. Allí convergen los inversos con sus derivadas hasta orden dos por las fórmulas de derivación.

Fijar $x_0=\delta/2$. Para H grande fijado y primos p entre H y $(1+\rho)H$, con $\rho>0$ fijo suficientemente pequeño, hay un intervalo abierto alrededor de $y_0=H f(x_0)$ tal que todos los $y/p$ están en tal compacto, con preimágenes en $(\delta/4,3\delta/4)$. Si para algún y en ese intervalo
$$
              \left\| t g_t(y/p)-p/2 \right\|_{\mathbb R/\mathbb Z}<1/H       \tag{2}
$$
para r de esos primos, tomar los enteros próximos i. Las diferencias $X_{i+p}-X_i$ valen $ty+O_{C,\delta,d}(1)$ para t suficientemente grande según H. En efecto la regla del punto medio para $F_t'$ da
$$
 t^2(F_t((i+p)/t)-F_t(i/t))
       =tp f_t((i+p/2)/t)+O_{C,\delta,d}(p^3/t).
$$
La variación por el redondeo en (2) es $O_{C,\delta,d}(p/H)$, y $p\le L(t)$ finalmente. Esto es imposible por integridad y unicidad si r es una constante suficientemente grande, fijada antes de H.

Usaremos el siguiente criterio en un intervalo cerrado de y de longitud positiva dentro del anterior. Si para cada combinación entera no nula de un vector de fases reales se pueden quitar constantes y dividir por un factor que tiende a infinito, con convergencia en $C^2$ a una función analítica no constante, las fases módulo uno se distribuyen uniformemente cuando y recorre el intervalo con medida uniforme. En efecto quitar pequeños entornos de los finitos ceros de la derivada límite y usar integración por partes en cada tramo restante da cancelación para cada carácter. Dejar disminuir la longitud de los entornos y aplicar el criterio de Weyl, o aproximar funciones continuas por polinomios trigonométricos. Sirve también en cualquier subintervalo fijo de longitud positiva.

## 3. Cuándo se distribuye el vector entero

Primero supongamos $P\ne0$. Para cualesquiera r primos de la ventana y enteros $m_p$ no todos nulos,
$$
                     \sum_p m_p g(y/p)
$$
no es constante en un intervalo. Para probarlo prolongar la rama creciente de f hacia la derecha hasta el primer cero de su derivada o hasta infinito. Si su valor final es finito, en él la derivada de g diverge. En una supuesta identidad continuar hacia la derecha. El menor primo con coeficiente no nulo alcanza primero ese extremo, con las otras derivadas acotadas, imposible.

Si el valor final es infinito y P es constante no nula, derivar la identidad daría una combinación nula de $1/(y-pP)$ con polos distintos. Si P tiene grado $a\ge1$, se tiene cuando $v\to\infty$
$$
 g(v)=\log(v/A)-\frac{P(\log(v/A))}{v}
                          +O((\log v)^{2a}/v^2).
$$
En efecto $f(x)\sim Ae^x$, así que $g(v)=\log(v/A)+o(1)$. Sustituir en $g(v)=\log(v/A)+\log(1-P(g(v))/v)$ primero da error $O((\log v)^a/v)$ respecto al logaritmo y luego la expansión escrita. La identidad exige $\sum m_p=0$ y que se anule el polinomio
$$
                 \sum_p m_p p\,P(z-\log p).
$$
Comparando dos coeficientes consecutivos desde el más alto se tendría $\sum m_p p=0$ y $\sum m_p p\log p=0$. Lo último contradice la factorización única. Se aplica por tanto §2 con factor t a las fases de (2), obteniendo (2) simultáneamente y una contradicción. De ahora en adelante $P_t\to0$.

Poner $b=\|B_t\|$. Con $v=y/p$ y $z=\log(v/A_t)$, para cualquier entero fijo $j\ge1$ se tiene en $C^2$
$$
 g_t(v)=z-\sum_{k=1}^{j}\frac{c_t^k}{k v^k}
             -\frac{B_t(z)}v+O\left(|c_t|^{j+1}+b(|c_t|+b)\right).     \tag{3}
$$
El inverso depende analíticamente de los coeficientes en un entorno uniforme del compacto por el teorema implícito. Para $B_t=0$ se usa el logaritmo exacto y se desarrolla en $c_t$. La diferencial en la dirección $B_t$ en el origen es $-B_t(z)/v$. Taylor con los coeficientes restantes da el resto uniforme, también después de derivar en v.

Si $tb\to\infty$ pasar a una subsucesión con $B_t/b\to B$ de norma uno y sin término constante. Considerar una combinación m de las fases. Si $\sum m_p\ne0$ tomar el factor t. En otro caso sea j el primer entero positivo con $\sum m_p p^j\ne0$, que existe por Vandermonde. En (3) usar ese j y dividir la combinación, tras quitar constantes, por $t\max(b,|c_t|^j)$. Tomar subsucesiones para que los dos cocientes con el máximo, con signo, converjan para $1\le j\le r$ (las potencias de 1 a r ya forman una matriz invertible). La función límite es una combinación de
$$
              y^{-j}\sum m_p p^j,\qquad
              y^{-1}\sum m_p p B(\log(y/A)-\log p),
$$
con al menos un coeficiente no nulo. El segundo numerador es un polinomio no nulo por el argumento de los dos coeficientes. Si $j=1$ tiene grado positivo, porque $\sum m_p p\ne0$. Si $j>1$ las potencias son distintas. En ambos casos la combinación es no constante. Esto vuelve a dar (2), descartando toda subsucesión con $tb\to\infty$.

Finalmente si $tb$ es acotado y $t|c_t|^j\to\infty$ para cada entero fijo $j\ge1$, el mismo argumento funciona con el término de B despreciable tras la división. Esto demuestra (1), pues si no existiese $\epsilon$ bastaría tomar sucesivamente $t\to\infty$ con $|c_t|>t^{-1/n}$ al paso n.

## 4. Las fases de tamaño acotado

En el producto de círculos indexado por los primos considerar una realización $\omega=(\omega_p)$ de coordenadas uniformes independientes. Para casi toda realización vale la siguiente propiedad simultánea. Para todo par de enteros positivos r y m y todo racional $\rho\in(0,1)$, para todos los H diádicos suficientemente grandes y cualquier vector $|a_k|,|d_k|\le m$ existe un grupo de r primos p en $[H,(1+\rho)H]$ para el que los números
$$
           \omega_p+\sum_{k=1}^m a_k(p/H)^k
                 + (p/H)\sum_{k=0}^m d_k\log^k(p/H)                 \tag{4}
$$
caen módulo uno en un arco de longitud a lo sumo $1/(4H)$.

Para demostrarlo fijar primero los parámetros discretos. Una red de paso $c_m/H$ para los coeficientes tiene tamaño polinómico en H y permite un error uniforme de a lo sumo $1/(16H)$ en (4). En cada punto de la red los números siguen siendo independientes uniformes. Con $8H$ cajas, la cuenta de Poisson de [la nota anterior](exponencial.md#primos-con-fases-cercanas) da probabilidad de fallo a lo sumo $O(\sqrt H)\exp(-c_{\rho,r} H/(\log H)^r)$ para ese punto. La unión sobre la red todavía da una serie convergente en H. Borel–Cantelli y la intersección numerable dan lo afirmado.

Supongamos que para una sucesión admisible $t\to\infty$ las fases $(t\log p\bmod 1)_p$ convergen coordenada a coordenada a un $\omega$ con esa propiedad. Por (1) y extracción podemos suponer $t B_t\to D$ y que para algún l no negativo
$$
       t|c_t|^k\to\infty\quad(1\le k\le l),\qquad
       t c_t^{l+1}\to u\in\mathbb R.
$$
En efecto alguna potencia fija ya da límite cero tras multiplicar por t. Basta extraer límites hasta esa potencia y tomar la primera no divergente en módulo.

Aplicar (3) con $j=l+1$. El vector de funciones
$$
       t\log(y/A_t),\qquad -t c_t^k/(k y^k)\quad (1\le k\le l)
$$
se distribuye uniformemente módulo uno en cualquier intervalo fijo de y como en §2. En cada combinación tomar el primer término no nulo, de orden estrictamente mayor que los posteriores, y aplicar el criterio de §2. El resto de la fase $tg_t(y/p)-p/2$, tras restar la primera coordenada de ese vector y las otras ponderadas por $p^k$, converge módulo uno uniformemente para p fijo a
$$
       -\omega_p-\tfrac12-\frac{u(p/y)^{l+1}}{l+1}
                    -\frac{p}{y}D(\log(y/(pA))).
$$
En $y_0=H f(x_0)$, salvo signo y el medio común, es de la forma (4) con coeficientes independientes de H. Elegir $\rho$ racional como en §2 y luego H grande diádico y r primos como en (4).

En un intervalo fijo suficientemente pequeño alrededor de $y_0$, cada uno de esos r restos queda a distancia menor que $1/(2H)$ de un mismo punto del círculo para t suficientemente grande. Por distribución uniforme se puede aproximar con la primera coordenada el opuesto de ese punto con error menor que $1/(4H)$ y simultáneamente hacer que las otras coordenadas, aun multiplicadas por los $p^k$ fijados, aporten en conjunto un error menor que $1/(4H)$. Se pide una caja abierta de volumen positivo, que puede depender de H. Se obtiene (2), contradicción.

## 5. De límites de fases a densidad

Las fases $(t\log p\bmod1)_p$ se distribuyen según la medida producto para t uniforme en $[T,2T]$. Basta comprobar los caracteres de soporte finito, por factorización única. Para t entero también, pues ningún logaritmo de racional positivo distinto de uno puede ser entero por la trascendencia de e. Sea K la intersección sobre n de las clausuras de los vectores de fase de t admisibles mayores que n. Es compacta en un espacio metrizable compacto. Por §4 todo punto de K pertenece al conjunto nulo de realizaciones sin la propiedad. Dado cualquier abierto que contiene K, todos los admisibles suficientemente grandes tienen sus vectores dentro, por compacidad. Mayorando la indicadora de un entorno de K por una función continua de integral arbitrariamente pequeña se obtiene la afirmación de densidad, incluso sin pedir regularidad de L.

## Control

[Revisión de las inversas](../review-357-inversas.md) y [del argumento de densidad](../review-357-perturbacion.md). Esta ampliación es una prueba en papel. En la búsqueda por «Erdős 357», «exponential», «perturbations», «polynomial» y «prime lengths» la comparación directa sigue siendo la de Davis enlazada al principio. Su condición (3) para la curvatura límite no descarta que las perturbaciones desaparezcan en el límite y sigan afectando a las fases después de multiplicar por t.

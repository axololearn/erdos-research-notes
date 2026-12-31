# Cuándo sobrevive al redondeo una colisión exponencial

31 de diciembre UTC. [Antecedentes](retomar.md). En la [construcción de Davis §1](https://itsdavis.com/solved-conjectures/results/erdos-357-distinct-consecutive-sums/short-lengths/) se separan las sumas reales antes de redondear. Aquí se da una recíproca con otra constante para intervalos con margen de traslación. Se admiten escalas excepcionales de [la estimación en medida](exponencial.md). La localización del cruce real deja por resolver la igualdad entre enteros. En el modelo de las marcas redondeadas, la precisión $o(1/h)$ sí bastaría para demostrar un choque. Sigue abierta la existencia de esas aproximaciones en toda escala.

## 1. Dos versiones equivalentes de una construcción lineal

Escribir para $t>0$ y entero h positivo
$$
        \Phi_t(h)=t\log(e^{h/t}-1).
$$
La distancia al entero más cercano se denota por $\|\cdot\|$. Son equivalentes las dos afirmaciones siguientes.

* Hay constantes $a,b>0$ y una sucesión $t\to\infty$ para la que
$$
 h\,\|\Phi_t(k)-\Phi_t(h)\|\ge b
 \quad\text{si}\quad 1\le h<k\le at,\quad
                    \Phi_t(k)-\Phi_t(h)\le at.                     \tag{1}
$$
* Hay constantes $C\ge1$, $L>0$ y una sucesión $t\to\infty$ para la que, con $1/C\le A\le C$ y B real, variables con t, las marcas
$$
             \lfloor B+At^2e^{i/t}\rfloor,\qquad 0\le i\le Lt
$$
tienen todas sus diferencias positivas distintas tras descartar como mucho $o(t)$ índices. Se permite incluso modificar arbitrariamente $o(t)$ marcas y añadir errores reales uniformemente $o(1)$ antes de redondear.

La primera da la segunda **sin descartes ni cambios**, con L igual a $a/2$ y A constante suficientemente grande. En particular cualquiera de las dos refutaría $f(N)=o(N)$ para el problema 357. No afirmamos que toda construcción que lo refute deba usar esas marcas.

En efecto, con $A>4$ los huecos crecen estrictamente por la segunda derivada, y no superan $At e^L+1$. Si dos longitudes $h<k$ dan diferencias iguales, las diferencias reales, de tamaño al menos $Ath$, distan menos de dos. Sus logaritmos multiplicados por t distan menos de $2/(Ah)$. Restando el desplazamiento entero de los comienzos se obtiene la violación de (1) si $A>2/b$, pues la propia diferencia entre las fases no supera $Lt+2/(Ah)\le at$ para t grande.

## 2. Dos errores de redondeo

Trabajaremos sobre $0\le i\le \lambda t$, para $\lambda>0$ fijo, con las medias respecto a los índices enteros de ese intervalo. Para $0\le u\le Lt$ entero poner
$$
 Y_{i,u}= B+At^2\exp((i+u)/t),\qquad
 R_{i,u}=\{Y_{i,u}\}-1/2 .
$$
La media de R tiende a cero y la de su cuadrado a $1/12$ uniformemente en u, B y A del rango considerado. Para $u\ne v$ se tiene
$$
                  -1/48-o(1)\le\mathbb E R_{i,u} R_{i,v}
                                   \le 1/24+o(1).                    \tag{2}
$$
No se supone independencia.

Para verlo, si $M=M_t$ es real con $1\ll |M|\ll t^2$ y $|M|\to\infty$, la media de $\exp(2\pi i M e^{j/t})$ sobre los índices j tiende a cero. Si $|M|/t^2\to0$, la prueba clásica de la segunda derivada de van der Corput da
$O_\lambda(\sqrt{|M|}/t+1/\sqrt{|M|})$, pues la derivada segunda de la fase real es comparable a $|M|/t^2$ en módulo. Si $|M|\asymp t^2$, tomar diferencias con desplazamiento positivo fijo d. Las nuevas amplitudes $M(e^{d/t}-1)$ son de orden t y se aplica el caso anterior, seguido del lema de diferencias de van der Corput. Basta pasar a subsucesiones para agotar los casos. Véase también [la prueba de las dos derivadas en el 839](../839/separadas.md).

Así, por el criterio de Weyl, cada coordenada fraccionaria por separado tiende a uniforme. Pasar a una subsucesión en la que $u<v$, $\exp((v-u)/t)\to\rho$ y el par de partes fraccionarias tenga ley límite $\mu$ en el toro. Por la estimación anterior el carácter $(m,n)$ tiene media cero en $\mu$ si $m+n\rho\ne0$. Si $\rho=1$ y $m=-n\ne0$, la amplitud aún es $\gg t$ porque $v-u\ge1$. Para $\rho$ irracional o igual a uno la ley es entonces producto.

En el caso restante $\rho=p/q>1$ irreducible, la ley es invariante por $(x,y)\mapsto(x+q s,y+p s)$ para todo s real. En efecto todos los caracteres que pueden sobrevivir cumplen $mq+np=0$. Por tanto al calcular el producto de los errores se puede promediar primero en s uniforme módulo uno. Para cada $(x,y)$ ese promedio es
$$
 \frac1{pq}\sum_{\ell\ne0}\frac{e^{2\pi i\ell(px-qy)}}{4\pi^2\ell^2}
   =\frac{z^2-z+1/6}{2pq},\qquad z=\{px-qy\}.
$$
Se obtiene por Parseval con las series del diente de sierra, o por dos integraciones en la serie del polinomio de Bernoulli. Los extremos son $-1/(24pq)$ y $1/(12pq)$, y $pq\ge2$. Las discontinuidades del producto tienen masa cero en $\mu$ por las marginales uniformes, por lo cual son válidos los límites de las medias. Esto prueba (2), incluso para las sucesiones de parámetros escogidas después de buscar longitudes cercanas.

## 3. Una pareja fuerza muchas colisiones

Supongamos que la segunda afirmación se cumple y fijemos $a=L/5$, $\lambda=L/4$. Considerar una pareja en el rango de (1) con $h\|\Phi_t(k)-\Phi_t(h)\|< b$, donde $0<b<1/4$ se elegirá pequeño según L y C. Sea r el entero más cercano a $\Phi_t(k)-\Phi_t(h)$. Se tiene $r\ge1$ por $\Phi'_t(x)>1$ y $r\le at+1$. Se comparan las diferencias de longitud k que parten de i y de longitud h que parten de $i+r$. Sus extremos pertenecen a $[0,Lt]$ para $0\le i\le\lambda t$ y t grande.

La combinación real
$$
        D_i=Y_{i,r+h}+Y_{i,0}-Y_{i,r}-Y_{i,k}
$$
tiene módulo a lo sumo $1/8$ si b es suficientemente pequeño. En efecto la diferencia de longitud h es a lo sumo $Cte^Lh$ y el cociente entre las dos diferencias está entre $e^{-b/(ht)}$ y $e^{b/(ht)}$.

El paso a los pisos sin otras perturbaciones resta a $D_i$ la combinación análoga $R_i$ de errores centrados. Si los cuatro desplazamientos son distintos, por (2)
$$
       \mathbb E R_i^2\le 4/12+2(2/24+4/48)+o(1)=2/3+o(1).
$$
Si $r=k$ hay dos coeficientes +1 y uno $-2$, dando $6/12+2(1/24+4/48)+o(1)=3/4+o(1)$. La única otra coincidencia posible sería $r+h=k$, pero entonces $|D_i|=Y_{i,r}-Y_{i,0}\ge t/C$. Luego la norma cuadrática de la combinación de los pisos está acotada por $\sqrt{3/4}+1/8+o(1)<1$. Como es entera se anula en una proporción positiva uniforme de comienzos. Los dos intervalos son distintos. La equidistribución marginal de §2 implica que añadir perturbaciones uniformemente $o(1)$ antes de redondear modifica a lo sumo $o(t)$ marcas. Asimismo alterar o borrar $o(t)$ marcas pierde sólo $o(t)$ comparaciones, pues cada marca se usa en a lo sumo cuatro comienzos de esta familia. Esto contradice la hipótesis y completa la equivalencia.

[Control de las covarianzas](../review-357-sierra.md) y [segunda lectura](../review-357-colision.md).

## 4. Mayor tolerancia por el orden de los saltos

Se puede sustituir $1/8$ por **cualquier constante estrictamente menor que uno** en la condición de §3 sobre $|D_i|$. Este argumento da otra prueba que sólo usa la estimación de una frecuencia de §2. Enunciamos el refuerzo para cuatro desplazamientos cualesquiera, que pueden variar con t.

Sean $0<u,v<w\le Lt$ enteros con $u=v$ permitido. Si
$$
   D_i=Y_{i,0}+Y_{i,w}-Y_{i,u}-Y_{i,v},\qquad |D_i|\le c<1
                    \quad(0\le i\le\lambda t),
$$
la correspondiente combinación de pisos se anula en una proporción positiva de los índices, uniforme para L, C, $\lambda$ y c fijos.

En caso contrario tomar una sucesión con proporción tendente a cero. Pasar a límites
$$
  (1,e^{w/t},e^{u/t},e^{v/t})\to V=(1,d,a,b),\quad
                \max(a,b)\le d,\quad 1+d=a+b
$$
y a una ley límite de $\big(D_i,(\{Y_{i,j}\})_{j=0,w,u,v}\big)$ en $[-c,c]\times\mathbb T^4$. La identidad entre velocidades se sigue al dividir la expresión de $D_0$ por $At^2$. La ley es invariante por $(D,x)\mapsto(D,x+sV)$ para todo s real. Para verlo, tomar un carácter de vector entero m en las coordenadas circulares. Si $m\cdot V\ne0$, la amplitud es de orden $t^2$ y su media tiende a cero, incluso al ponderar por cualquier función continua de $D_i$. En efecto $D_i=D_0e^{i/t}$, así que bastan intervalos fijos de $i/t$, a los que se aplica la misma prueba. Si el producto escalar es cero el carácter se preserva al trasladar. Esto basta por densidad. Además, si $d=1$, la diferencia entre las dos coordenadas positivas es uniforme módulo uno, por §2 con $w\ge1$.

La función
$$
      J(D,x)=D-\{x_1\}-\{x_2\}+\{x_3\}+\{x_4\}
$$
toma valores enteros distintos de cero casi seguramente, pues sus discontinuidades tienen masa nula y es la combinación de pisos en los datos iniciales. Por invariancia y Fubini, para casi todo $(D,x)$ la función
$$
                     s\mapsto J(D,x+sV)
$$
toma valores enteros no nulos casi por doquier en la recta. Es constante entre saltos, por $1+d=a+b$, y cada salto se produce cuando un reloj $x_j+sV_j$ pasa por un entero. Los relojes de velocidades $1,d$ suman uno cada uno y los otros dos restan uno cada uno. Fuera de los saltos la función nunca vale cero.

Su media en $[0,R]$ tiende a D, porque cada reloj aporta parte fraccionaria de media límite $1/2$. Como $|D|<1$, ambos signos deben aparecer arbitrariamente lejos en la semirrecta positiva. Un cambio de positivo a negativo pasa necesariamente de $+1$ a $-1$ con dos saltos negativos simultáneos y ninguno positivo, en cierto instante $s_0$.

Considerar los instantes del reloj d inmediatamente anterior y posterior a $s_0$. Están a distancia estrictamente menor que $1/d$ de $s_0$, así que desde el anterior hasta el posterior no hay más saltos negativos, pues $a,b\le d$. El **último** salto positivo anterior a $s_0$ ha dejado valor $+1$, de modo que ha de ser doble para evitar un cero inmediatamente antes. El **primero** posterior a $s_0$ ha de ser doble por la misma razón desde $-1$. Los dos incluyen al reloj d, luego son justamente los dos instantes consecutivos considerados. Pero el reloj de velocidad uno no puede saltar en ambos si $d>1$, pues distan $1/d$. Si $d=1$, la coincidencia de esos dos relojes positivos se excluyó casi seguramente por uniformidad de su diferencia inicial. Esto prueba el refuerzo.

## 5. Tolerancia 5/3 cuando los cuatro extremos están próximos

En §4 se puede tomar **cualquier $c<5/3$ fijo** a cambio de exigir $w\le\delta t$ para cierta $\delta=\delta(c,C,\lambda)>0$. La conclusión sigue siendo una proporción positiva uniforme de colisiones.

Si no, habría sucesiones con $w=o(t)$ y proporción de colisiones tendente a cero. Pasar a subsucesiones con $D_0\to D_*$. Si $|D_*|<1$, aplicar §4 en una fracción inicial de longitud proporcional a t. Luego $1\le|D_*|\le c$, y para la ley límite se tiene $1\le |D|\le c$. Si hace falta cambiar conjuntamente $(D,x)$ por $(-D,-x)$, que cambia J de signo fuera de sus discontinuidades, podemos tomar $1\le D\le c$.

Considerar sólo las coordenadas x, y, z de las partes fraccionarias con desplazamientos $0,u,v$ respectivamente, además de D. La cuarta parte fraccionaria del grupo, la de desplazamiento w, viene determinada por J entero. Como en §4, casi seguramente J es entero no nulo. Es necesariamente positivo porque $D\ge 1$ y las dos partes fraccionarias con signo negativo en J suman menos de dos. Por tanto estudiamos un suceso que no puede ocurrir con probabilidad positiva,
$$
          0<x,y,z<1,\qquad 1-x+y+z<\alpha,\qquad
                       1/3<\alpha<2-c,\quad\alpha<1.                \tag{3}
$$
En efecto en (3) vale $J\le D-x+y+z<1$.

Para cada terna de enteros $(m,n,p)$ extraer simultáneamente por diagonal una subsucesión a lo largo de la cual
$$
           t^2|m+n e^{u/t}+p e^{v/t}|
$$
tiene límite finito o infinito. Las ternas de límite finito forman un subgrupo $\Lambda$ saturado (si un múltiplo no nulo pertenece, también la terna). La ley límite proyectada sobre x, y, z es invariante por todas las traslaciones que anulan módulo uno a $\Lambda$, por la prueba de §2 y unicidad de Fourier.

Como los tres desplazamientos son $o(t)$, cada terna de $\Lambda$ cumple $m+n+p=0$. Ninguna terna no nula con n y p del mismo signo débil puede pertenecer, pues
$$
 t^2|n(e^{u/t}-1)+p(e^{v/t}-1)|\ge t
$$
en tal caso. En particular el rango es a lo sumo uno (dos generadores independientes darían por combinación una terna no nula con $n=0$). Si el rango es cero, la ley es uniforme y (3) tiene medida positiva. Si hay un generador con $m=0$, se tiene $u=v$ eventualmente, pues los desplazamientos son enteros, y la ley es uniforme sobre $y=z$. Si se cambiaron los signos sigue siendo esa misma subvariedad. También se llega a (3).

Queda un generador primitivo con m no nulo, n y p de signos opuestos y de módulos distintos. La ley es invariante por el núcleo del carácter $mx+ny+pz$. En las variables positivas $1-x,y,z$ de suma menor que $\alpha$, su forma lineal sin la constante entera m recorre un intervalo abierto de longitud
$$
 \alpha\big(\max(0,-m,n,p)-\min(0,-m,n,p)\big)
                 \ge\alpha(|n|+|p|)>1 .
$$
Así (3) corta cada fibra del carácter en un abierto relativo no vacío. Al trasladar cada punto por la medida uniforme del núcleo, la probabilidad de (3) es estrictamente positiva. Integrar respecto a la ley límite contradice de nuevo la imposibilidad de (3). Queda probado el refuerzo.

## 6. El 5/3 es óptimo para una sola comparación

Dado $5/3<c<2$ presentamos un ejemplo con $w=o(t)$ y $1<D_i<c$ sin un solo cero en los pisos de esta comparación, para cierto $\lambda>0$ fijo. No se pide separar las demás comparaciones.

Sea $D'$ intermedio estricto entre $5/3$ y c. Buscaremos
$$
        D_0\to D',\qquad
        Y_{0,0}-2Y_{0,u}+Y_{0,v}\to1/3 .                         \tag{4}
$$
En efecto los dos valores a tiempo i son los iniciales multiplicados por $e^{i/t}$. Tomando $\lambda>0$ suficientemente pequeño, para todo $0\le i\le\lambda t$ y t grande, se cumple
$$
       1<D_i<c,\qquad 2-D_i<\theta_i<2D_i-3,\qquad
       \theta_i=Y_{i,0}-2Y_{i,u}+Y_{i,v}.
$$
Si $x,y,z$ son las partes fraccionarias de esos tres términos y hubiera un cero de los pisos, la parte fraccionaria en w sería $D_i-x+y+z<1$. Así $1-x+y+z<2-D_i$, luego
$$
             -2(2-D_i)< -(1-x)-2y+z <2-D_i .
$$
Imposible, pues esa expresión es congruente con $\theta_i$.

Para obtener (4) usamos, para X real positivo pequeño,
$$
 l_j=\log(1+jX),\quad P=2l_1-l_2,\qquad R=l_3-3l_2+3l_1 .
$$
Se tiene $P\sim X^2$, $R\sim 2X^3$, y la expansión
$$
 \frac{l_1}P=2\frac P R -1+\frac{R}{24P}
           -\frac7{1920}\left(\frac R P\right)^3+O(X^4).         \tag{5}
$$
Para comprobarla, la diferencia $l_1/P-2P/R$ comienza con $-1+X/12-5X^2/24+41X^3/80$, y $R/P=2X-5X^2+13X^3+O(X^4)$.

Hacer crecer r por múltiplos positivos de 24 y tomar
$$
      d=r^3,\quad u=2d^2/r-d+r/24,\quad v=2u-d,\quad w=3u-3d+r .
$$
Son enteros positivos en el orden requerido para r grande. Para d real cercano al elegido y u fijo, definir X por $l_1/P=u/d$ sobre la rama próxima a cero y $t=d/P=u/l_1$. Es posible por inversión de $P/l_1=X+O(X^2)$, y $X\sim r/(2d)$, $t\sim4d^3/r^2$. Escribir $r_*=tR$. Al d original, $r_*\sim r$ y (5) da para $g(s)=2d^2/s-d+s/24$
$$
         g(r_*)-g(r)=\frac7{1920}\frac{r_*^3}{d^2}+O(d X^4).
$$
Por $g'(s)\sim-2d^2/r^2$ entre ambos puntos, resulta
$$
               t(r-r_*)\longrightarrow 7/960 .
$$

Elegir $A=(D'-2/3)960/7$ y $B=0$. Corregir el d real usado al invertir a $\tilde d=d+1/(3At_0)$, con $t_0$ el t antes de corregir, sin cambiar ninguno de los enteros d, u, v, w de los desplazamientos. Para los nuevos valores $X,t,r_*$ aún vale $t/t_0\to1$ y $t(r-r_*)\to7/960$, pues $r_*=d R/P$ como función del argumento real d tiene derivada $O(d/u)=o(1)$ por la expansión de $R/P$ y la inversión analítica. Además $tP=\tilde d$ y $tl_1=u$. Así
$$
       v-tl_2=\tilde d-d,\qquad w-tl_3=3(\tilde d-d)+r-r_* .
$$
Al exponenciar, $At^2(e^{v/t}-1-2X)\to1/3$ y $At^2(e^{w/t}-1-3X)\to1+7A/960$. Restando los dos límites se obtiene $D_0\to2/3+7A/960=D'$, como se pedía. Aquí $w/t\to0$, y con este A también los incrementos redondeados son estrictamente crecientes.

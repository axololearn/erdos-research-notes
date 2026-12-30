# Primera bifurcación y racionales de representación única

30 diciembre UTC. [Comparación](frontera.md). Sea $I_n$ la **medida de Lebesgue**, sin dividir por dos, del conjunto de $x\in(0,2)$ para los que todas las representaciones
$$
                         x=\sum_{j\ge1} j\epsilon_j2^{-j}
$$
coinciden en los n primeros dígitos. Usamos la ventana de decisión de [Yu §5](https://zenodo.org/records/25107538/files/main.pdf).

**Proposición.** Hay una constante absoluta $C>0$ con
$$
                    I_n=\frac{C}{n}\left(1+O\left(\frac{\log n}{n}\right)\right).     \tag{1}
$$
Para cada q impar mayor que uno, o todos los racionales de $(0,2)$ con parte impar del denominador reducido igual a q tienen un continuo de representaciones, o para cada n suficientemente grande al menos $c2^n/n^2$ de los puntos $m/(q2^n)$ con $(m,q)=1$ en ese intervalo tienen representación única. Aquí c es absoluto, pero el comienzo del régimen puede depender de la primera trayectoria aislada. No se decide en cuál de estas situaciones está q igual a tres.

## 1. Transferencia hacia atrás

Para un resto terminal real no entero $0<y<n+2$, definir $f_n(y)$ como la fracción de los $2^n$ prefijos binarios que conducen a y sin ninguna decisión anterior, en el siguiente sentido. Cada prefijo determina su propio x sumando $2^{-n}y$ a su suma. Se pide que en ese x estén forzados los n primeros dígitos. Después de n no hay requisito. Siempre existe una continuación, ya que los intervalos de los dos dígitos cubren la banda admisible de cada resto y el error restante en escala original tiende a cero.

Se parte de $f_0=1$. Con el dígito cero el resto anterior es $y/2$, y la alternativa de usar n es imposible si y sólo si $y<n$. Con el uno es $(y+n)/2$, y la alternativa de omitirlo es imposible si y sólo si $y>2$. Por tanto
$$
 f_n(y)=\tfrac12{\bf1}_{y<n} f_{n-1}(y/2)
         +\tfrac12{\bf1}_{y>2} f_{n-1}((y+n)/2).                    \tag{2}
$$
Estas funciones son constantes en cada intervalo unitario abierto. Se omiten los enteros en todo cálculo de valores y variaciones, sin alterar las integrales. Cada prefijo da la medida $2^{-n}dy$ en su traslado y las partes forzadas no se solapan. Así
$$
 I_n=\int_0^{n+2}f_n(y)\,dy
   = I_{n-1}-\int_{n/2}^{n/2+1} f_{n-1}(y)\,dy.                    \tag{3}
$$
Escribir $a_n=I_n/(n+2)$, $M_n=\sup f_n$ y $V_n$ para la suma de saltos absolutos entre celdas consecutivas. Por (2),
$$
           M_n\le M_{n-1},\qquad V_n\le V_{n-1}/2+M_{n-1}.          \tag{4}
$$
Para la segunda desigualdad las dos partes toman valores de $f_{n-1}$ en intervalos disjuntos, de 0 a $n/2$ y de $n/2+1$ a $n+1$. Cada corte contra cero cuesta a lo sumo $M_{n-1}/2$, incluso si los cortes coinciden. En particular $V_n\le 2$.

## 2. Mezcla en un tramo

Llamar central a y si $n/4\le y\le3n/4$. Retroceder d pasos desde y, con $m=n-d\ge n/2$, eligiendo cada dígito al azar con probabilidad 1/2, de momento sin las dos restricciones de (2).

El resto a tiempo m es
$$
           Y_m=2^{-d}y+mU+\sum_{i=1}^d i2^{-i}\epsilon_{m+i},
           \qquad U=\sum_{i=1}^d2^{-i}\epsilon_{m+i}.
$$
En particular $Y_m$ es no entero y la distancia a $(m+2)U$ no supera $2+(n+2)2^{-d}$. Como U es uniforme en la cuadrícula de paso $2^{-d}$ de $[0,1)$, la distribución acumulada de $Y_m$ difiere de la uniforme en $(0,m+2)$ en $O(n^{-1}+2^{-d})$. Descomponiendo $f_m$ en una constante y sus saltos multiplicados por indicadores de semirrectas se obtiene
$$
         |\mathbb E f_m(Y_m)-a_m|\ll V_m(n^{-1}+2^{-d}).          \tag{5}
$$

Para cualquier y, $f_n(y)\le\mathbb E f_m(Y_m)$, pues se ignoraron exclusiones. Si y es central, el coste de reponerlas es a lo sumo $24(d/n)M_m$. En efecto, a tiempo $j=n-b$ con $0\le b<d$, sólo se podría violar (2) si $Y_j\le2$ o $j+2-Y_j\le2$. Cada uno de estos dos restos es al menos $2^{-b} n/4$ por la expresión anterior aplicada a y y al complemento (con todos los dígitos cambiados). Por ello el suceso es imposible salvo si $2^{-b}\le8/n$. En ese caso para cada lado la cuadrícula da probabilidad a lo sumo $2/j+2^{-b}\le12/n$. Usar la unión y el hecho de que (2) equivale a contabilizar $f_m(Y_m)$ sólo cuando no hubo violación.

Obtenemos primero una cota inferior auxiliar. Tomar $d=\lfloor n/128\rfloor$. Para n grande la probabilidad de que $Y_m$ sea central en su propia escala es al menos $7/16$ por la estimación de distribución acumulada. La probabilidad de alguna exclusión es a lo sumo $24/128$, por lo que queda al menos $1/4$. El mínimo central de $f_n$ es por tanto al menos un cuarto del mínimo central de $f_m$. Es positivo para todo $n\ge2$, pues $f_2=1/4$ y en adelante siempre está permitido algún sumando de (2). Iterando $O(\log n)$ veces hasta entrar en un rango acotado resulta
$$
                      a_n\gg n^{-A}                               \tag{6}
$$
para alguna constante absoluta A, pues la zona central ocupa una fracción positiva del intervalo.

## 3. Aproximación relativa y constante positiva

Tomar ahora $d=\lceil2\log_2 n\rceil$. Iterando (4) d veces y usando $V_{n-2d}\le(n+1)M_{n-2d}$ por el número de celdas, se obtiene $V_{n-d}\ll M_{n-2d}$. Por (3) y monotonía de M,
$$
    |a_{n-j}-a_n|\ll (d/n) M_{n-2d}\qquad (0\le j\le 2d).
$$
Así (5) y la reposición de las exclusiones dan
$$
       M_n\le a_n+O((d/n) M_{n-2d}),\qquad
       f_n(y)=a_n+O((d/n) M_{n-2d})\quad\text{en el centro}.         \tag{7}
$$

Justificamos que $M_n\le2a_n$ para todo n suficientemente grande. Si fallara en algún n grande, por (7)
$$
               M_n\ll(d/n)M_{n-2d}.
$$
Entonces $a_{n-2d}\le a_n+O((d/n)M_{n-2d})\ll(d/n)M_{n-2d}$, así que vuelve a fallar en $n-2d$. Repetir un número fijo entero $B>A$ de veces, recalculando d en cada paso. Todas las escalas son todavía equivalentes a n y obtenemos $M_n\ll_B(\log n/n)^B$, imposible por (6). Ahora $M_{n-2d}\le 2a_{n-2d}\le2a_n+O((d/n)M_{n-2d})$, de donde $M_{n-2d}\ll a_n$.

En (3) el intervalo retirado es central en escala $n-1$ para n grande. Por (7),
$$
                I_n=I_{n-1}\left(1-\frac1{n+1}
                          +O\left(\frac{\log n}{n^2}\right)\right).
$$
En consecuencia la razón de $(n+1)I_n$ a $nI_{n-1}$ es $1+O(\log n/n^2)$. El producto de razones positivas converge a una constante positiva y el error relativo de la cola es $O((\log n)/n)$. Esto demuestra (1), y
$$
                f_n(y)=\frac{C}{n^2}(1+O((\log n)/n))              \tag{8}
$$
uniformemente en el centro. Además $f_n(y)\gg n^{-2}$ siempre que $2<y<n$ y y sea no entero. Si $y>n/2$ retroceder con el dígito cero y se llega al centro de la escala $n-1$. Si $2<y\le n/2$ retroceder con el uno y luego con el cero. El primer resto $(n+y)/2$ es menor que $n-1$ para n grande y el segundo, $(n+y)/4$, es central en escala $n-2$.

## 4. Una trayectoria aislada crea muchas

Fijar q impar mayor que uno. En cualquier representación de un racional x de factor impar q los restos tienen exactamente denominador q a partir de alguna altura. Si en algún x de este tipo hay menos de un continuo de representaciones, al menos un prefijo válido tiene continuación única. En efecto, si cada prefijo tiene dos continuaciones distintas, pasar a sendos prefijos que las separen y repetir en cada uno produce un árbol binario completo de límites válidos. Es la propiedad de [Yu, lema 5](https://zenodo.org/records/25107538/files/main.pdf).

Sea $y_n$ el resto en la continuación única desde cierta altura $n_0$ donde ya se tiene el denominador q. Para todo n suficientemente grande se cumple $2<y_n<n$. Si $y_n\le2$, el último dígito tuvo que ser cero para que estuviera forzado, y $y_{n-1}=y_n/2$. Iterar hasta $n_0$ daría $0<y_{n_0}\le 2^{1+n_0-n}$, imposible para n grande. El otro extremo se trata con el resto complementario $n+2-y_n$, también de continuación única por cambio de dígitos.

Cada uno de los $2^n f_n(y_n)$ prefijos contado por (2) da un racional de la forma $m/(q2^n)$ con $(m,q)=1$. En efecto al multiplicar el objetivo reconstruido por $q2^n$ se obtiene el numerador $qy_n$ más un múltiplo de q. El prefijo es forzado y la cola es única, de modo que estos racionales tienen representación única y son distintos. Por la última observación de §3 hay al menos $c2^n/n^2$ para cada n suficientemente grande.

En particular, las siguientes afirmaciones sobre el factor q son equivalentes.

* Todos los racionales de ese factor en $(0,2)$ tienen un continuo de representaciones.
* No hay ninguna trayectoria aislada para ningún racional de ese factor.
* No hay ningún racional de ese factor con representación única.
* En alguna sucesión de n tendiendo a infinito sólo hay $o(2^n/n^2)$ puntos de expansión única en la malla indicada.

En efecto, la prueba desde un prefijo de continuación única vale aunque otras ramas del mismo racional formen ya un continuo. Deja abierta la posibilidad de que coexistan racionales de ambos tipos en un mismo factor. Al contar la malla no se exige que la parte diádica del denominador sea exactamente $2^n$.

## 5. Denominador exacto a niveles impares

En el segundo caso de la proposición hay además $\gg 2^n/n^2$ objetivos únicos de denominador reducido **exactamente** $q2^n$ para todos los n impares salvo $O_q(N/\log N)$ excepciones hasta N. La cuenta de excepciones es asintótica, una vez sobrepasado el comienzo de la trayectoria. El [revisor](../review-261-aisladas.md) observó el paso de paridad.

En efecto, para $4<y_n<n-2$, las dos posibilidades hacia atrás de (2) son válidas, y ambos restos anteriores pertenecen a $(2,n-1)$. El numerador a escala $q2^n$ es congruente módulo dos a $qy_n+qn\epsilon_n$. Todos los términos anteriores son pares. Para n impar elegir el último dígito que da la paridad impar. Ahora el número de prefijos disponibles es al menos una constante por $2^{n-1}/(n-1)^2$, por §3. No hay colisiones por unicidad y no se pierde el factor impar.

Si no se satisface el intervalo, para n grande uno de $y_n,n+2-y_n$ está en $(2,4)$. En los siguientes $\lfloor\log_2(n/8)\rfloor$ pasos esa cantidad se duplica cada vez, pues el nuevo valor no superará $n/2$ y queda forzado el dígito cero en la coordenada elegida. Así no se puede repetir la excepción en esos pasos. Contar trivialmente hasta $\sqrt N$ y por separación en el resto prueba la cota.

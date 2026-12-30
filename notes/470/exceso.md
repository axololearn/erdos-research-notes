# El exceso dos en soportes libres de cuadrados

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Para un entero impar el exceso dos es una vía directa a un contraejemplo del 470. En efecto el único divisor positivo de tamaño a lo sumo dos es uno, del que sólo hay una copia. Por complementación, si la suma de los divisores propios es $n+2$, tampoco puede representarse n. [Amitabha Tripathi](https://web.iitd.ac.in/~atripath/publications/prod_primes.pdf#page=5) plantean la ecuación impar $\sigma(n)=2n+2$. La [cota de diciembre para exceso cinco](https://aixiv.online/abs/2612.03764) trata una ecuación distinta.

**Proposición.** Todo n impar y libre de cuadrados con $\sigma(n)=2n+2$ es mayor que $10^{75}$ y tiene al menos 26 primos distintos. Cada conclusión se certifica sin suponer la otra. No hay afirmación de existencia.

## 1. El residuo del producto final

Supóngase tal n. Cada prefijo propio m de sus primos en orden creciente es deficiente. Si ya tiene exceso positivo, éste se multiplica al menos por el factor que resta, que es mayor que dos. Si es perfecto, añadiendo un primo nuevo se obtiene exceso $\sigma(m)>2$. El prefijo vacío es deficiente.

Para $m>1$, poner $a=\sigma(m)$, $D=2m-a$ y $R=n/m$. Se tiene $\gcd(n,\sigma(n))=1$, de modo que $\gcd(m,a)=1$. Cada primo posterior p cumple $\gcd(p+1,m)=1$. Además
$$
                   mR\equiv -1\pmod{a/2},\qquad
                   R\ge X=(-m^{-1}\bmod (a/2)).
$$
Se elige el representante no negativo. El módulo es al menos dos y el residuo es positivo. Proviene de $a\sigma(R)=2(mR+1)$.

Si queda uno o dos primos, el menor r ha de cumplir $rD<4m$. En efecto $\prod_{p\mid R}p/(p+1)\ge1-2/r$, mientras que por abundancia el producto es menor que $a/(2m)$. Así
$$
                     U=\left\lfloor(4m-1)/D\right\rfloor
$$
es una cota superior. Quedando dos primos $r<s$, el déficit después del primero es $Dr-a>0$. Por congruencia módulo D vale al menos $J=D-(a\bmod D)$, también cuando D divide a. De $(Dr-a)s=a(r+1)-2$ se sigue
$$
                       XJ\le rsJ \le U a(U+1).
$$
Si falla esta desigualdad, y $X>U$, se descartan todos los finales de uno o dos primos. Es una prueba simultánea sin iterar hasta U.

## 2. Dos enumeraciones

El [programa](../../experiments/470/exceso.py) importa la criba de [ocho](../../experiments/470/ocho.py). En cada nodo deficiente se conservan, en orden creciente, los primos siguientes que cumplen $\gcd(p+1,m)=1$. Para cada posible primer primo p del resto se prueba su rama con el mismo algoritmo sobre $mp$, salvo que $Dp<a-2$. En ese caso el exceso de $mp$ ya sería mayor que dos. Cada vez que se llega a abundancia o perfección se verifica que no hay exceso dos y se corta la rama por §1. El programa falla si no le alcanza la criba para justificar cualquiera de los cortes.

1. **Soporte.** Para un presupuesto restante t, multiplicar la razón $a/m$ por los t mayores factores admisibles $(q+1)/q$, comenzando en p. Si el resultado es a lo sumo dos se cierra también toda alternativa que empiece más tarde. Ignorar incompatibilidades entre los primos que faltan sólo aumenta la cota. Con $t=2$ se exigen ambos descartes de §1. Si una comprobación no se cumple se interrumpe el programa.
2. **Tamaño.** Se descarta la rama si $mX>10^{75}$. Sólo se calcula X cuando $m^2>10^{75}$, ya que $X<a/2<m$. A continuación, para cada p se añaden provisionalmente factores admisibles desde p hasta alcanzar razón al menos dos. Si, antes o en ese paso, el producto de los primos con m supera el límite, no hay posibilidad empezando en p ni en cualquier siguiente. Una lista más corta no llega a la abundancia, y otra al menos tan larga no reduce el producto. Si no se excede el límite, se explora sólo la primera incorporación y se repite el análisis en el nuevo nodo.

La ejecución `python3 -B experiments/470/exceso.py` usa Python 3.8 o posterior, sin dependencias, con aserciones habilitadas. [Recuentos](../../experiments/470/exceso.txt). Son 228708 nodos para la primera conclusión sobre soporte, con 200535 descartes finales simultáneos, y 6666361 para tamaño, con 5139822 descartes por el residuo. El límite de 700000 en la criba no pone un límite a un primo que pueda aparecer en una rama descartada matemáticamente. El caso con potencias no queda cubierto por este cálculo.

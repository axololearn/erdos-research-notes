# Qué momentos por clases determinan las proyecciones enteras

29 de diciembre de 2026 UTC. Lema auxiliar para [Erdős 711](fuentes.md). [Revisión de IA](../review-711-38.md) sin objeción invalidante tras excluir el paso cero. La consecuencia de reconstrucción entera es el objetivo de esta nota. No se reivindica prioridad para el paso ciclotómico. En una variable [Amoroso, proposición 1](https://iris.unito.it/retrieve/handle/2318/1944843/1212079/vanPI.pdf#page=7) tiene una desigualdad más completa sobre las multiplicidades en raíces de la unidad usando resultantes. El argumento que sigue usa las normas directamente en varias variables. Para el contexto de la reconstrucción por proyecciones ver [Alpers y Larman](https://arxiv.org/abs/1406.0781).

## Lema de propagación

Sea F un polinomio entero no nulo en cualquier número finito de variables, con grado total y suma de los valores absolutos de sus coeficientes a lo sumo N, con $N\ge3$. Si se anula con multiplicidad al menos K en $(1,\ldots,1)$, se anula en **cada** tupla de raíces d-ésimas de la unidad con multiplicidad al menos
$$
 h_d=\frac{K\,\omega(d)!}{d B^{\omega(d)}},\qquad B=8\log N,
$$
siempre que $1\le d\le K$ y $h_d\ge1$. Aquí K es entero positivo, $\omega$ cuenta primos distintos y multiplicidad real h significa que desaparecen todos los términos de Taylor de grado total estrictamente menor que h.

Para probarlo se induce sobre d. En $d=1$ no hay nada que hacer. Sea $k=\omega(d)>0$, $\zeta_d$ una raíz primitiva y $\xi$ una tupla de potencias de ella. Sea $\eta$ el coeficiente de $X^\nu$ en $F(\xi+X)$ con $j=|\nu|<h_d$. Es entero algebraico y cada conjugado tiene módulo a lo sumo $N^{j+1}$, por el desarrollo binomial.

Para cada potencia prima exacta $p^e\parallel d$ poner $u=d/p^e$. Entonces
$$
 h_u=h_d p^e B/k,\qquad B/k\ge8\log 2>2
$$
porque $2^k\le d\le K\le N$. Elevar cada coordenada de $\xi$ a un mismo exponente congruente con cero módulo $p^e$ y con uno módulo u. La nueva tupla $\xi'$ es de raíces u-ésimas y cada diferencia $\xi_i-\xi_i'$ es divisible por $1-\zeta_d^u$ en $\mathbb Z[\zeta_d]$. Por inducción, al desarrollar en $\xi'$ y trasladar hasta $\xi$, cada término que contribuye a $\eta$ lleva al menos $\lceil h_u\rceil-j$ factores de esas diferencias.

La norma absoluta de $1-\zeta_d^u$ en $\mathbb Q(\zeta_d)$ es $p^{\varphi(d)/\varphi(p^e)}$, pues en el subcuerpo de raíces $p^e$-ésimas se tiene $\Phi_{p^e}(1)=p$. Las divisibilidades de la norma de $\eta$ se multiplican al corresponder a distintos primos racionales. Si $\eta\ne0$,
$$
 \frac{\log|\operatorname{Norm}(\eta)|}{\varphi(d)}
 \ge \sum_{p^e\parallel d} \frac{(h_u-j)\log p}{\varphi(p^e)}
 \ge \tfrac12 h_d B\log 2
 > 2 h_d\log N .
$$
Esto supera la cota $(j+1)\log N$ de los conjugados. Por tanto $\eta=0$, como se quería.

Uniformemente para $d\le K$ y $N\le L^{O(1)}$ se tiene $B^k/k!=L^{o(1)}$. En efecto $d\ge(k+1)!$ da $k=O(\log L/\log\log L)$ y $k\log(eB/k)=o(\log L)$ para $k>0$ en ese intervalo.

## Reconstrucción

Sea $c_{x,p}$ una tabla de enteros sobre puntos de $\mathbb Z^2$ con soporte finito. Traducir para hacer ambas coordenadas no negativas y tomar N como antes para $F(z,w)=\sum c_{x,p}z^xw^p$. Si para K enteros t distintos y todo y se tiene
$$
 \sum_{x+tp=y} c_{x,p}=0,
$$
entonces para todos los d admitidos en el lema, todas las clases $(r,s)$ módulo d y todos $i+j<h_d$ se tiene
$$
 \sum_{\substack{x\equiv r\bmod d\\p\equiv s\bmod d}}
 c_{x,p}\, x^i p^j=0.
$$
En efecto $F(z,z^t)=0$ incluso para t negativos, trabajando en Laurent. Las divisiones sucesivas por los factores mónicos $w-z^t$ son exactas. Al sustituir una dirección aún pendiente los factores ya retirados son distintos de cero y se trabaja en un dominio íntegro. El producto de los K factores da multiplicidad al menos K en $(1,1)$, ya que los exponentes negativos son regulares allí. En cada tupla de raíces d-ésimas, aplicar los operadores $(z\partial_z)^i(w\partial_w)^j$ y usar la inversión de Fourier finita. Deshacer la traslación conserva la conclusión por el binomio. Si F era nulo la afirmación es inmediata sin la condición $K\le N$.

Así, para dos tablas de altura y diámetro polinómicos en L con los mismos histogramas en K direcciones enteras distintas, las sumas de los momentos anteriores coinciden. Se usa una cota común N para la diferencia. No importa la separación ni el tamaño de las direcciones.

## Núcleo de las incidencias de Hall

Supongamos $1\le M\le L^{O(1)}$ progresiones enteras de pasos p no nulos distintos y longitud L en una ventana de diámetro polinómico, con unión U de tamaño a lo sumo M. Poner $K=\lfloor L/(\log L)^2\rfloor$ y
$$
 S=\{(a_p+i p,p):0\le i<L-K\}.
$$
El número de familias de histogramas de subconjuntos de S en $t=0,\ldots,K-1$ es a lo sumo $(|S|+1)^{K M}=2^{o(|S|)}$ porque todas las proyecciones caen en U. Alguna familia de subconjuntos indistinguibles tiene por tanto tamaño al menos $2^{(1-o(1))|S|}$. Las coordenadas que varían en esa familia forman un conjunto $S'$ de tamaño $(1-o(1))|S|$ al menos. Para cada punto de $S'$ hay una diferencia de dos indicadores de la familia soportada en $S'$, no nula en ese punto.

En consecuencia, simultáneamente para todas las clases de todos los módulos admisibles del lema, ningún punto de $S'$ se puede separar de los demás de su clase en $S'$ por un polinomio real de grado total menor que $h_d$. Separar significa anular el polinomio en los demás puntos y dejarlo no nulo en el elegido. Basta emparejar con la diferencia de indicadores. Para cualquier $\delta>0$ fijo se cubren todos los $d\le L^{1-\delta}$ al crecer L y $h_d=L^{1-o(1)}/d$.

Hay una versión cuantitativa para extremos únicos de una proyección lineal real en una de esas clases, si $h_d>1$. Con m el entero $\lceil h_d\rceil-1$, el hueco entre el máximo y el segundo valor, dividido por el diámetro de la proyección, es a lo sumo
$$
 \left(\frac{\log(2|S|)}{2m}\right)^2.
$$
Una clase no vacía tiene al menos dos puntos por la condición constante y si todos los valores salvo el máximo coinciden se podría separar por una función afín. Para los otros casos hacer un cambio afín que envíe el intervalo entre el mínimo y el segundo valor a $[-1,1]$. Si el hueco relativo es b, el máximo se envía a $(1+b)/(1-b)$. En la identidad de momentos aplicar el polinomio de Chebyshev de grado m a la proyección cambiada. Los coeficientes de la diferencia son $0,\pm1$ y el del máximo es $\pm1$. El valor absoluto en el máximo queda acotado por $|S|$, mientras que allí vale
$\cosh(2m\operatorname{arctanh}\sqrt b)\ge \exp(2m\sqrt b)/2$.

## Qué falta

La implicación de histogramas a momentos usa todas las diferencias de altura pequeña con esos histogramas. La mera existencia de diferencias ambiguas para los momentos no basta. Incluso sin condición sobre la unión, registrar todos los momentos hasta grado $K/d$ en todas las clases de cada $d\le K$ sólo gasta
$$
 O\left(\sum_{d\le K}d^2 (K/d)^3\log L\right)=O(K^3\log K\log L)
$$
bits si la tabla binaria tiene diámetro y tamaño polinómicos, usando coordenadas trasladadas a esa escala. Es poco frente a $|S|=L^{4+o(1)}$ en el caso crítico. La prueba de núcleo aplicada directamente a este registro, sin histogramas, daría por sí sola la no separación y el control de extremos en ese régimen. Para utilizar la implicación hay que explotar el conocimiento de los histogramas, o producir otras consecuencias de la divisibilidad que sean costosas conjuntamente.

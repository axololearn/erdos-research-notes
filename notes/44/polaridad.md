# Un intervalo prohibido para el defecto modular

30 de diciembre UTC. [Frontera](frontera.md). La cuestión de Erdős admite extensiones enteras sin hipótesis modular. Aquí estudiamos un obstáculo para las extensiones que sí mantienen todas las diferencias distintas en un grupo.

**Proposición.** Sean G un grupo abeliano finito de orden impar v y S una regla modular de Golomb de tamaño impar $k\ge3$, es decir, las diferencias ordenadas de elementos distintos de S son únicas. Si $h=v-k(k-1)-1$ es positivo, entonces
$$
                          k\le(h+1)^2.
$$
La conclusión es independiente de la elección del prefijo. Por ejemplo, si se prescriben $1,2,4,8,13$ en un grupo cíclico, [Alexeev y Mixon, teorema 9](https://arxiv.org/pdf/2510.19804#page=8) excluyen además $h=0$. Por tanto en este caso con ambas paridades impares se exige $v\ge k^2-k+\sqrt k$.

## 1. Paridad compensada

Usamos las letras S, H y U también para los indicadores de S, de las h diferencias ausentes $H=G\setminus(S-S)$ y de $U=\{2x:x\in S\}$. Escribimos J para la función constante uno, $e$ para la masa en cero, productos para convoluciones y $S^-(t)=S(-t)$. H es simétrico y h es par. Como doblar es biyectivo, U tiene k puntos y también es regla modular. Sea P el indicador de las sumas de dos elementos distintos de S. Por la unicidad,
$$
           SS^-=(k-1)e+J-H,\qquad S^2=U+2P.
$$
Pongamos
$$
      F=US^-,\quad m=HS,\quad Q=F-J+m.
$$
En concreto $F(t)=|U\cap(t+S)|$. Reduciendo módulo dos,
$F\equiv S^2 S^-\equiv J+m$ porque k es impar. Así Q tiene valores pares no negativos, pues la única posibilidad negativa era $-1$. Además
$$
                 QS=(k-1)U+2HP. \tag{1}
$$
Esto se obtiene multiplicando la definición por S. El término $-UH$ se cancela con el de $HS^2$.

## 2. Caso del multiplicador

Si $F(t)=k$ para algún t entonces $U=t+S$. Por unicidad de diferencias F vale k una vez, uno salvo en esa posición y en h ceros. En todos los puntos con $m=1$ se debe tener F par, luego cero. Sin embargo
$$
            \sum m=kh,\qquad \sum m(m-1)\le h(h-1).
$$
Para la segunda suma basta fijar dos diferencias ausentes distintas y usar la unicidad en S. Hay al menos $h(k-h+1)$ puntos con $m=1$, luego $h\ge k$ si $h>0$.

## 3. Una línea con r coincidencias

Supongamos ahora $F(t)=r<k$. Hay $k-r$ valores $x\in S$ con $x+t\notin U$. Para cada uno de ellos, por no negatividad de Q y por (1),
$$
                  r-1+m(t)=Q(t)\le (QS)(x+t)=2(HP)(x+t)\le 2h.
$$
En particular $r\le2h+1$. Al sumar, cada $w\in H$ con $t-w\in S$ contribuye a lo sumo $2(k-r)$ al último producto de convolución con factor 2. Los demás contribuyen a lo sumo k, pues
$$
   2\sum_{x\in S} P(x+t-w)=(2PS^-)(t-w)
       =k+(k-1)S(t-w)-m(t-w)-F(t-w).
$$
Hay $m(t)$ elementos del primer tipo. Por tanto
$$
   (k-r)(r-1+m(t))\le2(k-r)m(t)+k(h-m(t)),
   \qquad
   (k-r)(r-1)\le kh-rm(t). \tag{2}
$$
Esta es una cota sumada en una línea. No se ha usado que cada punto de la línea tenga a lo sumo $2h$ incidencias con otras líneas sin puntos absolutos.

## 4. Cierre

Supongamos $k>(h+1)^2$. Por §2 no hay multiplicador. Si $r\ge h+2$ escribimos $r=h+1+s$ con $1\le s\le h$. De (2) se sigue $ks\le r(r-1-m(t))$. Para $s=1$, r es par y $m(t)\ge1$ por la paridad de Q, luego $k\le(h+2)h$, imposible. Si $s\ge2$, entonces
$$
      k\le h(h+1)/s+2h+1+s\le(h+2)(h+3)/2,
$$
por $(s-2)(h(h+1)-2s)\ge0$. Para $h\ge4$ esta cota es inferior a $(h+1)^2$. Para $h=2$ da $k\le10$ y k es impar. En consecuencia $F\le h+1$.

Ahora $\sum Q=k^2-v+kh=(k-1)(h+1)$. La suma de $F(F-1)$ cuenta las diferencias no nulas comunes a S y U, con una sola representación en cada uno. Faltan a lo sumo h de las $k(k-1)$ diferencias de S. Luego
$$
    k(k-1)-h\le\sum F(F-1)\le\sum FQ\le(k-1)(h+1)^2,
$$
en contradicción con $k\ge(h+1)^2+1$ y $k-1>h$.

El intervalo excluido tiene anchura del orden de $\sqrt k$ en el módulo. No excluye ni siquiera los defectos lineales en k, que permitirían coeficiente uno, y no da una obstrucción para una regla cualquiera de enteros en $[1,M]$.

## 5. El grupo puede tener orden par

De hecho basta que **k sea impar**. Para G de orden par, h es impar. Sea $d=|G[2]|$ el número de elementos anulados por dos. Ninguna diferencia no nula de S puede estar en $G[2]$, pues su pareja inversa la repetiría. Así $d\le h+1$ y el doblado de S sigue teniendo k elementos, aunque U ya no tiene por qué ser una regla modular. Las identidades hasta (2), incluido el caso del multiplicador en §2, siguen siendo válidas.

Primero probemos $k\le(h+1)(h+2)$. Si k fuera mayor, se excluye el multiplicador y tampoco es posible $r=h+1+s$ con $s\ge1$. En efecto $1\le s\le h$ y
$$
        k\le h(h+1)/s+2h+1+s\le(h+1)(h+2)
$$
por $(s-1)(h(h+1)-s)\ge0$. Así $F\le h+1$. La suma de $F(F-1)$ cuenta ahora las parejas ordenadas de puntos distintos de S cuya diferencia doblada es una diferencia de S. Cada fallo en H tiene a lo sumo d preimágenes por doblado, con a lo sumo una representación cada una en S. Luego
$$
    k(k-1)-h(h+1)\le\sum FQ\le(k-1)(h+1)^2,
$$
imposible para $k>(h+1)(h+2)$.

Finalmente el argumento habitual de caracteres de orden dos, como en las restricciones de paridad de [Buratti y Stinson](https://arxiv.org/abs/2007.01908), elimina todo el tramo
$$
                (h+1)^2<k\le(h+1)(h+2).
$$
Existe tal carácter $\chi$ por el cociente no trivial $G/2G$. Aplicándolo a $SS^-$ da
$$
                 \chi(S)^2=k-1-\chi(H)\in[k-1-h,k-1+h].
$$
En el tramo indicado el intervalo está estrictamente entre $h^2$ y $(h+2)^2$, pero $\chi(S)$ es impar por k impar y h es impar. Esto completa la extensión.

## 6. El extremo cuadrado

Aporte de [la revisión de grafos](../review-44-defecto.md). Para h par al menos cuatro, también es imposible $k=(h+1)^2$. Los mismos cálculos de §§2–4 dan $F\le h+1$ en este extremo. Entonces
$$
  \sum_t \big(Fm+(h+1-F)Q\big)(t)
  =(h+1)\sum Q-\sum F(F-1)\le h.
$$
Cada sumando es no negativo. Al reescribirlo como $(h+1)m+(h+1-F)(F-1)$, se ve que para $F\ge1$ necesariamente $m=0$, y para $F=0$ se tiene $m=1$ por $Q\ge0$. Luego $H-H\subseteq N=H\cup\{0\}$, pues una diferencia no nula de H representada en S produciría $m\ge2$ en algún sitio. Así N es subgrupo por simetría de H. El grupo es de orden impar y doblar permuta N. Se tiene
$$
        FF^-=(ke+J-N)^2,
$$
ya que las diferencias ausentes en U también son H. Para todo $w\in H$ el valor de este producto en cero menos su valor en w es $k^2$ porque $N^2=|N|N$. Por tanto $\sum_x (F(x+w)-F(x))^2=2k^2$.

En la unión de clases $S+N$ se tiene $F=S$, pues $F(s)=1$ para $s\in S$ por ausencia de progresiones no triviales y $m=1$ en $S+H$. Allí la contribución al cuadrado es $2k$, al faltar la diferencia w en S. En el complemento, que también es estable por traslado en w, se tiene $F=1+Q$ y $0\le Q\le h$. La contribución es a lo sumo $2\sum Q^2\le2h(k-1)(h+1)$. Así $k(k-1)\le h(k-1)(h+1)$, imposible.

## 7. Límite de la traducción al intervalo

Para representar una regla de k enteros de $[1,M]$ sin ninguna colisión nueva basta tomar módulo $2M-1$. Cuando $k=(1+o(1))\sqrt M$ el defecto de este encaje es $M+o(M)$ y §4 no lo alcanza. Con módulo próximo a M dos diferencias enteras de signos opuestos ya pueden coincidir. Tampoco basta que falten pocas diferencias cortas al restringir el intervalo de pasos. El término $HS$ contabiliza en cada t los fallos a distancias $t-s$ sobre **todo** S. Controlar una porción inicial de esas distancias deja sin garantía de paridad a Q. Esta es la limitación para volver al enunciado entero.

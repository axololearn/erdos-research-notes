# Una reserva para las últimas estrellas

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Esta vez suponemos $d_H(x)\le p=\lfloor 4k/15\rfloor$ para **todos** los k altos de [estrellas](estrellas.md). Cada uno tiene por tanto al menos $k-p$ vecinos entre los k vértices de O. El resultado sólo necesita esta última hipótesis y el grado total mínimo k de los altos.

**Teorema.** En estas condiciones caben todos los árboles de k vértices. No se exige grado mínimo en O.

## 1. Cuándo falla una estrella

Usamos las clases A y B, el conjunto C y el crecimiento por estrellas de [estrellas](estrellas.md) §§1–2. Poner $a=\lfloor k/2\rfloor$, de forma que ahora $|A|\le a$. Basta tratar $k\ge4$ y $|A|\ge2$. Reservemos de antemano un conjunto F de altos, y sean
\[
 f=|F|=k-a+1-p,\qquad U=H\setminus F,\qquad L=2p-(k-a)-1 .
\]
Como $(k-f)(k-p)>k(a-1)$, por promedio la mayor estrella se coloca con centro en O y sus D vecinos en U. Continuar usando sólo U para A hasta que no se pueda añadir la estrella elegida. Si falla al intentar situar t hijos con j centros ya colocados, aplicamos la doble cuenta (2) de estrellas, con $R=|U|-a+1=p>0$. Sigue siendo válida pues hay al menos $|U|-a+t$ libres en U. Luego $k-2p-j\le t-1$.

El número de hijos de A pendientes, en todas las estrellas incluida la que acaba de fallar, es a lo sumo
\[
 a-1-t_*-(j-1)\le a-t-j\le L ,
\]
pues en la estrella inicial hubo $t_*+1$ hijos y $t_*\ge t$. Si $L\le0$ esto es imposible. En caso contrario nos bastará haber elegido F con la siguiente propiedad. Cada alto, incluido cada miembro de F, tiene en O al menos $a-1$ vecinos con al menos L vecinos en F. En efecto, antes de colocar cada centro aún hay a lo sumo $|C|-1\le a-2$ centros ocupados y, contando desde el fallo, los hijos ya situados en F más los que se van a situar ahora no superan L. Al terminar se restituyen las hojas de B por el grado total de H.

## 2. Pocas columnas de grado pequeño

Suponer $L>0$. Se dan más abajo enteros $1\le b\le k-p-a+2$ y $1\le g\le k$. Llamar escasa a una columna de O con menos de g vecinos en H. Si hay menos de b escasas, cada alto toca al menos $k-p-b+1$ columnas no escasas.

Elegir F uniformemente entre los conjuntos de f altos. Para una columna no escasa, la probabilidad de no alcanzar L vecinos en F es a lo sumo
\[
 P=\Pr(X\le L-1),\qquad X\sim\operatorname{Hipergeom}(k,g,f)
\]
pues basta restringirse a g vecinos. Usaremos
\[
                       kP<k-p-b-a+3.                     \tag{1}
\]
Por esperanza existe F para el que a lo sumo $k-p-b-a+2$ columnas no escasas fallan. Quedan al menos $a-1$ vecinas aptas por alto, como se quería.

## 3. Muchas columnas de grado pequeño

En este caso se descarta la elección de F y se empieza de nuevo. Retirar b columnas escasas y llamar W a las restantes, con
\[
 w=k-b,\quad q=\lfloor(w-a+1)/2\rfloor,\quad u=a+\lfloor q/2\rfloor,\quad h=q-p+b+1.
\]
Pedimos $0\le q\le w,\ a\le u\le k,\ h>0$ y
\[
 b(g-1)<(k-u+1)h,\qquad u(w-q)\ge(k-u)w,\qquad k(w-p)>w(a-1).    \tag{2}
\]
Un alto que pierda al menos $q+1$ aristas en W tiene al menos h vecinos entre las columnas retiradas. Por la primera desigualdad de (2), hay un conjunto de u altos que pierden a lo sumo q en W.

Usar ese conjunto en lugar de U y W en lugar de O para todos los centros. Si $D\le u(w-q)/w$, la estrella mayor se coloca por promedio. Si no, tenemos $D>k-u$ y la última desigualdad de (2) da una columna de W con al menos a vecinos en H. Como en estrellas §1 se pueden colocar los D hijos en H, garantizando que los que deban intervenir otra vez pertenezcan al conjunto de u altos. La continuación sigue de la misma cuenta de estrellas §2, pues $2(u-a+1)>q$ y $w-2q\ge a-1$.

## 4. Parámetros efectivos

Para $4\le k<7000$, [reserva.py](../../experiments/580/reserva.py) verifica la condición inicial para la mayor estrella de §1 y, en los 6919 tamaños con L positivo, encuentra b y g que cumplen los requisitos de §§2–3. Sólo usa enteros. Para verificar (1) escribe $i=L-1<\min(f,g)$ y exige $k-g\ge f$. El cociente de masas en posiciones $j-1$ y j para $1\le j\le i$ está acotado por
\[
 \frac{j(k-g-f+j)}{(g-j+1)(f-j+1)}
 \le \frac{i(k-g-f+i)}{(g-i+1)(f-i+1)}=r/d<1.
\]
Por tanto basta la masa en i multiplicada por $d/(d-r)$.

Para $k\ge7000$ tomar $b=\lceil k/5\rceil,\ g=\lceil177k/1000\rceil$. Se tiene
\[
 .733 k\le k-p,\quad .766 k-3\le k-f,\quad
 .8k-1\le w\le .8k,\qquad .15k-1\le q\le .15k+1,\qquad
 .575k-2\le u\le .575k+1.
\]
Dan directamente la condición inicial y las dos últimas de (2). Para la primera, $q\ge(w-a)/2$ da $h\ge k/12+1$ y
\[
 b(g-1)<(.2k+1)(.177k)<.425k(k/12+1)\le(k-u+1)h .
\]
Por último $f\ge7k/30$ y $L\le k/30$. La [cota sin reposición de Hoeffding](https://www.cs.rpi.edu/academics/courses/spring06/random/hoefding.pdf) aplicada a las f extracciones da
\[
 P\le \exp(-2f(.177-1/7)^2)<1/30,
 \qquad k-p-b-a+3\ge k/30+2 .
\]
Esto verifica (1) y completa el argumento.

# Intercambiar varios hijos y reiniciar sobre las columnas restantes

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Esta prueba determinista sustituye y mejora [reserva](reserva.md).

**Teorema.** En el marco de [estrellas](estrellas.md), si cada uno de los k altos tiene al menos $k-p$ vecinos en O para $p=\lfloor 3k/10\rfloor$, caben todos los árboles de k vértices. En particular basta que el máximo grado interno de H sea a lo sumo $3k/10$.

## 1. La contabilidad al bloquearse

Poner $a=\lfloor k/2\rfloor$, $|A|\le a$. Para $k\le6$ basta el caso trivial de estrella si $|A|\le1$ y, en otro caso, el crecimiento de estrellas §2 con todos los altos, iniciando por promedio pues $k-p\ge a$. Iniciar la estrella mayor en O con sus hijos en H por promedio. Continuar como en estrellas, usando todos los altos como conjunto permitido para A. En cada paso admitimos además trasladar simultáneamente algunos puntos antiguos de A a plazas vacantes de H para dejar sitio a los hijos nuevos.

Si no se logra ampliar ni con la regla que sigue, sea j el número de centros ya situados y t el número de hijos nuevos. Poner $s=a-j\ge2t$, pues la estrella inicial tenía al menos $t+1$ hijos. Sean Z las $z\ge k-a+t$ plazas libres de H. El padre del centro por colocar tiene al menos $b=k-p-j$ vecinos libres en O. Elegir exactamente b de ellos y llamarlos Y. Cada punto de Y tiene a lo sumo $t-1$ vecinos en Z, o ya se habría ampliado.

Para cada centro colocado c, sea $\delta_c$ la fracción de Z ausente de su vecindad. Sea $E=\sum_c\delta_c$. Las filas de Z pierden como máximo p cada una, y las columnas de Y son distintas de las ocupadas. Así
\[
 E\le p-b+b(t-1)/z,\qquad b/z\le p/(z-t+1)\le3/5.
\]
En particular
\[
 0\le E\le k/10-s+3(t-1)/5,\qquad t\le k/14,\qquad s\le k/7 .
\]

## 2. Cuántas posiciones de A se pueden liberar

Marcar como bloqueada la imagen de cada punto de A ya situado con menos de t destinos posibles en Z, exigiendo adyacencia a **todos** sus centros ya situados. Sea M el número marcado. Cada punto marcado tiene suma de $\delta_c$ sobre sus centros adyacentes de al menos $(z-t+1)/z$. Los j centros tienen exceso de grados sobre dos a lo sumo $a-1-t-j=s-t-1$, por la identidad de los tamaños de las estrellas. Al sumar y usar $\delta_c\le1$ obtenemos
\[
 M\le(2E+s-t-1)\frac z{z-t+1}
 \le k/5-s+3t/5-2 .
\]
En efecto, el primer factor de la cota es a lo sumo $k/5-s+t/5-11/5\le k/5$ y el segundo es $1+(t-1)/(z-t+1)\le1+2(t-1)/k$.

Excluir de H las M posiciones marcadas y la del padre de la estrella que se quiere añadir. Cada columna de Y tiene a lo sumo $t-1$ vecinos en el resto de H. De lo contrario se escogen t de esos vecinos para los nuevos hijos. Los elegidos que ya estuvieran ocupados por puntos de A pueden liberarse, llevando sus ocupantes a posiciones distintas de Z y evitando las plazas libres elegidas para los hijos. Hay t destinos admisibles por ocupante y se prohíben a lo sumo $t-1$ al moverlo. Las adyacencias se conservan porque todos los trasladados son de A y no se mueve ningún centro. Esto permitiría ampliar.

## 3. Reinicio

Eliminar Y, incluso si esto obliga a empezar de nuevo. Escribir
\[
 W=O\setminus Y,\quad w=p+j,\quad q=\lfloor(w-a+1)/2\rfloor=\lceil(p-s)/2\rceil,\quad h=q-p+b+1 .
\]
Tenemos $p\ge s$ por $k\ge7$, y $j=a-s\ge p$ pues $k/2-1/2-k/7\ge3k/10$ para $k\ge9$ y para 7 y 8 se comprueba directamente. Luego $0\le q\le p/2$ ya que $s\ge2$. También
\[
 h\ge k-a-3p/2+s/2+1\ge k/20+t .
\]
Un alto con más de q ausencias en W toca al menos h columnas de Y. Fuera de las $M+1$ posiciones excluidas tales altos son a lo sumo
\[
 b(t-1)/h\le t+p-q\le t+(p+s)/2 ,
\]
usando $b=h+p-q-1$. El total con más de q ausencias es así a lo sumo
\[
 k/5-s+3t/5-1+t+(p+s)/2\le 7k/20+3t/5<2k/5.
\]

Quedan $u=\lceil3k/5\rceil$ altos con a lo sumo q pérdidas en W. Reiniciar como en [reserva §3](reserva.md), usando sólo W para los centros. Las condiciones necesarias se verifican directamente. En efecto $w\ge2p$, $q\le p/2\le w/4$, de donde $k(w-p)>w(a-1)$ y $u(w-q)\ge (k-u)w$. Se coloca así la primera estrella por promedio o permitiendo que sus hijos terminales salgan del conjunto de u altos. Para continuar se tiene $w-2q\ge a-1$ y $2(u-a+1)>q$. La doble cuenta de estrellas garantiza cada paso en este segundo intento sin intercambios. Al terminar se restituyen las hojas por grado total.

## 4. Mejora de la constante

La [lectura independiente](../review-580-reinicio.md) mejora p a $\lfloor5k/16\rfloor$ manteniendo los mismos intercambios. Detallamos los cambios. En §1 se usa $b/z\le5/8$, por lo que
\[
 E\le k/8-s+5(t-1)/8,\quad t\le(k-5)/11,\quad s\le2(k-5)/11 .
\]
Luego $j\ge p$ y $p\ge s$. En §2 sale
\[
 M\le(k/4-s+t/4-9/4)(1+2(t-1)/k)\le k/4-s+3t/4-2 .
\]
En §3 tenemos $h\ge k/32+t$ y $t/h<3/4$. Ahora $b(t-1)/h\le t+3(p+s)/8$. Sumando $M+1$ se excluyen a lo sumo $k/4+3p/8+t/2-1<.42k$ altos. Basta usar $u=\lceil.58k\rceil$ pues $q\le p/2<.16k$, $2(u-a+1)>.16k$ y $u(w-q)\ge .435kw>(k-u)w$.

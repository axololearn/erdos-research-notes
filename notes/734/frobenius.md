# Tamaños de fragmentos en varias familias de gráficas de Frobenius

Borrador del 29 de diciembre UTC. Este resultado parcial sobre [Erdős 734](https://erdosproblemaday.com/problem/734) no requiere que el diseño sea invariante por traslaciones. Las familias de grado uno y dos se solapan con las preguntas de [López Sanz sobre gráficas mixtas](https://github.com/llopez-s/erdos-734-sloped-designs/tree/main/mixed). No se afirma prioridad de esos casos.

## Enunciado

Sea $q=2^d$ y sean los puntos todos los pares $(x,z)$ del cuerpo F de orden q. Sea J una lista de a lo sumo k enteros distintos en $[0,d-1]$, con k fijo. Para $a,b\in J$ distintos exigir $\gcd(a-b,d)=1$. Cada bloque que toca más de una fila x debe estar contenido en alguna gráfica
$$
 L_{a,s,c}=\{(x,s x^{2^a}+c):x\in F\},\qquad a\in J,\ s,c\in F .
$$
Asignarle una sola gráfica de ésas, arbitrariamente en caso de empate. Se permiten varios fragmentos por gráfica, con cualquier solapamiento compatible con la cobertura única de pares. Dentro de las filas se permiten bloques arbitrarios. No se exige que las pendientes, tamaños ni traslaciones se usen con regularidad.

**Afirmación.** Si cada bloque tiene tamaño entre dos y $q^2-1$ y cada pareja de puntos distintos pertenece a exactamente un bloque, la máxima multiplicidad M de un tamaño satisface $M>q^{1+1/512}$ para q suficientemente grande en función de k. Los exponentes a pueden variar con q.

## 1. Matriz centrada

Supongamos por contradicción $M\le q^{1+\delta}$ con $\delta=1/512$. Todos los bloques tienen tamaño a lo sumo q, luego el número total de incidencias I es $O(q^{3+\delta})$. El grado máximo de un punto es $O(q^{3/2+\delta/2})$. En efecto, los tamaños menos uno de los bloques por un punto suman $q^2-1$ y el j-ésimo menor es al menos $j/M$.

Para una gráfica L de una familia dada, sea $A_L(x,y)$ el indicador de que los puntos de abscisas x e y en L pertenecen juntos a un bloque asignado a L, con cero en la diagonal. Sea
$$
 p_L(x)=\mathbb E_y A_L(x,y),\qquad \mu_L=\mathbb E_x p_L(x),\qquad r_L(x)=p_L(x)-\mu_L .
$$
Considerar la matriz R con filas los $q^2$ puntos y columnas las $q^2$ gráficas de esa familia. La entrada es $r_L(x)$ si el punto está en L y cero en otro caso. Con normas de operador de conteo se cumple
$$
 \|R\|_{\mathrm{op}}\le O(q^{3/4+\delta/4}).\tag{1}
$$

Sea N la incidencia de puntos con todos los bloques y P la proyección ortogonal perpendicular a las constantes. Como $NN^*=\mathbf1\mathbf1^*+\operatorname{diag}(d_u-1)$, con $d_u$ los grados, se tiene $\|PN\|_{\mathrm{op}}\le\sqrt{\max d_u}$. La matriz que usa $p_L(x)$ en las incidencias es $NW$, donde $W_{B,L}=(|B|-1)/q$ si B se asignó a L y cero en otro caso. Las columnas de W son disjuntas y su norma es a lo sumo uno por $\sum_{B\to L}|B|(|B|-1)\le q(q-1)$. Para la matriz de incidencia H de las gráficas de la familia, $\|PH\|_{\mathrm{op}}\le\sqrt q$, pues dos puntos de distintas filas determinan una gráfica, dos distintos de la misma fila no y cada punto está en q gráficas. Finalmente $R=P(NW-H\operatorname{diag}(\mu_L))$ porque las columnas de R suman cero. Esto prueba (1).

## 2. Mezcla con otra familia

Fijar $a\ne b$ en J y escribir $A=2^a$, $B=2^b$, $D=B-A$. En esta sección A y B son exponentes. La aplicación $u\mapsto u^D$ permuta $F^*$ por la hipótesis de coprimalidad. Denotar por e el inverso de D módulo $q-1$. Reparametrizamos la pendiente s de la primera familia por $s=u^D$, poniendo $s=0$ si $u=0$. Definimos
$$
 f(x,z,u)=r_{L_{a,s,z+s x^A}}(x).
$$
Para un carácter aditivo no trivial $\chi$ de F, ponemos $f_\xi(x,z)=\mathbb E_u f(x,z,u)\overline{\chi(\xi u)}$. Por (1) aplicada al vector de prueba en las gráficas de coordenadas $\overline{\chi(\xi u)}$, de norma de conteo q, se obtiene
$$
 \max_\xi\mathbb E_{x,z}|f_\xi(x,z)|^2\ll q^{-1/2+\delta/2},\qquad
 \sum_\xi |f_\xi(x,z)|^2\le 1.\tag{2}
$$
La segunda desigualdad es Parseval y $|f|\le1$.

En una gráfica $L'=L_{b,t,c}$ de la segunda familia con $t\ne0$, escribimos $v=t^e$. Los puntos de abscisas distintas x e y determinan en la primera familia la pendiente $s=t(x+y)^D$, porque las potencias de Frobenius son aditivas. Por lo tanto $u=v(x+y)$. Considerar la matriz
$$
 K_{L'}(x,y)=f(x,c+t x^B,v(x+y)).
$$
En la diagonal la fórmula sólo fija una convención acotada. Mostramos
$$
 \mathbb E_{t\ne0,c} \frac{\|K_{L'}\|_{\mathrm{op}}}{q}
 \ll q^{-1/8+\delta/8}.\tag{3}
$$

La cuarta potencia de la norma dividida por $q^4$ se acota por
$$
 \mathbb E_{x,x'}\left|\mathbb E_y K_{L'}(x,y)\overline{K_{L'}(x',y)}\right|^2
$$
por la traza de $(KK^*)^2$. Los términos $x=x'$ aportan a lo sumo $1/q$. Para $x\ne x'$ ponemos $w=x+x'$, $z=c+t x^B$, $z'=c+t(x')^B$. El promedio en y dentro del módulo vale
$$
 \sum_{\xi} f_\xi(x,z)\overline{f_\xi(x',z')}\chi(\xi v w)
$$
por ortogonalidad. Al promediar en $t\ne0,c$, el par $z,z'$ es uniforme entre los pares distintos. En la expansión del cuadrado los términos de frecuencias iguales aportan a lo sumo
$$
 (q/(q-1))^2\sum_\xi(\mathbb E_{x,z}|f_\xi(x,z)|^2)^2
 \ll q^{-1/2+\delta/2}
$$
por (2).

Para dos frecuencias distintas $\xi,\eta$ la fase restante es $\chi((\xi-\eta) v w)$. Se tiene
$$
 (v w)^D=(z+z')/w^A.
$$
La fase depende sólo de $w=x+x'$ y $y_0=z+z'$. Para $\lambda\ne0$ el núcleo
$$
 J_\lambda(w,y_0)=\mathbf1_{w y_0\ne0}\chi\left(\lambda(y_0/w^A)^e\right)
$$
tiene todos sus coeficientes aditivos de Fourier normalizados acotados por $2/q$. En efecto, al sustituir $y_0=h w^A$ el coeficiente de frecuencias $a_0,b_0$ es
$$
 q^{-2}\sum_{h\ne0}\chi(\lambda h^e)
 \sum_{w\ne0}\overline{\chi(a_0 w+b_0 h w^A)}.
$$
Si $b_0\ne0$, a lo sumo un h anula el carácter interior como función de w porque el Frobenius permuta F. Para todos los otros h la suma vale $-1$. Si $b_0=0$ la suma exterior de las fases vale $-1$ porque e es invertible. En ambos casos se obtiene la cota.

El operador de convolución con J para medida uniforme tiene norma a lo sumo $2/q$. El término de frecuencias distintas queda acotado en módulo por
$$
 (q/(q-1))^2 (2/q)\mathbb E_{x,z}|f_\xi(x,z)f_\eta(x,z)|^2,
$$
aplicando esa norma a $f_\xi\overline{f_\eta}$. La suma es $O(1/q)$ por (2). Esto prueba (3) al extraer la raíz cuarta.

## 3. La ocupación dentro de cada gráfica

Sea $I_L=\sum_{C\to L}|C|$. Por familia hay una fracción $O(q^{-31\delta})$ de gráficas con $I_L>q^{1+32\delta}$, por la cota global de I. En una gráfica $L'$ de la segunda familia se cumple
$$
 \left|\mathbb E_{x,y}K_{L'}(x,y)A_{L'}(x,y)\right|
 \le q^{-2} I_{L'}(\|K_{L'}\|_{\mathrm{op}}+1).
$$
Esto se obtiene escribiendo el indicador como suma de los cuadrados cartesianos de los bloques y sustrayendo sus diagonales. La pareja común de dos bloques distintos no existe. En las gráficas de incidencia excesiva y en las de pendiente cero usamos la cota trivial uno. Por (3), la media en las gráficas de la segunda familia es
$$
 O\left(q^{-31\delta}+q^{32\delta}q^{-1/8+\delta/8}\right)=O(q^{-31\delta}).\tag{4}
$$

Tomar una pareja ordenada de puntos de filas distintas uniforme, llamando L a su gráfica única en la familia a. La suma de $A_{L'}(x,y)$ en las gráficas correspondientes de todas las familias vale uno. Multiplicar por $r_L(x)$ y promediar. La media del lado derecho es cero y los términos de las demás familias quedan controlados por (4). En efecto, la misma pareja se genera eligiendo una gráfica uniforme de cualquier familia y dos abscisas distintas uniformes. La diagonal cero de cada $A_{L'}$ sólo cuesta el factor $q/(q-1)$. El término de la familia a es $q/(q-1)$ veces $\mathbb E_{L,x} r_L(x)^2$. Se deduce
$$
 \mathbb E_{L,x} r_L(x)^2\ll_k q^{-31\delta}.\tag{5}
$$

## 4. Tamaños casi recíprocos

Poner $\eta=q^{-4\delta}$. Los bloques de tamaño menor que $\eta q$ cubren en total $O(M (\eta q)^3)=O(q^{4-11\delta})$ parejas ordenadas. En cada familia excluir las gráficas que incumplan alguna de las condiciones
$$
 I_L\le q^{1+2\delta},\qquad
 \mathbb E_x r_L(x)^2\le q^{-20\delta},\qquad
 \mathbb E_x p_L^{\rm peq}(x)\le q^{-8\delta}.
$$
Aquí $p_L^{\rm peq}$ es la contribución de los bloques menores que $\eta q$ a $p_L$. La fracción excluida es $o(1)$ por I, (5) y el conteo de parejas pequeñas. Cada gráfica tiene a lo sumo $q^2$ parejas, así que se descarta un total $o_k(q^4)$.

Considerar las gráficas restantes con $\mu_L\ge q^{-\delta}$. Las de media inferior sólo pueden cubrir $O_k(q^{4-\delta})$ parejas. Si C es un bloque de L con $|C|\ge\eta q$, entonces
$$
 \left|\frac{|C|}{q}-\mu_L\right|
 \le q^{-1}+\eta^{-1/2}q^{-10\delta}+\frac{I_L}{q|C|}
 = O(q^{-8\delta}).
$$
En efecto, promediando $p_L$ sobre C, su propia contribución es $(|C|-1)/q$, los otros bloques lo cortan a lo sumo una vez cada uno y el desvío medio se acota por Cauchy–Schwarz.

En particular cada bloque grande de L tiene al menos $q^{1-\delta}/2$ puntos. El número j de esos bloques es $O(q^{2\delta})$ contando parejas. La fracción de L que no pertenece a ninguno es $O(q^{-7\delta})$, pues en esa parte $p_L=p_L^{\rm peq}$ y en media $|p_L-\mu_L|\le q^{-10\delta}$. Los solapamientos cuestan a lo sumo $\binom j2/q$ en proporción. Por lo tanto $j\ge1$ y
$$
 |j\mu_L-1|\ll q^{-6\delta}.
$$
Cada tamaño grande de esas gráficas se encuentra a distancia $O(q^{1-6\delta})$ de $q/j$ para algún $j\ll q^{2\delta}$. Resultan $O(q^{1-4\delta})$ tamaños posibles. La hipótesis sobre M permite a lo sumo $O(q^{2-3\delta})$ bloques de esos tamaños, que cubren $o(q^4)$ parejas. Sumando todas las exclusiones aún quedan $q^3(q-1)$ parejas entre filas por cubrir, una contradicción. Esto prueba la afirmación.

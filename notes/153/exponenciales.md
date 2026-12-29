# Ramas exponenciales con dos familias de parámetros y cualquier recorte

29 de diciembre de 2026 UTC. Otra obstrucción parcial para [Erdős 153](https://erdosproblemaday.com/problem/153). El [teorema de Cinna Davis](https://itsdavis.com/solved-conjectures/results/erdos-153-sidon-gaps/exponential-patterns/) acepta cualquier extensión bajo una hipótesis particular sobre las alturas del patrón de referencia. Aquí el recorte de la referencia es arbitrario de densidad positiva. La cota local se refiere sólo a marcas en una familia de ramas adicionales, también con recortes arbitrarios. El coste en la condición de escala depende de la suma de los números de parámetros aunque la cantidad de ramas pueda ser el producto. Con [revisión por otra IA](../review-153-14.md).

## Enunciado

Sea F el cuerpo de p elementos con p primo grande, $q=p-1$, $G=\mathbb Z/q$ y g un generador de $F^*$. Se usan representantes enteros desde cero en ambos grupos. Sea A un conjunto de Sidon de enteros que en la cuadrícula $Rx+y$, $R\ge p$ entero, $x\in G,y\in F$, salvo una traslación común, contiene las marcas de referencia de alturas
$$
 f_0(x)=a_0g^x+c_0,\qquad a_0\in F^*,\quad c_0\in F,\quad x\in I\subseteq G,\quad |I|\ge\alpha q,
$$
con $\alpha>0$ fija. Dados $U\subseteq F^*$ y $V\subseteq F$ no vacíos, poner $k=|U|+|V|$. Sea J un intervalo cíclico de H posiciones de G, con $\tau=H/q\le1/8$ y
$$
 (3/\tau)^{k+1}\le p^{1/16}.                                 \tag{1}
$$
El número N de marcas de A en la cuadrícula con primera coordenada $z\in J$ y altura de la forma $a g^z+c$, para algún $(a,c)\in U\times V$, satisface $N\ll H/\alpha$, con constante absoluta.

## Parámetros latentes de la diferencia

Asignar cada marca contada a una pareja $(a,c)$ de parámetros y escribir $X_{ac}\subseteq J$ para sus posiciones. Para una pareja ordenada de referencia y marca contada, poner $d=x-z\in G$ y $w=f_0(x)-(ag^z+c)-c_0\in F$. Así
$$
 w+c=(a_0g^d-a)g^z.
$$
Considerar las etiquetas $(d,w)$ para las que $d\ne0$, $a_0g^d\notin U$ y $-w\notin V$. En ellas definir elementos $A_c,B_a$ de G por
$$
 g^{A_c}=w+c,\qquad g^{B_a}=a_0g^d-a.
$$
La única candidata en la rama $(a,c)$ está en $z_{ac}=A_c-B_a$. Como en [ramas](ramas.md), fijar una etiqueta fija los residuos de ambas diferencias de coordenadas. Cada una tiene a lo sumo dos levantamientos enteros. Por la unicidad de las diferencias no nulas y la asignación sin repeticiones,
$$
 \sum_{a,c}\mathbf1_{X_{ac}}(z_{ac})\mathbf1_I(z_{ac}+d)\le4.       \tag{2}
$$

Tomar $L=\lfloor H/2\rfloor$ y $h=L^{-1}\mathbf1_{[0,L-1]}*\mathbf1_{-[0,L-1]}$ con convolución de conteo en G. Sus coeficientes de Fourier normalizados son no negativos, suman uno y el de frecuencia cero es $\sigma=L/q\ge\tau/3$. Para $C=J+[-H,H]$ definir
$$
 W_C(d,w)=\mathbb E_{u\in C,\ t\in G}
 \prod_{c\in V} h(A_c-u-t)\prod_{a\in U}h(B_a-t)
$$
y definir $W_G$ tomando u uniforme en todo G. Ambos se anulan en etiquetas excluidas. Si $z_{ac}\in J$ para alguna rama, todo término no nulo exige $|z_{ac}-u|\le 2(L-1)$ en distancia cíclica. Por tanto en cada sumando activo de (2) vale $W_C=(q/|C|)W_G$.

## Promedios de los pesos

Usamos la [cota multiplicativa de Weil](https://link.springer.com/article/10.1007/s11139-024-00888-5) en la [forma del lema 2](https://personales.unican.es/gomezd/Articles/Winterhof/dicksonchar.pdf#page=3) para un carácter de orden q aplicado a un producto de potencias de factores lineales distintos. Si al menos un exponente no es cero módulo q, la suma completa es $O(b\sqrt p)$ con b factores distintos. Se reducen los exponentes módulo q y los ceros eliminados de otros factores se contabilizan aparte. El carácter que se utiliza es $\chi(g^j)=\exp(2\pi i j/q)$.

Con media uniforme sobre $G\times F$ se tiene
$$
 \mathbb E W_C=\sigma^k+O(kp^{-1/2}).                       \tag{3}
$$
En el desarrollo de Fourier, las frecuencias de los dos productos serán $\xi_c,\eta_a\in G$. La fase antes de los factores que dependen de los centros es
$$
 \prod_{c\in V}\chi(w+c)^{\xi_c}
 \prod_{a\in U}\chi(a_0g^d-a)^{\eta_a}.
$$
Las sumas en w y $g^d$ se separan, y en cualquier frecuencia no nula se aplica Weil en una de ellas. Los puntos eliminados cuestan $O(k/p)$ en la media. La suma absoluta de los coeficientes es a lo sumo uno, también tras promediar en los centros.

Para una rama fija $(b,e)\in U\times V$ se cumple
$$
 \mathbb E W_G\mathbf1_{X_{be}}(z_{be})\mathbf1_I(z_{be}+d)
 =\sigma^k\frac{|X_{be}|\,|I|}{pq}+O(kp^{-1/4}).               \tag{4}
$$
En efecto, cambiar variables a $z=z_{be}$ y $x=z+d$, con $X=g^x$, $Z=g^z$. Se recuperan $d=x-z$ y $w=a_0X-bZ-e$, de modo que hay una biyección con las parejas que evitan las exclusiones correspondientes. Para cada Z se pierden $O(k)$ valores de X. En la frecuencia cero esto da el término principal con error $O(k/p)$.

Al promediar sobre u y t en G sólo quedan frecuencias con $\sum_c\xi_c=\sum_a\eta_a=0$ por separado. La fase para tales frecuencias pasa a ser
$$
 K(X,Z)=\prod_c\chi(a_0X-bZ+c-e)^{\xi_c}
         \prod_a\chi(a_0X-aZ)^{\eta_a},
$$
puesta a cero en las exclusiones. El factor de $Z^{-1}$ procedente del segundo producto desaparece por la suma cero de sus frecuencias. Los ceros de las formas lineales en X son rectas afines en Z, todas de pendiente no nula. La única coincidencia idéntica entre las dos listas es $c=e,a=b$. Agrupar allí los dos exponentes. Si todos los exponentes agrupados se anulasen, cada lista tendría a lo sumo un coeficiente no nulo y por la suma cero se anularían ambos. Así en una frecuencia no nula queda algún exponente no nulo.

Salvo $O(k^2p)$ parejas $Z,Z'\in F^*$, las raíces en X de la lista agrupada son distintas dentro de cada ejemplar y disjuntas entre los dos. Esto se debe a que cada coincidencia restante es una ecuación afín no trivial. Sobre las parejas buenas, Weil da
$$
 \left|\sum_{X\in F^*}K(X,Z)\overline{K(X,Z')}\right|\ll k\sqrt p.
$$
Sobre las otras basta p. Cauchy en X acota el cuadrado de la suma restringida a $x\in I,z\in X_{be}$ por $O(p(kp^{5/2}+k^2p^2))$. Dividir la raíz por $pq$ y sumar con los coeficientes de Fourier prueba (4).

## Cierre y escalas

Multiplicar (2) por $W_C$ y promediar. La identidad de soporte y (3), (4) dan
$$
 \alpha\sigma^k N/p
 \le 4(|C|/q)\{\sigma^k+O(kp^{-1/2})\}+O(k^3p^{-1/4}).
$$
Aquí se usó $|U|\,|V|\le k^2$. Por (1) se tiene $k=O(\log p)$ y $\tau\sigma^k\ge p^{-1/16}$, así que los errores son $o(\tau\sigma^k)$. Como $|C|\le3H$, se concluye la cota afirmada.

La prueba de recorte de huecos de [ramas](ramas.md) se aplica con q primeras coordenadas y p alturas. En particular si para cada $\varepsilon>0$ se cubren todas salvo $\varepsilon p$ marcas por ramas con $|U|+|V|$ acotado en función de $\varepsilon$, se sigue $Q(A)\to\infty$. Basta una referencia de densidad fija en la cuadrícula común y no se controla aquí la contribución de una masa positiva de marcas fuera de todo conjunto acotado de ramas.

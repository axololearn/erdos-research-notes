# Redondeo de una dirección de arista en cinco dimensiones

29 de diciembre de 2026 UTC. [Frontera](frontera.md). Sea A la matriz de adyacencia de un grafo simple sin triángulos, con pesos de vértices positivos de suma uno. Se escribe $\int_x$ para la media con esos pesos, $p=\int_{xy} A_{xy}$ y $\beta$ para la menor masa de aristas sin cortar, contadas una vez, con pesos producto.

## 1. Criterio

Supongamos que se dan vectores unitarios $u_x\in\mathbb R^5$ con
$$
  \int u_x=0,\qquad \int u_xu_x^\top=I/5.
$$
Poner $g_{xy}=u_x\cdot u_y$. Si
$$
 p\ge .31244,\qquad \int_{xy} A_{xy}g_{xy}\le -3p/5,                \tag{1}
$$
entonces $\beta<1/25$. Basta probar las direcciones $u_i+u_j$ para las aristas ij, y colocar cada x según el signo del producto escalar con esa dirección, con cualquier convenio en los ceros. No se supone transitividad, igualdad de grados ni que cada producto escalar en aristas alcance la cota media.

En un grafo regular de grado normalizado p, para construir los vectores es suficiente encontrar cinco funciones ortonormales ortogonales a las constantes, con suma de cuadrados constante y media de cocientes de Rayleigh de $A/p$ a lo sumo $-3/5$. Aquí A como operador integra respecto de los pesos. En efecto, la suma de cuadrados debe ser cinco y se divide cada fila por $\sqrt5$. Por ejemplo, valen cinco autofunciones en un subespacio invariante por un grupo transitivo que preserve los pesos, con la media indicada. La suma de cuadrados es la diagonal del núcleo de su proyección y por invariancia es constante.

## 2. Déficit esférico

Para $t=g_{xy}$ definir
$$
 F(t)=(1-t)(t-.2)^2,\qquad
 D_{xy}=\begin{cases}
 F(t)& A_{xy}=0,\\
 (2.6-t)(t+.6)^2&A_{xy}=1.
 \end{cases}
$$
Como $F(t)=1.024-3.2(t+.6)+(2.6-t)(t+.6)^2$ y $\int g^2=1/5$, se tiene
$$
 0\le \int D+\left\|\int u_x^{\otimes3}\right\|^2
     =.32-1.024p+3.2\int A(g+.6)
     \le \delta:=1.024(.3125-p).                                  \tag{2}
$$
Se usó $\int_{xy}g_{xy}^3=\|\int_x u_x^{\otimes3}\|^2$. En particular $p\le .3125$ y $\delta\le.00006144$.

Escribir $d_x=\int_y A_{xy}$, $\kappa=3/16$ y $R_x=\int_y A_{xy}u_y+\kappa u_x$. Entonces
$$
 V=\int (d_x-.3125)^2\le1.34\delta,\qquad
 L=\int\|R_x\|^2\le.8\delta,\qquad
 \int u_x\cdot R_x\le.6\delta.                                    \tag{3}
$$
En efecto poner $\phi(t)=(25/32)(t-.2)(t-1)$. En cada par
$(A_{xy}-\phi(t))^2\le1.34 D_{xy}$. Para la no arista basta $(25/32)^2(1-t)\le1.34$. Para la arista basta $(25/32)^2(t-1.8)^2\le1.34(2.6-t)$ por convexidad y los dos extremos. La media de $\phi(g_{xy})$ en y es $.3125$, dando V por Cauchy. Si se integra el error contra $u_y$, la norma al cuadrado de cada fila se acota por un quinto del error cuadrático medio, aplicando Cauchy a cualquier dirección unitaria y usando el segundo momento.

Por expansión, $\int_y \phi(g_{xy})u_y+\kappa u_x=(25/32)\int_y g_{xy}^2 u_y$. La media en x del cuadrado de la norma de esta última integral sin el factor es a lo sumo $\delta/5$. En efecto se contrae el tensor cúbico de (2) dos veces con $u_x$. La primera contracción da en media un quinto de la norma al cuadrado y la segunda con un vector unitario no la aumenta. Minkowski da $L\le(\sqrt{1.34}+25/32)^2\delta/5<.8\delta$ si $\delta>0$, y también vale la cota débil si es cero. La última comparación sale de (1) porque $\kappa=.6\cdot.3125$.

## 3. Aproximar un signo

Tomar una arista orientada ij con probabilidad dada por los pesos producto multiplicados por $A_{ij}/p$. Para $T_x=u_x\cdot(u_i+u_j)$, $f_x=(5/2)T_x$ y $s_x=\operatorname{sign}T_x\in\{-1,1\}$, se cumple
$$
 (|T_x|-.4)^2\le11(D_{xi}+D_{xj}+D_{ij}).                          \tag{4}
$$

* Si x es vecino de i, no lo es de j. El primer producto se compara con $-.6$, el segundo con el más cercano de $.2,1$. Ambas sumas modelo tienen módulo $.4$. Los errores al cuadrado son a lo sumo $(5/8)D_{xi}$ y $2.5D_{xj}$, el segundo separando en $.6$. Basta Cauchy. Lo mismo si x es vecino de j.
* Si x no ve a ninguno y los dos productos son a lo sumo $.8$, compararlos con $.2$ cuesta a lo sumo cinco veces cada D en error cuadrático. El error cuadrático de la suma cuesta a lo sumo diez veces la suma de ambos D.
* En el resto suponer $t=g_{xi}>.8$. Comparar $T_x$ con $1+g_{ij}$ cuesta en valor absoluto a lo sumo $1-t+\sqrt{2(1-t)}$, por la distancia de $u_i$ a $u_x$. Es a lo sumo $\sqrt{10D_{xi}}$ pues $(\sqrt{.2}+\sqrt2)^2<10(.8-.2)^2$. Comparar después con $.4$ cuesta a lo sumo $\sqrt{(5/8)D_{ij}}$. Cauchy da (4).

Para $e=s-f$, usando esperanza en ij y norma cuadrática en x, resulta
$$
  \mathbb E\|e\|^2\le (25/4)\cdot11\cdot2\delta/p\le441\delta.    \tag{5}
$$
En la suma de los tres D, tras multiplicar por p, cada $D_{xy}$ se cobra con $d_x+d_y+A_{xy}\le2$ porque en una arista las vecindades son disjuntas. Este ahorro fue sugerido en la [lectura independiente](../review-23-esfera.md). No se reemplaza el marginal de una punta por la distribución uniforme.

## 4. Coste del redondeo

Con $B=A+\kappa I$ como operador, se tiene $(B f)_x=(5/2) R_x\cdot(u_i+u_j)$. En particular $\mathbb E\|B f\|^2\le25 L\le20\delta$. Para el producto con f se usa además
$$
 \mathbb E\langle f,B f\rangle
   =\frac{12.5}p\int_{xi} g_{xi}\, R_x\cdot\big((d_i-\kappa)u_i+R_i\big)
   \le 27\delta.                                                  \tag{6}
$$
Al expandir el producto aparecen dos términos de la misma punta y dos de puntas distintas. Para la misma punta i se integra en j y sale $d_i$. Para las distintas se integra $A_{ij}u_j$ y sale $R_i-\kappa u_i$. En la integral de (6), sustituir $d_i$ por $.3125$ deja de la parte lineal en $u_i$ exactamente $(.3125-\kappa)(\int u_x\cdot R_x)/5$, por el segundo momento. El error es a lo sumo $\sqrt{VL/5}$ al aplicar Cauchy en x e i. Finalmente
$$
 \int_{xi}g_{xi} R_x\cdot R_i=\left\|\int_x u_xR_x^\top\right\|^2\le L/5
$$
con la norma de Frobenius, por Cauchy y el mismo segundo momento en cada columna. Sustituir (3) y $p\ge.31244$ da (6).

Como $\|B\|_{\rm op}\le\sqrt p+\kappa<.75$ por la norma cuadrática del núcleo A, en esperanza el coste del corte multiplicado por cuatro satisface
$$
\begin{aligned}
p+\mathbb E\langle s,A s\rangle
 &=p-\kappa+\mathbb E\langle f+e,B(f+e)\rangle\\
 &\le .125+(27+2\sqrt{441\cdot20}+.75\cdot441)\delta\\
 &\le .125+546\delta<.16.
\end{aligned}
$$
Esto prueba el criterio.

## 5. Por qué usar una arista

Sobre los dieciséis vectores de signos de cinco coordenadas con producto uno, normalizados a norma uno, unir los que difieren en cuatro coordenadas. Se obtiene Clebsch. Es libre de triángulos porque dos vecinos distintos de un mismo punto difieren en dos coordenadas. Con masas iguales se tienen los dos momentos exigidos por simetría, $p=5/16$ y producto $-.6$ en toda arista. El corte de un hiperplano gaussiano en este mismo sistema de vectores deja sin cortar en esperanza una proporción $\arccos(.6)/\pi$ de las aristas, de coste mayor que $.04$. En cambio la suma de las puntas de cualquier arista selecciona una única coordenada, con coste $1/32$. La contribución de §§1–4 es la estimación cuando los productos no son exactos. El caso de Clebsch y sus preimágenes se conoce directamente.

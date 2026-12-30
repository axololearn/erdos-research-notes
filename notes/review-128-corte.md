# Comparación del recorte con los dos descuentos de Van Diest

30 de diciembre de 2026 UTC. [Media](128/media.md). [Van Diest, apéndice B](https://zenodo.org/records/25523606), texto obtenido en el proyecto, páginas 23 y 24. No detecto fallo.

El lema B.1 de la fuente da el factor lineal para grado medio al menos $4/25$ y fracción retirada a lo sumo $3/20$. Su B.2 usa primero $A/(4s^2)>1/50$, luego ese lema con $q=\min(r,3/20)$ y un escalado. Si $F=(1-q)^2/(1-2q)$, obtiene $A>4s^2F/50$ y $B>2s/50-tD+tA/s$. Sustituir en $P(H)=Ds-2A$ y $P(H^c)=D(1-s)-2B$ da exactamente los descuentos $G_2=.16s^2(F-1)$ y $G_3=.16st(F-1)$ sobre la base $Ds-.16s^2$. Así sirve ampliar el rango para A manteniendo la misma argumentación de B. En el empalme anterior $t=3/34$ y $F-1=9/280$.

En la nota se comprueba por expansión $\mathbb E(S-F(d))=(1/2-M)(M-m)+\theta\mathbb E(d-M)^2$ con la F cuadrática de §1. La rama alta cubre el error de grado medio por $r/d\le1$, y la baja tiene el signo negativo correcto del término cuadrático de la cota necesaria. Con $M=.16(1-r)^2/(1-2r)$ la condición da $4-34r+55r^2\ge0$. El umbral bajo alcanza igualdad en esa expresión y para $r>r_*$ se mantiene mediante el escalado indicado. El comentario sobre regularidad también es válido si r supera un tercio, pues una vecindad en un grafo regular tiene masa $m\ge r$ y el argumento directo no exige $r\le1/3$.

## Pequeña mejora sugerida durante la lectura

No descartar el último cuadrado negativo. Con $p=1-\theta$, $C=M(1-2r)/(2(1-r)^2)$ se tiene
$$
 p(M-d)^2+C(r-d)^2\ge 2(M-r)(r-d)\bigl(p+\sqrt{p(p+C)}\bigr)
$$
por media aritmética y geométrica en los dos cuadrados al expandir $M-d=(M-r)+(r-d)$. Basta que $Mr/(1-r)$ sea a lo sumo $2(M-r)(p+\sqrt{p(p+C)})$. Para la aplicación con $p=1$ y $M=.16(1-r)^2/(1-2r)$ resulta $C=.08$ y, escribiendo $a=2(1+\sqrt{1.08})$, queda
$$
 4a-(33a+4)r+(54a+4)r^2\ge0.
$$
La primera raíz es aproximadamente $.15821568756$, con $t=.09397638161$ y ganancia congelada $F-1=.03661988406$. Por encima de la raíz, usar la M crítica si $m$ es inferior. Si es superior basta poner $M=m$, porque para r fijo la condición mejorada se mantiene al aumentar M (el cociente $M/(M-r)$ disminuye y C aumenta). Esto extiende los dos descuentos sin tocar el resto de la reducción de la fuente.

## Segunda adenda

[Recorte](128/recorte.md) llega a $r=.16$ y $t=2/21$, por encima de la primera adenda. No detecto fallo. En la rama alta, si quedan altos entre los conservados, la elección por grado decreciente de los retirados garantiza que todos esos altos tienen grado a lo sumo el promedio retirado, estrictamente menor que M bajo el supuesto de fallo. Si no, basta la reserva a grado menor que r. El término de (4) sale al añadir el cuadrado $(y-v)^2$ al mínimo, con $(y-v)^2+1+y\ge v+.75$. En (5) se resta dos veces el coste dentro de L, como requiere Mantel, y el promedio de y sobre H sin normalizar lleva el error con signo menos. Verifiqué $\phi(3.7)\le-.0982$, la cota de grado en L por $.1658(1-(.16/.84)(1-1/3.7))>.14275$, el coste independiente $1.155\cdot.1421-.405^2=.0001005$ y el discriminante $-.079388$. Si $x<.012$ el mínimo usado con $v=0$ es al menos $60\ell$ por ambas ramas. El factor residual $.5-M-2va$ es positivo cuando se usa la rama grande.

[P128Mean](../lean/Erdos/P128Mean.lean) formaliza la cota (2) de media bajo (1), con volumen doble del coste y masas estrictamente positivas. Incluye la elección del vértice por suma ponderada, las dos ramas escalares y la selección efectiva. Las entradas de matriz pueden ser reales entre cero y uno con la condición de producto nulo en ternas. No contiene la mejora de esta adenda por separar los grados bajos ni la traducción de parámetros de la parte de Van Diest. Lectura del código, sin recompilar.

# Reducción del rango y recuento por filas

30 diciembre UTC. Refuerzo independiente de [cajas §2](cajas.md), con las mismas hipótesis y notación. Sólo se necesita el argumento hasta (3) de esa nota, sobre una subfamilia cualquiera. Si
$$
                  W_x+W_y+W_z<5Kb,                                 \tag{1}
$$
entonces el número de puntos es menor que $10^5 K^{5/4}$. Por contraposición se puede usar este nuevo umbral en (2) y en el producto final de cajas §3.

## 1. El presupuesto se hereda

En cualquier subfamilia no vacía de rango s, sean $W'_x,W'_y,W'_z$ los pesos máximos de bases dentro de ella. Elegir un solo conjunto de vectores originales cuyas imágenes formen base módulo el subespacio generado por la subfamilia. Extender con ese mismo conjunto las tres bases óptimas de la subfamilia. La suma de las tres contribuciones del conjunto añadido es la suma de sus r, no negativa. Así
$$
                   W'_x+W'_y+W'_z\le W_x+W_y+W_z.
$$
Las dos hipótesis de independencia y la separación se heredan. Por tanto en cada subfamilia hay s posiciones auxiliares $(\alpha_l,\beta_l)$, propias de ella, que dan el emparejamiento de cajas (3) para cualquier base extraída de la subfamilia. Se tiene $s<5K$. Cualquier conjunto independiente de la subfamilia se puede extender a una de esas bases. Para cualquier $t>0$, en el emparejamiento obtenido menos de $5K/t$ puntos de ese conjunto quedan a distancia de máximo superior a $tb$ de su posición asignada. Las dos diferencias de coordenadas que se cobran en (3) son no negativas.

## 2. Reducir el rango

Mientras $s>K^{3/4}$, tomar $t=10K/s>2$. Retirar todos los puntos a distancia de máximo a lo sumo $tb$ de alguna de las s posiciones. Son a lo sumo
$$
                  s(4t+2)^2\le 2500 K^2/s
$$
por cajas §1. Lo restante tiene rango menor que $s/2$, pues cada punto de una base de lo restante estará lejos, también después de extender a base de la subfamilia anterior. Recalcular las posiciones y repetir. El total retirado es menor que $5000 K^{5/4}$ por suma geométrica de los recíprocos de los rangos utilizados.

## 3. El recuento final

Si quedó algún punto, el rango s actual no supera $K^{3/4}$. Tomar una subfamilia maximal con las x separadas al menos $b/4$. Tiene a lo sumo s puntos. Cubrir las x por los intervalos abiertos de radio $b/4$ centrados en esas coordenadas. En cada intervalo **todos** los puntos son independientes. En efecto, sus x difieren estrictamente menos que $b/2$, de modo que las y quedan separadas al menos $b/2$.

Ahora usar $t=\sqrt K$ y las mismas s posiciones actuales en todos estos intervalos. Extender por separado cada fila a una base. Por §1, los emparejados lejos son en total menos de $5sK/t$ contando repeticiones. Para los cercanos, cada posición l sólo puede actuar en filas cuyo centro dista de $\alpha_l$ a lo sumo $(t+1/4)b$. Hay a lo sumo $8t+3$ centros así y en cada fila la posición se usa a lo sumo una vez. Por tanto se cuentan a lo sumo
$$
               5sK/t+s(8t+3)\le16K^{5/4}
$$
puntos finales. Añadir los retirados demuestra el enunciado.

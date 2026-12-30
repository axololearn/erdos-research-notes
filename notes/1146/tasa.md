# Del recuento lineal a la tasa

30 diciembre UTC. Se refuerza [escalas](escalas.md) mediante [la sección diagonal](diagonal.md). Con $F_1(H,a)$ definido allí, para todo entero positivo impar a y H suficientemente grande se obtiene
$$
 F_1(H,a)\ge H^2\exp\left[-O\left(\log H
             \sqrt{\frac{\log\log\log H}{\log\log H}}\right)\right].       \tag{1}
$$
Para el lector que quiera seguir sólo la versión más fuerte, se usan [cajas §§1 y 3](cajas.md), el [lema diagonal](diagonal.md), [subespacios](subespacios.md) y [escalas](escalas.md) con los cambios siguientes.

1. En cajas §3 las relaciones minimales ya aseguran la independencia de toda familia con las x separadas al menos $b/4$. Aplicar diagonal con $h=b/4$. En subespacios tomar como umbral $10K$ y $n=10K+1$. Hay tres y separadas al menos $b/4$, pues en dos tiras de altura abierta $b/2$ caben a lo sumo $2(2K+1)$ puntos. La suma de pesos excede $5Kb$ y se mantienen (4) de subespacios y todos los pasos de normalización y descenso. En consecuencia, incluyendo también el conjunto fijo de marcas de JL, se tiene para una constante absoluta $C_1$
$$
                 \log(1+B(\infty))\le C_1 K^2\log(2K).
$$

2. La cota (4) de escalas no cambia. En (5) se puede poner $K^{-1}$ en lugar de $K^{-3/4}$ porque cada caja contribuye a lo sumo $40Kb^2$. Sustituir lo mismo en (6) y elegir $\delta=C_2/K$. Para cualquier $C_2$ fijo y K suficientemente grande, $0<\delta<1/2$ y $K^\delta\le2$. Las constantes de las sumas geométricas de (6) son uniformes en ese rango. Por tanto el coeficiente de $Z_*$ está acotado por $C_3/C_2$ con $C_3$ absoluta. Fijar $C_2>2C_3$, y tomar luego K grande. La otra absorción sigue de $K^{-1}(1+\log K)=o(K^{-\eta})$. El resto del argumento por marcas vale sin cambios, hasta (8).

3. Para $Y=\log\log H$ tomar K la mayor potencia de dos que no supere $c\sqrt{Y/\log Y}$, con c positiva fija tal que $C_1 c^2<1/2$. Para H grande esto da $1+B(H)\le\exp(Y/2)$ y $(1+B(H))\log(K^{10})\ll\sqrt{\log H}\log Y$. La pérdida de $H^\delta$ en (8) tiene logaritmo $O(\log H\sqrt{\log Y/Y})$, que absorbe lo anterior. El paso a $p=1$ da (1).

Así, usando otra vez el teorema 7 de [Javi Lopez](https://github.com/Javilop/erdos-1146-digit-changes/tree/838096717f84f80472f8470f37ebc675e400031f) y Parseval, para $X\subseteq\mathbb Z/2^k$ de densidad $\beta$ y $G_k=\{0\}\cup\{2^i3^j\le2^k:i,j\in\mathbb Z_{\ge0}\}$,
$$
 \frac{|X+G_k|-|X|}{2^k}\ge\beta(1-\beta)
       \exp\left[-O\left(\log k\sqrt{\frac{\log\log\log k}{\log\log k}}\right)\right].
$$
La función de k dentro de la O tiende a infinito y es eventualmente creciente por derivación. El factor logarítmico por sumar sobre escalas diádicas se absorbe ya que su logaritmo es de orden menor. La comparación es con la pérdida anterior de orden $\log k/\log\log\log k$ en el exponente. Esta mejora cuantitativa sigue sin dar expansión uniforme ni decidir la pregunta original.

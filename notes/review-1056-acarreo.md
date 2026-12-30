# Revisión de las coincidencias en un denominador primitivo

30 de diciembre de 2026 UTC. Leí [conjugados](1056/conjugados.md) §§1–4 hasta el extremo $(2/3)^{1/4}$. Sin objeción a ese resultado.

1. El carácter tiene imagen cíclica de orden d, que se puede enviar a cualquiera de las $\varphi(d)$ raíces primitivas del cuerpo de p elementos. Con el signo de J y la suma de las potencias de t sobre el cuerpo, el único término superviviente tiene coeficiente $(-1)^{mA}\binom{p-1-mB}{mA}$ tras incluir el signo. La suma es nula si $A+B>d$, distinta de cero si es menor. La suma modular cero se apartó antes de aplicar esta comprobación. La norma de la diferencia sólo se utiliza cuando en alguna reducción los dos indicadores difieren, condición suficiente para que sea un entero no nulo. La descomposición completa y los módulos complejos indicados dan (3).
2. La cuarta coordenada la fija la suma común. La condición de ser unidad depende en cada potencia prima sólo de las primeras cifras. La anulación para órdenes locales altos es exacta. Para órdenes crecientes sin potencias repetidas, el carácter sobre el mayor primo de su orden tiene media de módulo tendiendo a cero. La excepción de frecuencias de orden acotado tras multiplicar por h admite una unión finita sobre cada posible orden t antes de crecer d. La prueba vale también con d par. Las discontinuidades de acarreo son conjuntos nulos en los límites, y la invariancia permite sustituir dos multiplicadores por uno. La segunda media de D tiende al cuadrado de la primera.
3. La fibra no nula de tamaño mayor que media fuerza su simetría por Wilson. En cada h la preimagen de las cuaternas sin acarreo y de suma entera común menor que d en la fibra se cuenta sin pérdida. Las cuaternas excepcionales sólo cuestan $o(E)$. La cota sobre la energía modular usa la desigualdad entre la suma de dos cuadrados y el cuadrado de la suma en la dirección correcta. Convexidad se aplica al espacio de funciones antes de promediar por multiplicadores.

## Refuerzo por energía entera

Si J es la energía en enteros en $[1,d-1]$, (4) y simetría dan $J(A)/E\le1/3+o(1)$. Para a fijo en U, la misma prueba local sobre b y c da convergencia a la medida uniforme de sus dos coordenadas normalizadas, uniformemente en a. Basta retirar como máximo tres rectas por primo y aplicar Weyl a cualquier sucesión de valores de a. Si $a/d\to x$, la fracción con igualdad entera es
$$
    \int_0^{1-x}(x+y)\,dy+\int_{1-x}^1(2-x-y)\,dy=1/2+x-x^2.
$$
La convergencia sigue siendo uniforme por compacidad. Aplicando la desigualdad de la tangente a J en $\lambda 1_U$ con $0\le\lambda\le1$ se obtiene
$$
   J(A)/E\ge4\lambda^3(2/3-3(1-\alpha)/4)-2\lambda^4+o(1).
$$
Tomar $\lambda=1-9(1-\alpha)/8$ da $\alpha\le1-(8/9)(1-2^{-1/4})+o(1)$. El término por retiradas admite incluso un descuento de $(1-\alpha)^3/12$ en el paréntesis al colocar las retiradas en el intervalo central de longitud $1-\alpha$.

# Cuarenta arcos de Kestenband bastan en característica dos

29 de diciembre de 2026 UTC. Usamos [Singer](singer.md) y el [lema de cuatro transvecciones](transvecciones.md). La motivación es el problema [1159](fuentes.md). Para característica fija ya se conocen bloqueadores de tope acotado en el plano desarguesiano. La restricción que se estudia aquí es la cobertura por arcos cíclicos con un mismo conjunto de tangentes.

## Teorema

Para $r=2^e\ge8$ existen a lo sumo cuarenta arcos de Kestenband en $\mathrm{PG}(2,r^2)$ con las mismas tangentes cuya unión es un bloqueador de tope $80$. Más precisamente, en la lista de cuarenta arcos, con posibles repeticiones, cada recta distinta de las tangentes comunes es secante de un número impar de arcos.

## 1. Diez direcciones isotrópicas

Conservar $E=\mathbf F_{r^2}$, $F=\mathbf F_r$ y la barra como en [Singer](singer.md). Identificar L con $E^3$ en coordenadas donde H tenga matriz G con unos en la antidiagonal y ceros en las demás posiciones, numeradas de cero a dos. Para ello se puede construir un par hiperbólico como en el lema de transvecciones y normalizar por la norma de E a F un generador de su complemento ortogonal. Si $X=(X_0,X_1,X_2)^t$ son las coordenadas de x, entonces $B(x)=X^tG\bar X$.

Usar filas $a=(u,t,1)$ en E con
$$
                         u+\bar u=t\bar t.                            \tag{1}
$$
Hay $r^3$ elecciones, pues para cada t hay r valores de u. La curva proyectiva correspondiente a (1) es hermitiana lisa de grado $r+1$, por las derivadas de $aG\bar a^t$ al escribir las barras como potencias r. En particular es geométricamente irreducible por Bézout.

Escribir $V(a)=(a_i^2 a_j)_{0\le i,j\le2}$ y $W(a)=a_0a_1a_2$. Podemos elegir diez filas $a^{(s)}$, $1\le s\le10$, con las siguientes propiedades.

1. Cualesquiera nueve de sus vectores V son independientes sobre E.
2. Los diez vectores $(V,W)$ son independientes sobre E.
3. Las ocho primeras matrices
$$
           M(a)=\big(a_i^2\bar a_j^2\big)_{i,j}
$$
generan sobre F el hiperplano de matrices hermitianas de orden tres con
$$
                           \tau(M)=\sum_{i=0}^2 M_{i,2-i}=0 .
$$

Para la tercera condición, el espacio de matrices hermitianas tiene dimensión nueve sobre F y $\tau$ toma valores en F con $\tau(G)=1$. Se tiene $\tau(M(a))=(aG\bar a^t)^2=0$. Si las matrices ya tomadas aún no generan el hiperplano, hay una forma F-lineal independiente de $\tau$ que se anula en ellas. Aplicada a M, su anulación equivale a la de una forma hermitiana de grado $r+1$ en a, diferente de un múltiplo de la que define (1). En efecto, presentar el funcional mediante términos diagonales con coeficientes en F y trazas de productos en las posiciones fuera de la diagonal. Tomar raíces cuadradas en F para los coeficientes diagonales y en E para los multiplicadores de esas trazas. La traza de E a F da todas las formas lineales en una entrada en E y conmuta con la raíz cuadrada. Los monomios $a_i a_j^r$ son distintos, y la operación de extraer raíces en los multiplicadores preserva la independencia de $\tau$. El conjunto prohibido tiene por Bézout a lo sumo $(r+1)^2$ puntos.

Para las dos primeras condiciones, los nueve monomios de V y el de W son todos los monomios de grado tres. Cuando los primeros s vectores V son independientes y $s<9$, basta evitar el conjunto de ceros de una combinación lineal no trivial de esos nueve monomios que se anule en los vectores elegidos. Se pierden a lo sumo $3(r+1)$ puntos por Bézout. Esto y el coste anterior son menores en total que $r^3$. Al elegir el décimo evitar los nueve hiperplanos que generan ocho vectores V anteriores y el hiperplano que generan los nueve vectores $(V,W)$. Se pierden a lo sumo $30(r+1)<r^3$ puntos. Quedan probadas las tres condiciones.

Tomar una relación no nula, necesariamente con todos los coeficientes $c_s\in E^*$,
$$
                   \sum_s c_s V(a^{(s)})=0 .
$$
La suma $\sum_s c_s W(a^{(s)})$ no es nula por la segunda condición. Multiplicando todos los $c_s$ por un mismo escalar de E se puede conseguir que
$$
        \operatorname{Tr}_{E/F}\left(\sum_s c_s W(a^{(s)})\right)
                    =\lambda,\qquad
            \operatorname{Tr}_{F/\mathbf F_2}(\lambda)=1.             \tag{2}
$$

## 2. Cancelación de los términos mixtos

En cada fila $a=(u,t,1)$ escribir $b=(\bar t,1,0)$ y tomar las formas lineales
$$
                         l=aX,\qquad k_0=bX .
$$
Se tiene $aG\bar a^t=0$, $aG\bar b^t=0$, $bG\bar b^t=1$. Como $G^{-1}=G$, las formas satisfacen las hipótesis del lema de transvecciones. En la fila s usar $k=\bar c_s k_0+\delta_s l$, con $\delta_s\in E$ a elegir. La norma del vector representante de k es $c_s\bar c_s\ne0$.

Para hacer la cuenta escribir $Y=\bar X$ y expandir tratando X e Y como variables separadas. Primero tomar $\delta_s=0$. El primer término del lema de transvecciones es
$$
                        c_s (aX)^2(\bar aY)(\bar bY).
$$
En las tres posiciones $Y_1Y_2,Y_0Y_2,Y_0Y_1$, los coeficientes de $(\bar aY)(\bar bY)$ son
$$
                       1,\quad t,\quad \bar u+t\bar t=u .
$$
Por ello los coeficientes de los términos $X_i^2Y_jY_k$ con $j\ne k$ se anulan al sumar las diez filas, por la relación de los V. Los conjugados anulan igualmente los términos con dos índices distintos en X. Sólo queda una forma
$$
                        \sum_{i,j} M_{ij} X_i^2Y_j^2
$$
con M hermitiana. Para el primer término de la fila s, la suma de los coeficientes en las tres posiciones antidiagonales es
$$
           c_s \sum_i a_i^2\bar a_{2-i}\bar b_{2-i}
                =c_s(t^2\bar t+\bar u t)=c_s ut=c_s W(a).
$$
El segundo término da la conjugada. Así $\tau(M)=\lambda$ por (2).

Variar $\delta_s$ añade $(\delta_s+\bar\delta_s)M(a^{(s)})$ sin modificar los términos mixtos. Como $\tau(\lambda G)=\lambda$, la tercera condición y la sobreyectividad de la traza permiten ajustar M hasta que sea exactamente $\lambda G$. Aplicando el lema a cada fila ya ajustada se obtienen cuarenta transformaciones unitarias $g_j$ con
$$
                         \sum_{j=1}^{40}P(g_j x)=\lambda B(x)^2
                          \quad\text{para todo }x\in L.               \tag{3}
$$

## 3. Cobertura

Tomar las cuarenta imágenes de A cuyas intersecciones con $\ell_x$ son las de A con $\ell_{g_j x}$. Como $B(g_j x)=B(x)$, todas las tangentes coinciden. Para $B(x)\ne0$, dividir (3) por $B(x)^2$ y tomar la traza de F a $\mathbf F_2$. La fórmula (1) de Singer y la elección (2) dan que la cantidad de secantes entre las cuarenta rectas $\ell_{g_j x}$ es impar. Se obtiene al menos una, y cada arco aporta a lo sumo dos puntos de la recta original. Tomar la unión y olvidar las posibles repeticiones conserva la cobertura y el tope. $\square$

No se exige que los grupos de Singer de las cuarenta imágenes coincidan. La prueba utiliza la linealidad en característica dos de la prueba de existencia de raíces de Artin–Schreier. No da una constante para órdenes primos crecientes ni para planos arbitrarios.

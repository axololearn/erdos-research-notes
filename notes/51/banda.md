# Divisores muy repetidos en la misma banda

30 diciembre UTC. Refinamiento del [criterio de multiplicidades](presupuesto.md), que usamos en (6) con las mismas constantes absolutas.

Sea m un entero positivo, $x=2^j$ para j entero positivo. Partir los divisores primos de m en $(x,2x]$ en a lo sumo h clases, con h positivo fijo. Se puede elegir otra partición en cada escala. Por ejemplo se pueden separar los que sólo aparecen una vez en m de los que aparecen al menos dos veces. Para cada clase A poner
$$
 E_x(A)=\left\{r\le x^{1/10}:r\text{ primo impar},\
            |\{p\in A:r\mid p-1\}|\ge x^{4/5}\right\}.
$$

**Proposición.** Para todo m,
$$
 \rho(m)\ll h\max_{x,A}\prod_{r\in E_x(A)}\frac r{r-1}.                     \tag{1}
$$
Se permite una clase vacía con producto uno. Si $\rho(m)$ tiende a infinito y h es fijo, hay escalas que tienden a infinito y clases A en ellas con
$$
 \sum_{\substack{2<r\le x^{1/10}\\r\notin E_x(A)}}\frac1r
                   \le (1+\epsilon)\log\log\log x                            \tag{2}
$$
para cualquier $\epsilon>0$ fijo, con la suma sobre primos. Para cualquier $x_0$ grande fijo puede exigirse $x>x_0$ desde que $\rho(m)$ es suficientemente grande en función de $x_0,h,\epsilon$. La misma necesidad se aplica a **cada** testigo de los a con $R(a)$ grande, pudiendo cambiar la banda entre testigos.

**Prueba.** Sea $P_x(A)$ el producto de (1). Los primos de A con un divisor primo impar de $p-1$ por debajo de $x^{1/10}$ que no esté en $E_x(A)$ son a lo sumo $x^{9/10}$. Para los demás se puede aplicar (6) del criterio con las exenciones $E_x(A)$, luego
$$
              \sum_{p\in A}\frac1p
                      \ll x^{-1/10}+\frac{P_x(A)}{\log^2 x}.                 \tag{3}
$$

Si el máximo de los productos es M, sumar (3) desde $j\ge\lceil hM\rceil$. La cola total sobre todas las clases es $O(1)$ porque $h2^{-hM/10}=O(1)$ y $hM\sum_{j\ge\lceil hM\rceil}j^{-2}=O(1)$. Por debajo del corte aplicar Mertens a todos los primos hasta $2^{\lceil hM\rceil}$, incluyendo dos. Así se obtiene (1).

Si en cambio (2) falla para todas las clases de una banda con x grande, Mertens da
$$
                 P_x(A)\ll\log x/(\log\log x)^{1+\epsilon}.
$$
La cota (3) es entonces sumable sobre todas las bandas así, por la convergencia de la serie con términos $1/(j(\log j)^{1+\epsilon})$. El producto de todas las contribuciones con x pequeño es acotado para cada corte fijo, lo que prueba (2).

En (2) los primos de $E_x(A)$ suman al menos $\log\log x-(1+\epsilon)\log\log\log x-O(1)$ en peso recíproco. Cada uno interviene en al menos $x^{4/5}$ predecesores diferentes de la misma clase y en particular tiene $v_r(\varphi(m))\ge x^{4/5}$. Este requisito por sí solo no fuerza el abaratamiento. Para el producto de todos los primos pequeños la razón de ese testigo diverge y la de la preimagen mínima queda acotada por el trabajo de Haytoumi.

# Revisión de signos y compatibilidad

30 de diciembre de 2026 UTC. [Reciprocidad](677/reciprocidad.md) y [programa](../experiments/677/reciprocidad.py). No encontré fallo en la relajación propuesta. Son entradas los datos de [local §2](677/local.md) y las leyes habituales de reciprocidad, Dirichlet y Hilbert.

## 1. Variables, realización, condiciones

Los $A_i,B_j$ concentran las valuaciones y dan idéntico producto de unidades por las ecuaciones locales. H contiene el módulo ocho y todo primo impar que figure en los símbolos. Módulo ocho se escogen independientemente los de $-1,2$, y después se compensa el signo de reciprocidad en cada componente prima impar. Un rectángulo conserva los productos completos usando inversas, por lo que cualquier corrección de signos de suma cero es realizable en las unidades.

La diagonal libre de X se ajusta por el mismo bit de suma total para las dos líneas propias, pues cada partición por tipo de líneas enumera una vez todas las celdas. L tiene núcleo exactamente de dimensión uno. Así (3) es simetría de la forma prescrita sobre la imagen de L, suficiente tras completar una base por congruencia, sin otra restricción diagonal. La elección sucesiva de primos utiliza módulos coprimos y fija los signos anteriores simultáneamente.

La elevación de los cocientes por fila a un mismo entero n es válida dando en p la precisión del módulo más la mayor valoración de ese bloque. Dos cocientes sólo compartirían un primo divisor de la diferencia de índices, ya retirado. Esto justifica la reciprocidad dentro del tipo y la reducción a W. En un cambio C, las contribuciones de A y B fuera de diagonal se completan con una matriz constante por columna y una diagonal escalar, cuyas contribuciones dan cero y $r_p C$. La contribución de $ee^t$ queda fija por las sumas y la diagonal añade C sólo para el signo de $-1$. Para el primo grande indicado el cuadrado de (4) es la identidad.

## 2. Rango y cuadrados

La acción de $T_{-1}$ es diagonal con el bit de i al aplicar a $e_i+e_{i+1}$. Para $j<i$ las primeras j coordenadas de la suma de las dos filas de $K_p$ telescopan a las valuaciones de $i-j$ e i. Para $j>i$ sumar las últimas $k-j$ obtiene $j-i,k-i$. El programa verifica las dos fórmulas en las paridades usadas y asigna bits distintos a los pares ordenados. Las sumas internas no llevan acarreos y la suma externa es XOR. Repetí la orden
```sh
python3 experiments/677/reciprocidad.py | diff -u experiments/677/reciprocidad.txt -
```

sin diferencias. La independencia del camino y de la reflexión en k par se ve ya en las posiciones $(1,2),(1,k-2)$ para $k\ge6$. Ambas formas conmutan como se requiere con cada $K_p$, luego cualquier bit $r_p=1$ elimina todo el espacio restante.

Para R cuadrado, fuera de la diagonal torcida el signo de $(\sigma(i)-j)(\sigma(j)-i)$ es negativo con la identidad y positivo con la inversión. En ella los productos completos de diferencias tienen signos respectivos positivo y negativo por ser k par en el segundo caso. El término extra de signo de $-1$ se cancela exactamente con la diagonal de E. Los factores retirados de A y B tienen producto en la misma clase cuadrática que los restantes. El bloque $ee^t$ aporta el producto de los bits suplementarios por fila y columna.

En la suma de Hilbert, el símbolo de los dos factores de soporte pequeño suma cero por la ley de producto, incluida la plaza real por positividad de A. La identidad con Jacobi para una unidad local se justifica levantándola a entero positivo con las clases dadas, y para dos unidades sólo interviene la plaza dos. Con $r=t/s$ se tiene $h_p(s,-t)=h_p(s,r)$ y $h_p(r,s-t)=h_p(r,s)+h_p(r,1-r)$, iguales si $r\ne1$. La diferencia constante es $n_p-m_p$ en la identidad o $n_p+m_p+k+1$ en la inversión. La igualdad a cero forzaría $t=s$ para todo i, incompatible con el producto R en ese mismo cuerpo local. La condición k par elimina el posible menos en el producto de la inversión. Por tanto la suma sobre i se anula en cada p. Esta realización de símbolos no exige acertar las diferencias completas módulo los primos nuevos.

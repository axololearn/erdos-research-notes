# Cota del período con un árbol de residuos

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se trata de excluir directamente períodos pequeños, sin asumir cotas sobre los factores primos o las configuraciones iniciales. El argumento de ordenar concentraciones es afín a las comparaciones por distorsión. En esta versión basta recortar el número de hijos tras cada coordenada. El umbral se elige a partir de un estadístico de orden y todos los cálculos son enteros.

## 1. Lema de ordenación

Sea $V=\prod_{i=1}^l M_i$, con $M_i=p_i^{b_i}$ potencias de primos distintos. La coordenada $i$ tiene $M_i$ valores. Un conjunto Y de residuos módulo V está en un árbol con cotas $r_i$, $1\le r_i\le M_i$, si en cada prefijo de las primeras $i-1$ coordenadas aparecen en Y como mucho $r_i$ valores de la siguiente coordenada. La cota se exige en el orden indicado.

Tomar una colección finita de clases de módulos $d\mid V$, con repeticiones y pesos no negativos, y sumar los pesos que cubren x, obteniendo $N(x)$. Ordenar en cada coordenada sus residuos poniendo primero los que tienen mayor valoración en $p_i$ (cero primero). Sea $R$ el producto de los primeros $r_i$ residuos respectivos y $N_0$ la suma cuando todas las clases se centran en cero. Para $h\ge0$,

$$
        \sum_{x\in Y}(N(x)-h)_+
           \le \sum_{x\in R}(N_0(x)-h)_+.                          \tag{1}
$$

Probar por inducción en l desde el producto vacío, con un solo residuo posible. Para un prefijo presente de longitud $l-1$ conservar los términos compatibles y sea k el número de valores de la última coordenada en Y con $N>h$. Una clase de módulo d contribuye en a lo sumo $\min(k,M_l/p_l^{v_{p_l}(d)})$ de esos valores. Alinear todas las clases en cero en esa coordenada y tomar los primeros k valores permite obtener todas esas contribuciones máximas simultáneamente. Restando $kh$ y mayorando por la suma de las partes positivas en los primeros $r_l$ se obtiene la cota del prefijo. Para cada valor final fijado aplicar la inducción al conjunto de prefijos presentes y las clases que sobreviven a ese valor tras el alineamiento. Esto da (1).

Además para toda clase módulo d la cantidad de elementos de Y en ella está acotada por
$$
           C(d)=\prod_{i=1}^l \min(r_i,M_i/p_i^{v_{p_i}(d)}).
$$
Basta recorrer el árbol. El mismo número es la cantidad de elementos de R divisibles por d.

## 2. Ampliación

Un módulo admisible tiene forma $p-1$ con $p\ge5$ primo. En cada divisor V del período buscado mantendremos un conjunto Y, del que sólo importan su tamaño S y sus cotas $r_i$, que escapa a todas las clases dadas con módulo divisor de V. Comenzamos con $V=S=1$.

Añadir al período un factor $m=p^b$ con p primo nuevo. Para cada $d\mid V$ y $1\le j\le b$ tal que $dp^j$ sea admisible o pase un filtro necesario, tomar una clase módulo d de peso $m/p^j$. Usar la proyección de la clase dada si existe y una clase arbitraria si no. Las clases dadas tienen módulos distintos. Para cada x de Y se pierden a lo sumo $N(x)$ de sus m extensiones, por coprimalidad.

Ordenar los $N_0(x)$ en R de mayor a menor contando multiplicidades. Como $S\le\prod_i r_i$ podemos tomar los primeros S. Sea h el último de éstos y G su suma total. Si $G\ge mS$ este orden no certifica el paso. Si $G<mS$ entonces $h<m$. En cada prefijo conservar a lo sumo $m-h$ hijos libres, tantos como se pueda. Se retienen en total al menos

$$
 \begin{aligned}
 (m-h)S-\sum_{x\in Y}(N(x)-h)_+
 &\ge (m-h)S-\sum_{x\in R}(N_0(x)-h)_+\\
 &=mS-G.
 \end{aligned}
$$

En efecto si $N(x)\le h$ se guardan $m-h$ y, si es mayor, al menos $m-N(x)$. El último paso usa que la suma de las partes positivas se concentra en los primeros S, incluso con empates. Conservar cualquier subconjunto de ese tamaño entero da la inducción con nueva cota $r_{l+1}=m-h$. Esto evita aplicar la comparación a una función truncada por arriba, que no sería convexa.

El cálculo se hace en la retícula de divisores. Para cada $t\mid V$, $N_0(x)$ con $\gcd(x,V)=t$ es la suma de los pesos correspondientes a $d\mid t$. La frecuencia de ese valor antes de agrupar empates es el producto de
$$
   \min(r_i,M_i/u_i)-\min(r_i,\lfloor M_i/(u_i p_i)\rfloor),
              \quad u_i=p_i^{v_{p_i}(t)} ,
$$
por diferencia entre divisibilidad y divisibilidad estrictamente mayor.

## 3. Exclusión simultánea de colas

Para un límite B explorar potencias de primos en orden creciente de primo. Como todos los módulos son pares el primer primo es dos. En cualquier prefijo de período V par con $S>0$ considerar un posible resto U, $VU\le B$, con todos sus primos mayores que los usados y al menos p. Sea k el mayor entero con $p^k\le B/V$. Las clases restantes tienen módulos $dt$ con $d\mid V$ par y $1<t\mid U$. Sobre las $SU$ extensiones de los supervivientes, una clase de módulo dt cubre a lo sumo $U\min(S,C(d))/t$ posiciones.

Poner $M=\sum_{2\mid d,\ d\mid V}\min(S,C(d))$. Si ya se exige que todos los primos restantes sean mayores que cinco, sustituir M por el máximo para $a\in(\mathbb Z/15)^\times$ de la misma suma restringida a $(da+1,15)=1$. En efecto para $a=t\bmod15$ todos los $dt+1$ primos posibles superiores a cinco satisfacen el filtro. Para cada t la suma de las capacidades es pues a lo sumo $UM/t$. Contando con multiplicidad, U tiene a lo sumo k factores primos. Para $p>k$,
$$
 \sum_{1<t\mid U}\frac1t\le(1+1/p)^k-1\le\sum_{j\ge1}(k/p)^j=\frac{k}{p-k}.
$$
Por tanto si $S(p-k)>kM$ no puede existir recubrimiento con ese prefijo y ese p mínimo permitido. La poda deja fuera todos los primos siguientes sin necesidad de volver a evaluarla.

Es suficiente tratar los primos hasta $H=2\,000\,000$ si $B\le10^{16}$. En efecto, al quedar sólo primos superiores a H, si $U>1$ se tendría $V<5\cdot10^9$, $k\le2$ y $M\le 2\sqrt V S\le142000 S$ por emparejamiento de divisores. Así la misma poda vale aun sin filtro modular.

## 4. Certificado

Para toda cobertura del 273 el mínimo común múltiplo de sus módulos es **mayor que $10^{13}$**. El [programa](../../experiments/273/period.cpp) prueba el enunciado por exclusión, sin presuponer que la cobertura sea irredundante. Desde la raíz del proyecto,

```sh
mkdir -p work/273
clang++ -std=c++17 -O3 experiments/273/period.cpp -o work/273/period
echo 10000000000000 | work/273/period
```

Salida verificada en la versión de búsqueda por orden creciente

```text
10000000000000 252000 391544 243457926 0
```

Las columnas indican el límite, visitas de search, pasos de advance, suma del número de divisores tratados por advance y pasos que no certifican por este criterio. Si la última columna no es cero el programa devuelve código uno, sin concluir cobertura ni exclusión.

* allowed excluye $d\le2$, comprueba primalidad de $d+1$ hasta H y después admite todos los candidatos que no descartan los primos hasta cien. Son condiciones necesarias.
* Las celdas de los divisores se ordenan por bloques, con el último exponente como coordenada de mayor paso. En advance, la suma acumulada por cada coordenada convierte los pagos de d en el perfil de $N_0$. El bucle de selección separa por pivote, poniendo primero los pagos estrictamente mayores. Pueden aparecer frecuencias nulas. Si las S posiciones que faltan caben en la parte superior se conserva ésta, de lo contrario se suma su contribución y se descuentan sus posiciones. Un empate se paga sólo por las posiciones que siguen faltando hasta S. El intervalo decrece en cada paso no terminal porque se quita como mínimo el pivote.
* La poda tail usa el umbral de cinco sólo si el próximo primo permitido más pequeño ya lo supera. Para el resto, se usa la cota sin congruencias. Cuando la ampliación tiene supervivientes y no cabe ningún primo mayor, se omite la llamada al prefijo terminado.
* No hay redondeo de coma flotante. Para el límite máximo de entrada $10^{16}$ todos los números de divisores son a lo sumo $2\cdot10^8$ por parejas, dejando holgura para duplicarlos en los índices de tipo int de 32 bits. Las frecuencias y cotas se multiplican hasta V o $Vm\le B$. Antes de acumular hay peso $\le m$ por cada divisor, por la serie geométrica de potencias. Por ello las sumas parciales de los pesos no superan $Vm\le B$. La factura de S pagos y los productos para la poda emplean 128 bits, con $k\le53$. Para la corrida indicada, cada potencia de primo en un prefijo activo determina un entero distinto hasta $10^{13}$, de modo que incluso el contador de coste no excede $\sum_{n\le10^{13}}\tau(n)\le10^{13}(1+\log(10^{13}))$.


## 5. Elección adaptativa de la cota de hijos

Se puede superar el umbral anterior sacrificando parte del tamaño S para obtener una restricción adicional sobre las proyecciones **futuras**. En vez de elegir sólo el último coste entre los S primeros de §2, cualquier umbral entero $0\le h<m$ da por la misma prueba la nueva cota $r=m-h$ y asegura

$$
                S'=rS-\sum_{x\in R}(N_0(x)-h)_+ .
$$

Si $S'$ es positivo se puede seguir con cualquier subconjunto de ese tamaño. Incluso bajar S puede convenir a cambio de reducir el límite r y el tamaño de los conjuntos R desde el siguiente paso. La decisión que se emplea es maximizar $S'/(m+r)$ entre los umbrales probados. No se requiere que sea óptima en ningún sentido para certificar el resultado.

[score.cpp](../../experiments/273/score.cpp) coincide con el programa anterior salvo el cálculo de S y r en advance. Se ordenan los costes en orden descendente y se consideran los de frecuencia positiva hasta llegar al número S. Si en h hay A posiciones precedentes con suma C, la pérdida es $C-hA$. Los empates previos no cambian la resta, y nada posterior aporta. El cálculo del crédito bruto $(m-h)S+hA$ no excede $mS$ por $A\le S$. Sólo se resta C si el resultado es positivo. La comparación de dos cocientes se hace por productos cruzados de hasta $2B^2$, admisibles en 128 bits.
La cota resultante es **mínimo común múltiplo mayor que $10^{14}$** para cualquier cobertura de las permitidas. La reproducción desde la raíz usa las órdenes siguientes.

```sh
mkdir -p work/273
clang++ -std=c++17 -O3 experiments/273/score.cpp -o work/273/score
echo 100000000000000 | work/273/score
```

Se obtuvo la salida en el mismo formato de §4.

```text
100000000000000 492511 745918 654979916 0
```

En esta prueba se ha comprobado en cada prefijo tratado que la unión deja al menos una clase sin cubrir. El resultado sobre el mcm no implica la exclusión de todos los módulos individuales hasta la misma cota.

Una prueba a $10^{15}$ con el mismo programa da código uno y el registro final

```text
1000000000000000 1119122 1725378 2412656841 50
```

El menor prefijo donde esta regla quedó sin certificado es $134926567776000$. Ni este dato ni la existencia de los otros 49 huecos prueban que algún sistema de clases con esos períodos sea una cobertura. Los resultados confirmados se restringen a las salidas sin huecos.

[Alcance de la formalización parcial](lean.md).

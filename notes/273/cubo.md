# Localización de los primeros ocho factores

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md) y [notación de soporte](soporte.md). Queremos acotar también el tamaño del octavo primo mayor que tres que divide el período Q de cualquier cubierta. Para ello añadimos una reserva al recorrido de soporte.

## 1. Coste de los primos grandes

Fijar $T\ge 2000$. Usar la construcción de probabilidades de soporte hasta todos los primos de Q no mayores que T. Escribir $\gamma_p$ para sus topes y $\gamma_2=\gamma_3=1$ incluso si el tres sólo interviene en las clases añadidas a la base. Para cada primo posterior q, exigir $\delta_q=1/3$ y $\gamma_q=3/2$. Tenemos
$$
                \tfrac32(x-1/3)_+\le2x^3\qquad(x\ge0)
$$
por $4x^3-3x+1=(2x-1)^2(x+1)$.

Olvidar tanto la criba de sucesores primos como los huecos de la base al cobrar las etapas $q>T$. Alinear en cada coordenada previa como en [celdas §2](celdas.md), esta vez sin condicionar por un sitio y usando los rangos enteros desde cero incluso en 2 y 3. En los rangos independientes anteriores a q la suma de pesos queda mayorada por
$$
   \sum_{a\ge1}q^{-a}\nu_2\prod_{2<p<q}(\nu_p+1),
$$
pues el cofactor debe seguir siendo par. El producto recorre sólo los primos usados. La comparación se aplica a la parte positiva antes de usar la cota cúbica.

Por las colas geométricas,
$$
 \mathbb E\nu_2^3=13,\qquad
 \mathbb E(\nu_p+1)^3=1+\gamma_p L(p),\qquad
 L(p)=\sum_{a\ge1}\frac{(a+1)^3-a^3}{p^a}
     =\frac{7p^2-2p+1}{(p-1)^3}.
$$
En tres el segundo valor es $33/4$. Poner
$$
 D=\frac{429}4\prod_{\substack{5\le p\le T\\p\mid Q}}
       (1+\gamma_p L(p)).
$$
Dado que $(3/2)L(p)\le11/p$ para $p>T$ por sustitución directa, todo el coste de las etapas altas queda acotado por
$$
   2D V(T),\qquad V(T)=\sum_{q>T}
      \frac1{(q-1)^3}\prod_{T<p<q}\left(1+\frac{11}{p}\right).      \tag{1}
$$
En V se pueden usar todos los primos, incluso los ausentes de Q.

## 2. Extremo infinito

Para todo entero $j\ge24$ hay a lo sumo $2\cdot2^j/j$ primos en $(2^j,2^{j+1}]$, ya que su producto divide al binomial central de orden $2^{j+1}$, a lo sumo $2^{2^{j+1}}$. El producto de los factores $1+11/p$ por intervalo no excede $\exp(22/j)\le 8/3$, por ejemplo usando $e<11/4$ y $\exp(1/12)>13/12$. Así

$$
 V(2^{24})\ \le\ \frac{2^{-48}}{12}
       \sum_{i\ge0}\frac{(8/3)^{i+1}}{4^i}\ <\ 2^{-48}.
$$
Se puede bajar al umbral T partiendo de este último valor y recorriendo en orden descendente los primos p en $(T,2^{24}]$, actualizando
$$
             v\leftarrow v+\frac{11v}p+\frac1{(p-1)^3}.
$$
Se obtiene una cota superior de V(T). En efecto el primo añadido afecta a cada sumando de los mayores mediante el factor $1+11/p$, y su propio sumando no recibe tal factor.

## 3. Integración en el recorrido de soporte

Si hubiera a lo sumo siete primos de Q en $(3,T]$, ejecutar el mismo recorrido en ese intervalo y exigir las siguientes pruebas complementarias.

* Al terminar cualquier prefijo antes de los primos mayores que T debe quedar demanda estrictamente superior a (1), con D según los topes del prefijo.
* Al aplicar [soporte (4)](soporte.md) porque quedan a lo sumo k primos en el intervalo y todos son al menos q, sumar a aquel coste
$$
           2D V(T)(1+L(q))^k
$$
con D calculada en el prefijo ya procesado. Esto basta porque al pagar los primos intermedios con (4) sus coordenadas se dejan uniformes y $L(p)$ decrece.

## 4. Resultado y reproducción

**Todo período Q de una cubierta del 273 tiene al menos ocho factores primos distintos en $(3,4096]$.** Aquí Q puede contener arbitrariamente muchos factores por encima de ese umbral. En particular el octavo primo mayor que tres de Q es a lo sumo 4093.

El [programa](../../experiments/273/cubic.cpp) comparte la inicialización y el cálculo de etapas con [distinct.cpp](../../experiments/273/distinct.cpp). Se usa la misma base de cinco filas de [soporte](soporte.md), incluido el crédito de la etapa del cinco cuando procede. La primera prueba de saldo se hace al aceptar cada primo, incluso si es el séptimo. Para el caso sin primos del intervalo basta la prueba de poda en la raíz, o la comparación del saldo inicial con el coste de la cola. También se verifica si se llega al primer primo mayor que T sin haber podado. Un fallo de precio o de reserva ya se cuenta como incidencia sin certificado.

El valor M de factor y search representa la cota D en milésimos y es distinto del producto de primera potencia guardado en mass. Cada factor se redondea hacia arriba y se usa la escala $R^2$ en v, volviendo a R por exceso en reserve para $2V(T)$. Los productos nuevos caben en 128 bits con signo. Para el barrido se tiene $p<5000$, cada factor nuevo es menor que diez y hay a lo sumo siete, por lo que el M entero no llega a $2\cdot10^{12}$ y el numerador de factor no llega a $10^{35}$. La actualización de v es creciente y su máximo se acota también por la salida de reserve.
Un control en el bucle exige $v\le10^{18}$, y cada actualización antes de comprobarlo es menor que $2\cdot10^{18}$ porque $p>4096$. Las cotas de soporte cubren los restantes cálculos.

```sh
mkdir -p work/273
python3 experiments/273/bases.py
clang++ -O3 -std=c++17 experiments/273/cubic.cpp -o work/273/cubic
printf '7 3 0\n7 5 1\n7 3 2\n7 3 3\n7 5 4\n' | work/273/cubic
```

La salida de bases.py se especifica en soporte §4. Tras ella se obtiene

```text
reserve 153101
7 3 0 6978 9627 94320465 0
7 5 1 5444 7511 74153571 0
7 3 2 5456 7208 68984324 0
7 3 3 4365 5428 49392669 0
7 5 4 4813 6649 66428106 0
```

El último número de cada una de las cinco filas es cero. Con ello se obtiene el resultado.

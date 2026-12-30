# Factores primos del período sin acotar sus exponentes

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se demuestra con cálculo finito que en toda cobertura del problema 273 el mcm Q de los módulos debe tener **al menos ocho factores primos distintos mayores que tres**. En particular $\omega(Q)\ge10$, con $\omega$ contando factores primos distintos. No se imponen restricciones al tamaño ni a las multiplicidades de los primos.

## 1. La base

Se pueden añadir las siete clases admisibles de módulos divisores de 144 si faltan. Sea S el número de sitios de $\mathbb Z/144$ que quedan. Las siguientes cinco filas dan posibilidades para una cota inferior s de S y cotas superiores $144C(d)$ al número de sitios libres en una sola clase módulo d para $d=2,4,6,8,12,16$. Se da también un crédito conjunto b aplicable sólo cuando se procesa el primo cinco con umbral cero.
$$
\begin{array}{c|r|rrrrrr|r}
 \text{fila}&s&2&4&6&8&12&16&b\\\hline
 0&49&31&27&16&18&12&9&7\\
 1&52&40&20&24&12&12&6&0\\
 2&53&39&27&24&18&12&9&12\\
 3&53&40&36&16&18&12&9&8\\
 4&55&72&36&24&18&12&9&0
\end{array}
$$
Para verificar las filas, fijar por traslación la clase de módulo cuatro en cero y la de seis en cero o uno según la paridad relativa. Todavía se puede trasladar en múltiplos de doce, lo que permite llevar simultáneamente la de 16 a un resto menor que cuatro y la de 18 a uno menor que seis. En efecto el múltiplo se elige resolviendo una congruencia módulo cuatro y otra módulo tres. Enumerar esas posibilidades y los doce restos de la clase módulo doce con [bases.py](../../experiments/273/bases.py).

Las últimas dos clases, 36 y 72, quitan como mucho seis sitios más. Si tras las cinco primeras quedan al menos 61, o tras las siete al menos 55, usar la fila 4. En otro caso recorrer todas las elecciones de los dos últimos residuos. Para $c_d$ la ocupación máxima real de una clase módulo d tras las siete, se encuentra siempre una de las cuatro filas iniciales con los topes indicados y
$$
       5(S-s)+\sum_{d=2,6,8,12}(144C(d)-c_d)\ge b.                \tag{0}
$$
El programa calcula los cuatro sumandos del crédito sólo tras verificar las seis cotas. Se enumeran las dos últimas clases aun cuando una de ellas ya esté contenida en lo cubierto.

Para $d=2^i3^j$ par no incluido en la tabla se toma $C(d)=1/d$. Para toda potencia inicial V de estos dos primos múltiplo de 144, el número de puntos de una clase de módulo $d\mid V$ en los sitios libres levantados a V es a lo sumo $VC(d)$. Las frecuencias
$$
 f(d)=C(d)-C(2d)-C(3d)+C(6d)
$$
son no negativas, por sustitución en las cinco filas para $d=2,4,6,8,16$ y por ser $1/(3d)$ fuera de los casos afectados. En particular el cambio de 28 a 31 evita una frecuencia negativa. Se tiene
$$
             \sum_{\substack{t\ {\rm par},\ t\mid 6^\infty\\d\mid t}} f(t)=C(d)
$$
por telescopado, donde $t\mid6^\infty$ significa que los únicos primos permitidos son dos y tres.

## 2. Una etapa con todas las potencias

Ordenar tras 2,3 los primos de Q que sean mayores que tres. Para cada uno elegir $0\le\delta_q\le 2/3$ y $1/(1-\delta_q)\le\gamma_q\le3$. Usar para la etapa q la probabilidad de [celdas §2](celdas.md), con masa alcanzada $(\alpha-\delta_q)_+/(1-\delta_q)$ en cada prefijo. Esto garantiza la cota de átomo con factor $\gamma_q$. Las coordenadas 2 y 3 son uniformes.

Sea P la lista de primos mayores que tres ya procesados antes de q. En los siguientes sumatorios d recorre los enteros pares con factores en $\{2,3\}\cup P$, incluyendo potencias arbitrarias. Descomponer $d=tb$, con $t\mid6^\infty$ y b de soporte en P. Sean $\nu_p$ independientes de colas $\Pr(\nu_p\ge k)=\gamma_p/p^k$ para $p\in P,k\ge1$. Poner
$$
 F(d)=f(t)\Pr\left(\prod_{p\in P}p^{\nu_p}=b\right),
 \quad A(d)=\frac1d\prod_{p\mid b}\gamma_p,\quad
 E(d)=A(d)(1-tC(t)).
$$
Así
$$
 \sum_{v:d\mid v}F(v)=A(d)-E(d),\qquad
 M=\sum_d A(d)=\frac32\prod_{p\in P}\left(1+\frac{\gamma_p}{p-1}\right), \tag{1}
$$
donde en la primera suma varía v, múltiplo de d con soporte permitido.

Escribir
$$
     z(v)=\sum_{\substack{d\mid v,\ 2\mid d,\ a\ge1\\dq^a+1\ \mathrm{primo}}}q^{-a}.
$$
La masa que alcanza la etapa q dentro de los sitios libres iniciales está acotada superiormente por
$$
             \gamma_q\sum_v F(v)(z(v)-\delta_q)_+.              \tag{2}
$$

En efecto, para las clases realmente presentes y un período suficientemente divisible, eliminar en orden inverso las coordenadas de P como en celdas §2. Para cada valor de los rangos resultantes queda una comparación de exceso en dos cadenas con pesos $q^{-a}$ y tipos de resolución dados por las potencias de 2 y 3 de cada módulo. Aplicar [escalera §3](escalera.md) normalizada por V con el mayorante C. La columna de tipos impares, para la que se puede usar el mayorante uno, nunca aporta al exceso por paridad. En el rectángulo finito de exponentes de V las diferencias mixtas son exactamente las frecuencias f agregadas, truncando ambos índices en los topes de V por telescopado. Por ello se puede desarrollar el resultado como suma sobre v sin cotas de exponentes. Hasta aquí se han retenido sólo las activaciones de módulos presentes. Añadir las restantes a z sólo aumenta el resultado, pues $F\ge0$. La convergencia de la serie es consecuencia de (1) y de $\sum_{a\ge1}q^{-a}=1/(q-1)$.

## 3. Certificado con truncamiento

Poner $B=20\,000\,000$. Partir de demanda $s/144$ y descontar por las clases de módulo divisor de $6^\infty$ no contenidas en la base el precio
$$
 \frac32-\sum_{\substack{d\le B,\ 2\mid d,\ d\mid6^\infty\\
                    d\mid144\ \mathrm{o}\ d+1\ \mathrm{compuesto}}}\frac1d.
$$
Es una cota superior porque cubre todo d de esa forma que no se haya excluido, incluso por encima de B. Para el paso q descontar el precio siguiente, con $z_B$ restringiendo z a $dq^a\le B$.

$$
 \gamma_q\left(\frac{M}{q-1}
     -\sum_{d q^a\le B}\frac{J(d,a)}{q^a}
     -\sum_{v\le B} F(v)\min(z_B(v),\delta_q)\right),            \tag{3}
$$
con $a\ge1$ y $J(d,a)=A(d)$ si $dq^a+1$ es compuesto, $E(d)$ si es primo. En efecto, (1) permite mayorar $\sum Fz$ por los dos primeros términos entre paréntesis, y el último es una cota inferior del descuento $\sum F\min(z,\delta_q)$. Por (2) se obtiene (3).

Recorrer los primos mayores que tres en orden creciente. En un nodo con k factores primos aún permitidos, si todos son al menos q, se puede descartar toda la rama cuando la demanda restante sea estrictamente superior a
$$
                   M\left((1+1/(q-1))^k-1\right).              \tag{4}
$$
Usar distribución uniforme en las etapas futuras. Basta entonces sumar las probabilidades de las clases cuyos módulos usen alguno de esos factores primos, sin criba de primalidad de sucesores. Por el tope de los átomos previos se cobra a lo sumo $A(d)$ multiplicado por los recíprocos de las potencias nuevas, sumando d de soporte previo. Desarrollar el producto da (4). Vale también para menos de k etapas y justifica omitir simultáneamente los primos que no se enumeren.

**Crédito al visitar el cinco.** Se visita primero entre los primos mayores que tres si está presente. En las filas con crédito positivo se exige $\delta_5=0$ y $\gamma_5=1$. Al precio de (3) se le puede descontar entonces $b/720$ al combinarlo con la demanda inicial. En efecto ya se ha dejado sin contar $(S-s)/144$ de la demanda. Cada uno de los módulos $5d$ para $d=2,6,8,12$ tiene sucesor primo, y (3) cuenta en cada caso $C(d)/5$. Para una clase real de ese módulo por uniformidad bastaba $c_d/720$, lo que permite descontar la diferencia. Si falta esa clase su contribución real es cero, aún menor. Sumando se aplica (0). Si falta el cinco no se usa el crédito, y al descartar por (4) una cola que lo pudiera incluir tampoco se ha aplicado este crédito a la rama pendiente.

## 4. Reproducción

En [distinct.cpp](../../experiments/273/distinct.cpp) la unidad es $1/R$ con $R=10^{13}$. Se redondea por abajo la demanda y por arriba M. La celda de índice d contiene cotas inferiores para $A,E,F$ respectivamente. Se omiten d mayores que B en la tabla, conservando todas las potencias en M.

* En init, cap devuelve $\lfloor144R C(d)\rfloor$. Restar dos antes de dividir la diferencia mixta por 144 compensa las dos restas de valores truncados. Si el numerador es ligeramente negativo, truncar hacia cero sigue siendo válido por $f\ge0$. Para el ahorro E se descuenta una unidad adicional a la resta por la misma razón.
* En price, fee redondea hacia arriba el primer término de (3) y liquida J hacia abajo. z recibe los recíprocos truncados y se acumula por los primos previos de menor a mayor, cada vez por d creciente, para sumar sobre todos los divisores pares. En los múltiplos de dos no divisibles por cuatro no se agrega el padre impar. Se obtienen cotas inferiores para $z_B$.
* En compare se prueban como $\delta_q$ cero, cada nivel de la tabla hasta dos tercios y el truncamiento de dos tercios. La lista ordenada separa el descuento de (3) en la suma parcial de los costes de rangos ya vistos y la masa restante por el umbral. El orden de los empates es indiferente. Se usa $\gamma_q$ redondeada por exceso, en la etapa y en las cotas de átomos posteriores. Sólo se conserva una estrategia de demanda restante positiva, según un cociente que penaliza la distorsión. Si se aplica el crédito, la prueba en cero es la única usada y se exige que ya deje saldo positivo antes de sumar el crédito redondeado hacia abajo. El parámetro bias de este cociente no interviene en la garantía matemática.
* En extend se actualizan los coeficientes. El índice d conserva sus A,E y multiplica F por $1-\gamma_q/q$. El índice $dq^a$ multiplica A,E por $\gamma_q/q^a$ y F por este factor por $1-1/q$. El conjunto de índices en la tabla se genera sin repeticiones por factorización única. El barrido comprueba (4) redondeando por exceso en cada paso el incremento sobre M. Si se agotara la lista, se comprueba expresamente el criterio para q igual a B.

Para las cinco entradas indicadas los índices sencillos y las llamadas $6d$ a cap no superan $6B+2$ y los productos en el avance de potencias están bajo $B^2$. M como número real no llega a 50 porque cada factor es como mucho $7/4$ y se aplican a lo sumo seis. El coste z no supera $\tau(d)/(q-1)\le2\sqrt B/4<2300$ y el resto de los cargos o descuentos simples se acota por $100$ antes de escalar. En particular las magnitudes de coste en 64 bits son menores que $3\cdot10^{16}$. Los productos múltiples en 128 bits con signo son menores que $10^{36}$, pues el mayor factor auxiliar en la actualización de dos masas escaladas es q, a lo sumo B. Las sumas parciales en compare sólo usan los niveles de coste hasta $2R/3$ y masa total como mucho R. Además de esas cotas se puede activar la comprobación dinámica de desbordamiento.

```sh
mkdir -p work/273
python3 experiments/273/bases.py
clang++ -O3 -std=c++17 experiments/273/distinct.cpp -o work/273/distinct
printf '7 3 0\n7 5 1\n7 3 2\n7 3 3\n7 5 4\n' | work/273/distinct
```

```text
Counter({0: 7816, 1: 7560, 2: 7192, 3: 1840}) {2: 12, 0: 7, 1: 6, 3: 8}
7 3 0 6958 9580 93691698 0
7 5 1 5432 7476 73686029 0
7 3 2 5449 7173 68479082 0
7 3 3 4357 5406 49091716 0
7 5 4 4802 6607 65829495 0
```

Las líneas finales muestran el límite de factores mayores que tres, el parámetro de penalización, la fila inicial, los nodos visitados, las etapas ensayadas, el total de longitudes de sus tablas y el número de incidencias sin certificado. El cero en esa última columna excluye cualquier cobertura con siete o menos factores primos mayores que tres.

## 5. El factor tres

Si $3\mid Q$ se obtiene $\omega(Q)\ge10$ pues todos los módulos son pares. Si falta el tres y hay a lo sumo nueve factores mayores que tres, acotar la masa total incluso de todos los módulos pares con ese soporte. Sólo pueden admitirse los congruentes con uno módulo tres. Usando el carácter no principal $\chi$ módulo tres y llamando P al soporte mayor que tres, la masa admisible es a lo sumo
$$
 \frac12\left(
   \prod_{p\in P}\frac{p}{p-1}-
   \frac13 \prod_{p\in P}\frac{p}{p-\chi(p)}\right).
$$
En efecto en dos se suma sobre exponentes positivos y $\sum_{i\ge1}(-1/2)^i=-1/3$. Sustituir $\chi(p)$ por $-1$ da un mayorante, y en ambos productos ahora el caso peor corresponde a los primeros nueve primos desde cinco. Se obtiene menos de $1.008$. Aquí se incluyó el 64, cuyo sucesor 65 es compuesto. Restando $1/64$ queda una masa menor que uno, imposible para una cubierta. Este último recurso es afín a la separación modular de [Eriksson](frontera.md), quien anuncia la necesidad del tres en general.

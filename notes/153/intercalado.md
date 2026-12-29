# Hueco máximo de orden raíz, sin pérdida logarítmica

29 de diciembre de 2026 UTC. Propuesta parcial para [Erdős 153](https://erdosproblemaday.com/problem/153). Intercalar dos subconjuntos de una parábola pequeña y llevarlos a puntas opuestas de un núcleo de diámetro cuadrático. La escala de las puntas ahora es **lineal** en n. Una suma mixta puede usar el mismo paquete completo en cada traslado, lo que elimina la pérdida logarítmica de [cola](cola.md) en el máximo. No se afirma prioridad.

**Proposición.** Para todo n suficientemente grande hay un Sidon A de n enteros con diámetro de orden $n^2$ tal que los huecos g entre sumas consecutivas distintas, incluidos los dobles, satisfacen simultáneamente
$$
 \max g\ll\sqrt n,\qquad
 N_A(h)=\#\{g:g\ge h\}\ll n^2/h^2\ (h\ge1),\qquad
 N_A(h)\gg n^2/h^2\ (1\le h\le\sqrt n).                       \tag{1}
$$
Se cuentan huecos con multiplicidad. En particular el máximo es comparable a $\sqrt n$ y con $t=n(n+1)/2$ se tiene, para cada r real fijo positivo,
$$
 \frac1t\sum g^r\asymp_r
 \begin{cases}
 1& r<2,\\
 \log n&r=2,\\
 n^{(r-2)/2}&r>2.
 \end{cases}
$$
Basta integrar $rh^{r-1}N_A(h)$, usando $N_A(h)=t-1$ por debajo de uno. El segundo momento sigue divergiendo en estos ejemplos. No se determina el orden mínimo del máximo.

## 1. Dos conjuntos pequeños

Elegir $k=2\lceil B\sqrt n\rceil$, con B una constante suficientemente grande. Tomar un primo $k<p<2k$ y las marcas
$$
                       z_i=2pi+[i^2]_p\quad(0\le i<k),
$$
usando representantes de cero a $p-1$. Forman un Sidon. Una igualdad de dos sumas fija las sumas de los índices, porque la suma de cifras bajas es menor que $2p$. Al reducir módulo p fija también las sumas de cuadrados y por tanto los productos. El par no ordenado se recupera por las raíces de la cuadrática correspondiente.

Tomar E de las posiciones pares y F de las impares, restando a cada lista su propio mínimo. Los dos Sidon tienen diferencias positivas disjuntas porque provienen de subconjuntos disjuntos del mismo Sidon. Ambos empiezan en cero y para k grande terminan entre $k^2$ y $T=4k^2$. Todo hueco entre sus propias marcas consecutivas es menor que $5p$. En efecto un paso de dos índices cambia la cifra alta en $4p$ y la baja en menos de p en valor absoluto.

## 2. Núcleo y ensamblaje

Sea $m=n-k$ y tomar como H, normalizado con mínimo cero y máximo W, el Sidon de m marcas de [Davis con OpenAI Codex, §§1–2 y 7](https://itsdavis.com/solved-conjectures/results/erdos-153-sidon-gaps/gap-tail/). Usamos de esa construcción
$$
 W\asymp n^2,\quad N_H(h)\ll n^2/h^2,\quad
 |H\cap I|\ll 1+|I|/n,\quad
 \max\{\text{huecos entre marcas consecutivas de H}\}\le C n .
$$
Aquí I es un intervalo de enteros. Las últimas dos propiedades se leen en su fórmula (3). Cada fila ocupa un intervalo de longitud $48p'$ con $p'\asymp m$ el primo del núcleo. Hay tres marcas por fila salvo una última posible de una o dos. Las constantes pueden elegirse con sólo exigir $n/2\le m\le n$, independientemente de B. Elegir por tanto B con $k^2>Cn$ y después n suficientemente grande. Para el máximo solo bastaría como H la misma receta elemental de la sección 1 con m marcas y otro primo entre m y $2m$.

Poner $P_0=E\cup(W-F)$. Para n grande se tiene $4T<W$. Esto separa las tres zonas de sumas de $P_0$. Las exteriores son de Sidon por construcción y las mixtas no se repiten por las diferencias disjuntas. Así $P_0$ es Sidon y tiene k marcas. Sus diferencias positivas están en $[1,T]\cup[W-2T,W]$.

Unir dos marcas distintas de H si su diferencia en valor absoluto es una diferencia positiva de $P_0$. Cada marca tiene a lo sumo d vecinos con d constante absoluta, pues $T=O(n)$ y la cota de marcas de H por intervalo se aplica en los dos sentidos a cada una de las dos franjas. Colorear H propiamente con $c(x)\in\{0,\ldots,d\}$. Poner $P=10(d+1)$ y
$$
        A=\{Px+1+3c(x):x\in H\}\ \cup\ P P_0 .
$$
Hay n marcas incluso si los conjuntos iniciales se solapaban. En una igualdad de sumas se recuperan la suma de posiciones sin etiquetas y la suma de etiquetas por ausencia de acarreo. Módulo tres esta última determina la cantidad de marcas del núcleo. Dos del mismo tipo se resuelven por Sidon en ese tipo. En las sumas mixtas una colisión exigiría dos marcas diferentes del núcleo con el mismo color y cuya diferencia pertenece a $P_0-P_0$, imposible. El mínimo es cero y el máximo $D=PW+1+3c(W)$.

## 3. Cobertura por las sumas mixtas

Los intervalos $[x,x+\max E]$, $x\in H$, cubren $[0,W]$ porque el hueco máximo de H no llega a $k^2$. Los intervalos $[x+W-\max F,x+W]$ cubren $[W,2W]$ por el mismo motivo. En cada uno, las sumas mixtas sin etiquetar tienen malla de paso a lo sumo $5p$, con ambos extremos presentes. Por tanto todo punto de $[0,2W]$ está a distancia a lo sumo $5p$ de una suma mixta. Tras multiplicar por P y sumar la etiqueta de la marca del núcleo, cada punto de $[0,2D]$ está a distancia a lo sumo $5pP+3P$ de una suma de A, incluyendo el último tramo de longitud menor que $2P$. Aplicar esto al punto medio de cada hueco para obtener el máximo de (1).

## 4. La cola

Para un conjunto S poner $V_S(h)=\sum(g-h)_+$ con g los huecos de S. De la cola superior del núcleo por integración se tiene $V_{H+H}(h)\ll n^2/h$ para $h\ge1$. Los puntos de $H+H$ pasan a los de la suma del núcleo etiquetado conservando el orden. En efecto se multiplican por P y se añade una cantidad entre cero y $P-1$. Cada hueco nuevo entre ellos es a lo sumo $2P$ veces el anterior. Al añadir todas las otras sumas sólo se subdividen huecos, salvo dos posibles extensiones de longitud acotada en los extremos, cada una de contribución $O(1/h)$ porque desaparece para h grande. Se deduce $V_{A+A}(h)\ll n^2/h$ para todo $h\ge1$, usando la longitud total para h acotado. Cada hueco de tamaño al menos h contribuye al menos $h/2$ en $V_{A+A}(h/2)$, lo que da la cola superior.

Para la inferior, elegir $x=\rho n^2/h$ con $\rho>0$ suficientemente pequeño y $1\le h\le \rho\sqrt n$. Se tiene $x\le2D$ y en $[0,x]$ hay $O(1+x/n+k)=O(x/n)$ marcas, con constante independiente de $\rho$, por la regularidad del núcleo y $x/n\ge\sqrt n$. Hay a lo sumo $O((x/n)^2)$ sumas hasta x. Recortando los huecos a $[0,x]$ se deduce
$$
            V_{A+A}(h)\ge x-O(h(x/n)^2)\ge x/2.
$$
En $C_*h$, por la cota superior y para $C_*$ fijo suficientemente grande, queda a lo sumo $x/4$. La diferencia de ambos valores de V es a lo sumo $C_*h N_A(h)$, y resulta la cota inferior hasta $\rho\sqrt n$. Multiplicar finalmente A por un entero fijo mayor que $1/\rho$ da el rango anunciado hasta $\sqrt n$, sin alterar los órdenes de las demás cotas. Para umbrales que al deshacer la dilatación quedan por debajo de uno se cuentan todos los huecos.

## Alcance formal

[P153](../../lean/Erdos/P153.lean) y [P153Finite](../../lean/Erdos/P153Finite.lean) incluyen tips_sidon, greedy y bounded_assembly para el ensamblaje. Ver [alcance de Lean](lean.md). La cola y la elección de los núcleos se justifican en papel.

[P153Mesh](../../lean/Erdos/P153Mesh.lean) añade el grado acotado de los conflictos, la cobertura mixta y la transferencia al máximo de huecos efectivos tras la coloración. [Lectura independiente](../review-153-intercalado.md).

## 5. Variante elemental con constante explícita verificada

Para cada $n\ge400$ hay un Sidon de n enteros con
$$
                   \max g\le79000\lfloor\sqrt n\rfloor .
$$
El [teorema de Lean](../../lean/Erdos/P153AllGap.lean) comprueba esta afirmación completa, distinta de la estimación simultánea de colas de (1). La constante sólo busca facilitar la comprobación.

Tomar $s=\lfloor\sqrt n\rfloor+1$, $m=n-2s$. Se cumplen $m\ge100$, $s\ge4$ y $m\le s^2\le2m$. Por Bertrand elegir primos $2s<p\le4s$ y $m<q\le2m$. Usar la parábola de la sección 1 con $2s$ marcas y primo p para las puntas. Ahora $T=4ps$. En cada extremo, para cada entero de cero a $R=4p(s-1)$ hay una marca inferior a distancia a lo sumo $9p$, permitiendo igualdad. En efecto, para $z\in[0,R]$ y $u=\lfloor z/(4p)\rfloor$ tomar el índice de paquete $\max(0,u-1)$. La marca de índice j dista menos de p de $4pj$.

Para H usar la misma parábola con m marcas y primo q. Su máximo W supera $4T$, los huecos entre marcas son a lo sumo $3q\le R$ y en cada intervalo de longitud $2T\le64q$ hay a lo sumo 34 marcas. El grado de conflictos es como máximo $3\cdot34$ contando para x los intervalos $[x-T,x+T]$, $[0,2T]$ y $[W-2T,W]$. Por tanto $P=1030$. La prueba formal de cobertura compara dos sumas de A con sus posiciones anteriores a etiquetar. Si estas posiciones difieren en al menos $2\cdot9p+2$, existe una posición de suma mixta estrictamente entre ellas, y permanece en medio después del cambio de escala y las etiquetas. Así el máximo es a lo sumo $1030(18p+2)\le75000s\le79000\lfloor\sqrt n\rfloor$.

El [comprobador](../../experiments/153/check_mesh.py) construye ejemplos directamente y verifica todas sus sumas. El tamaño máximo y el coste de la cola de estos ejemplos concretos no se usan como premisas de Lean.

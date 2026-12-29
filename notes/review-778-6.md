# Dictamen sobre las listas azules, los umbrales y la robustez

29 de diciembre de 2026 UTC. Lectura adversarial independiente por IA de [listas.md](778/listas.md) con [densidad.md](778/densidad.md) y [ventanas.md](778/ventanas.md). No encontré una objeción que invalide el resultado con $\delta$ fijo. Preciso el alcance de la hipótesis sobre exclusiones para $\delta$ variable y propongo dos refuerzos. Sin examen humano ni formalización.

## De la prueba principal a la lista

La lista debe fijarse antes de jugar. La estrategia depende de esa lista y no se garantiza el mismo resultado para todas las listas con una misma partida. Hay una elección compatible de las dos partes del potencial azul. Se restringen a la lista tanto las cliques como cada uno de los dos miembros de cada pareja negativa. Para cada primera clique de la lista los costes relativos de las segundas son a lo sumo los del universo completo. Por tanto, con $A=|\mathcal L|2^{-\binom k2}$, la penalización central dividida por A es a lo sumo
$$
          A_k n^{-3+o(1)}+n^{-1+o(1)}=o(1).
$$
La ligera dividida por A es a lo sumo $\mu(A_k n^{-2+o(1)}+n^{-1+o(1)})=o(1)$. Aquí los exponentes principales de las dos penalizaciones son $\theta-1$ y $-\delta/8$. En la cota superior de $P_{xy}$ sólo hay que restar las parejas de cliques de la lista que contienen ambas aristas, todas presentes en el término central. Las parejas con una arista fijada bastan para $P_x$, y asignar a cada clique una de sus aristas permite aplicar la misma cota al total. Si se conservaran parejas con miembros ajenos a la lista, el presupuesto inicial no tendría esta justificación.

Las cotas de Stirling utilizadas son correctas. Sustituir $k=2\log_2 n-2\log_2\log_2 n+2\log_2 e-3-\theta$ en el paréntesis de la sección 1 da $1+\theta/2+o(1)$, y con $q=k+1$ da $1/2+\theta/2+o(1)$. Los extremos de las funciones convexas para las intersecciones dan efectivamente los costes de 3 y 2 vértices comunes y de una sustitución empleados arriba.

Con $\delta$ fijo, $A\ge n^{2+\theta-\delta/8+o(1)}$. La apertura cuesta a lo sumo $2/\mu+\lambda R_0$, con $\lambda R_0\le n^{2+\theta-\delta/2+o(1)}$. La pérdida acumulada por turnos combinados es $O(n^2)$ y por reservas es a lo sumo $4 n^{2+\theta-\delta/4}$. Las tres pérdidas son $o(A)$, con margen al menos $\delta/8$ en exponente en el último caso. Usar el punto de parada $A/2$ mantiene (7) porque allí sólo se necesita $Z\ge0$, y no cambia las restricciones de peligro rojas. Si hubiera primera caída en un trámite de reservas, R ya estaba acotado antes de ese trámite y se conserva durante él. No hay una suposición de que la última arista azul mantenga el potencial por maximización. Se elimina para la cuenta con pérdida a lo sumo $2/\mu$.

Cuando no quedan aristas libres en el cálculo azul, los pesos de cliques son ceros y unos. También los de las uniones. El valor de la suma central cuenta todas las parejas que se quieren romper. Basta elegir un miembro por cada pareja y quitar la unión de las elecciones, cuyo tamaño no excede el número de parejas. Así sobreviven al menos P cliques azules efectivas. Tres vértices comunes implican tres aristas comunes. En particular el umbral de dos aristas en la penalización basta.

## Dependencias rojas y ventanas variables

La identidad combinada de movimientos respeta los signos de los dos potenciales incluso para los términos que contienen ambas aristas. Los testigos de cliques que llegaron a ser peligrosas siguen completados en rojo grande de manera permanente, pues las D omisiones se fijan en el momento de peligro. El número de parejas nuevas por clase gemela no supera cinco porque, tras la primera asignación, excluir uno de los cuatro extremos posibles de la pareja en la unión de $q+1$ vértices determina la clique. La configuración 3 limita a menos de r las clases ajenas que tocan una clique peligrosa. Así se reservan a lo sumo $10r$ aristas en conflicto, y con $D=20r$ siguen quedando dos libres. Esta parte se verifica en el momento de la decisión, no después de bloquear la clique.

En la variante de ventanas se pueden escoger las $t=\lceil j/10\rceil$ clases porque cada clase aporta a lo sumo diez aristas reservadas. Fuera de la central, una arista repetida b veces entre hojas cuesta $b-1\le\binom b2$. Las parejas que comparten arista son menos de $rt/2$ y cada intersección entre dos de esas hojas tiene a lo sumo tres aristas. El factor $2^{3rt/2}$ es suficiente. La suma del tipo 3 mantiene el factor $(2iq^2/n)^l$ y el cociente de términos es a lo sumo $(2rq^2/n)2^{3r}<1/2$ para n grande. Los términos con $l\le3r$ no necesitan el máximo global de $2^{\binom l2}$. Con $x=\log n,\ y=\log\log n$ la elección $\delta=C\sqrt{y/x}$ hace $ry/(\delta x)=O(C^{-2})$ y $y^2/(\delta x)=o(1)$. La constante C puede absorber las pérdidas por clique antes de elevarlas a la potencia t, incluso cuando t crece. El presupuesto $R_0\le n^{-3\delta/4}$ da ahora $\lambda R_0\le n^{2+\theta-\delta/4}$, todavía $o(A)$ porque el error de Stirling es $n^{o(\delta)}$. Esto verifica la conclusión para listas de densidad $n^{-\delta/8}$ también con esa ventana variable.

El patrón de reservas al final es suficiente incluso si Bob debe iniciar una pareja sin que Alice la haya abierto. Cada pareja que inicia Bob ya contiene azul. Alice no puede abrir dos parejas intactas antes de recibir la contestación a la primera. Una clique roja final sólo podría haber evitado el peligro con más de D aristas reservadas, caso recogido por la configuración 4. No encontré un uso de cliques externas a la lista azul en la parte roja.

## Presupuesto más fuerte por los testigos individuales

Esta es una propuesta del revisor. Escribir $R=R_{\rm conf}+n^{-2}R_{\rm ind}$, con $R_{\rm ind}$ la suma sin coeficiente de los testigos individuales. Sea B la cantidad de parejas reservadas hasta el momento. Por cada pareja hay una clique peligrosa diferente que recibió esa pareja en su trámite. Tiene ya un testigo individual completamente rojo en el tablero grande. En cualquier instante posterior
$$
                          B\le R_{\rm ind}.
$$
Esto vale también durante un trámite parcial de varias asignaciones.

Mantener la regla de maximización de $P_x+\lambda R_x$ y usar $\lambda=8n^2/\mu$. No es preciso mantener $Z=P-\lambda R$ por encima de una barrera positiva. En cada instante inmediatamente posterior a una jugada roja grande y durante sus trámites se tiene
$$
 Z\ \ge\ Z_0-2/\mu-\lambda R_0-O(n^2)-4B/\mu.
$$
Es la suma de la apertura, la identidad combinada y el coste por pareja, sin hipótesis sobre el tamaño de B. Por ello
$$
 P-\lambda R_{\rm conf}
       =Z+\lambda n^{-2}R_{\rm ind}
       \ \ge\ Z_0-2/\mu-\lambda R_0-O(n^2).
$$
Si el último lado es positivo, $R_{\rm conf}\le P/\lambda\le 2\binom n2/(\mu\lambda)<1/8$. Esto excluye las cuatro configuraciones y permite seguir asignando las reservas. No se usa ningún tope para B al justificar que el trámite siguiente es posible. Entre dos de esos instantes la jugada grande azul no aumenta $R_{\rm conf}$. Para el final sin respuesta grande se vuelve a usar la eliminación azul virtual de coste a lo sumo $2/\mu$.

Con $\delta$ fijo y cualquier $0<b<\delta$, pedir sólo $|\mathcal L|\ge n^{-b}\binom nk$. Elegir $0<\epsilon<\delta-b$ fijo y $\mu=n^{-\theta-\epsilon}$. Entonces $\lambda R_0\le n^{2+\theta+\epsilon-\delta+o(1)}=o(A)$, $n^2=o(A)$ y todos los argumentos de penalización inicial siguen funcionando. El resultado se conserva con esta lista más pequeña. Con la ventana variable, manteniendo $\epsilon=\delta/8$ y el nuevo $\lambda$, se tiene $\lambda R_0\le8n^{2+\theta-5\delta/8}$ y basta pedir densidad $n^{-\delta/2}$. Esta mejora del presupuesto es independiente del cálculo siguiente sobre cuántas cliques evitan aristas.

## Exclusiones y umbral de densidad

Con $\delta$ fijo, el argumento de retirar vértices de alto grado excluido pierde $O(\sqrt\rho n)$ vértices y como máximo $O(\sqrt\rho n)$ vecinos más durante la elección sucesiva de k vértices. La fracción inferior es por tanto $n^{-O(\sqrt\rho+k/n)}$, suficiente cuando $\rho=o(1)$. La partición equilibrada en $k-1$ partes sí elimina todas las cliques posibles. Esta construcción prueba la optimalidad del orden para la existencia de una clique permitida. No identifica la constante del juego.

Si $\delta$ tiende a cero, una fracción sólo descrita como $n^{-o(1)}$ no garantiza $n^{-\delta/8}$. La siguiente cuenta elemental de tipo Moon–Moser trata esa situación y da una garantía cuantitativa más fuerte. Todos sus logaritmos son naturales. Supónganse a lo sumo $\rho n^2/\log n$ aristas excluidas. Poner $d=1+2e_{\rm exc}/n$ y escribir $c_i$ para el número de cliques de i vértices en el grafo permitido. Dada una clique S, sea $N(S)$ la cantidad de sus vecinos comunes. Para $i\ge2$ y una i-clique K,
$$
             \sum_{v\in K}N(K\setminus\{v\})\le n+(i-1)N(K).
$$
Un vértice vecino de toda K aporta i y uno que no lo sea aporta a lo sumo uno. Sumando y aplicando Cauchy se obtiene
$$
       i^2 c_i^2/c_{i-1}\le\sum_{|S|=i-1,\ S\text{ clique}}N(S)^2
                     \le n c_i+(i-1)(i+1)c_{i+1}.
$$
Por inducción $f_i=(i+1)c_{i+1}/c_i\ge n-i d$, pues $f_1=n-d$ y $f_i\ge(i f_{i-1}-n)/(i-1)$. Si $(k-1)d<n$, queda garantizada la positividad en los pasos necesarios y resulta
$$
      \frac{c_k}{\binom nk}\ \ge\ \prod_{i=1}^{k-1}(1-i d/n).
$$

Si $\rho\le\delta/100$ y $\delta$ es fija o la de [ventanas](778/ventanas.md), para n grande $k\le3\log n$ y $(k-1)d/n\le1/20$. Usar $-\log(1-x)\le20x/19$ en esa franja muestra que el logaritmo de la fracción es al menos
$$
       -\frac{20}{19}\frac{k(k-1)d}{2n}
                 \ge -(9/95+o(1))\delta\log n .
$$
Como $9/95<1/8$, la lista de todas las cliques que evitan esas aristas sirve incluso con el umbral original.

Para precisar la constante límite del requisito de densidad original, sea $\delta\to0$ con $\delta\log n\to\infty$ y $\rho=C\delta$ para C fijo positivo. La misma cuenta de producto da como límite inferior para el logaritmo de la fracción permitida
$$
              -(4/(\log 2)^2+o(1))\rho\log n .
$$
Para igualarlo tomar $s=\lceil(\log n)/(2\rho)\rceil$ partes equilibradas y excluir todas las aristas interiores a ellas. Se usan a lo sumo $n^2/(2s)\le\rho n^2/\log n$ aristas, pues los tamaños redondeados añaden a la suma de cuadrados a lo sumo s y se resta n al contar aristas ordenadas. La fracción de cliques permitidas queda acotada por
$$
              \frac{(s)_k}{s^k}\frac{n^k}{(n)_k}(1+s/n)^k ,
$$
con $(s)_k=s(s-1)\cdots(s-k+1)$. Los dos últimos factores cuestan $o(1)$ en logaritmo ya que $s=O((\log n)^2)$. El primero tiene logaritmo $-(1+o(1))k(k-1)/(2s)$, que alcanza la cota precedente en el término principal. Así, para la garantía de densidad $n^{-\delta/8}$, el valor crítico de $\rho/\delta$ en primer orden es $(\log 2)^2/32$. Para valores fijos menores basta la lista, y para mayores hay patrones que no alcanzan esa densidad. Esto último no impide que una estrategia más fuerte permita listas menores.

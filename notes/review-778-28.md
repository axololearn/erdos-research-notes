# Revisión 28 de Erdős 778

29 de diciembre de 2026 UTC. Examen de [parada](778/parada.md) y [su interpolación](778/interpolacion.md). No encuentro un fallo invalidante. Examiné las dependencias sobre los potenciales de precio, bilateral, tuplas, promoción, exposición y reloj. Tomé como base el protocolo de reservas y la suma de descripciones de cascada, sin rehacer la enumeración de árboles.

## Frontera y costes

La masa disponible al comienzo es $\asymp e^{-A} A_s s2^k/n$, pues se escogen $s-1$ vértices en el núcleo. Permite fijar C al final. Al comienzo de un aumento se registran las libres antes de la azul y sólo de ahí sale la desigualdad estricta de (2). La suma geométrica infinita de $e^{-t_i/2}$ vale $(1-(1+g)^{-1/2})^{-1}\sim2/g$. Se obtiene $O(1/(Dx))$ sin acumular un factor $\log x$. Del mismo modo $j\le (2\log x)/\log(1+g)+1<3\log x/g$.

La recarga de $\mu_3$ coincide con la de T y por ello el error de repetición de base en el muestreo de ternas es $O(x^{1/2}/(Kx))$. La de un vértice adicional es menor por el $x^{-50}$ de la penalización de parejas. Para las n-tuplas, el recorte cobra todos los índices juntos porque cada penalización nueva contiene n bases distintas. El coste de inicializarlas se controla por $O(n(\log x)^2/x)$ en el logaritmo de su número de índices y conjuntos, frente a un ahorro $\Omega(n x^{-3\gamma})$. El cociente $S/T=1+O(\log x/x)$ basta para pasar de $p_j'T$ al límite inferior $e^{-Y_j}S/5$ incluso en interpolación.

El saldo de promoción es exacto y da la cota superior $1+O(x^{-4})$ para $V/T$. Al compararla con la inferior usando j se llega a $\delta M'\le 3j+O(Nx^{-3})$ antes de dividir por $\delta$. Al sumar el coste de los vecinos prohibidos se obtiene $1+j+M'+2J$ y el término principal está acotado por $(1+3/\delta)(1+o(1))t n^2/s^2$. El lado permitido es $(1+o(1))A\gamma(1+t)n^2/(3s^2)$, con margen incluso si $t=0$. La parte restante $O(Nx^{-3}/\delta)+2J+1$ es despreciable. Usar centros con a lo sumo $Y_jn/s$ vecinos admite el piso de ese parámetro.

## Distorsión y cierre

Para la sección 4 rehice la división por la densidad $\Delta$ de F. El balance de reservas y jugadas fuera de B es $O(N(\log x)^2/x^2)$ en el régimen más general. El cambio de escala de $r$ a $r/\alpha$ contribuye también $O(\log x/x)$ en error relativo. La discrepancia ponderada de bilateral (3) conserva el coeficiente $O(1/x)$ en la media normalizada o su cuadrado, pues los descuentos usan (2) de parada y $|I-I_0|\le O(hn/x)$. Por tanto $\bar t=(1+o(1))\Delta$ y en particular $\bar t\le2\Delta$.

En bilateral (5) la diagonal se acota por $4(\bar t+o(\Delta))/k$ usando $t_u\le4$. En (6) la diagonal se acota por $(\bar t+o(\Delta))/(k\Delta)$, al usar la masa de pares de F y $w_u\le1/\Delta$. Cauchy multiplica la raíz del coste en (6) por $O(\sqrt\Delta)$ con constante absoluta. Tras dividir por $\Delta$ estos dos costes son $O((k\Delta)^{-1/2})$ con constante independiente de D y K. Los términos restantes cuestan a lo sumo una constante por
$$
 x^{-1/16}+\sqrt{\xi}/\Delta+x^{-1/2}+(\log x)^2/x,
$$
y $\sqrt{\xi}/\Delta\le D^{-1}\sqrt{\log x/x}$. Con el presupuesto de precios no se necesita la aproximación más fuerte $o(x^{-3})$ para el saldo sin I.

Para un aumento i la magnitud del argumento del logaritmo menos uno es a lo sumo $g+a/M=o(1)$. La contribución integrada de los tardíos usa
$$
 \sum_{t_i\ge t/4}g e^{-t_i/4}\le
 g e^{-t/16}/(1-(1+g)^{-1/4})\le5e^{-t/16}
$$
para n grande. Esto da (5) con un primer coeficiente absoluto. Los tempranos sólo precisan la cota unilateral y su suma es a lo sumo $t/4+\log(1+g)$. El umbral de Markov para la suma tardía supera $1/2$, también si hay un único aumento. Como $3\gamma<1/16$ el error restante es $o(e^{-Y_j})$ uniformemente. La ley de las bases es la final en todos estos cálculos. No se usa independencia respecto al historial.

En el cierre, la suma simple es al menos una constante por $AK n^2 x^{-1} e^{(3/4-\gamma)t}$. Al dividir por el presupuesto de jugadas libres se gana un factor proporcional a $AK e^{(1/4-\gamma)t}/(D+A)$, mínimo en cero. Las cuatro estimaciones de reloj §7 toleran la pérdida $e^{(1/4+\gamma)t}\le x^{3(1/4+\gamma)}$. Para una misma base se usa que el coeficiente efectivo de una copia es a lo sumo uno. Para intersección de cuatro vértices o más en un mismo centro el factor $T/T_0$ cuesta a lo sumo $x^3$ frente al ahorro $x^{-50}$. Las cargas simples en exposición siguen siendo polilogarítmicas por $\mu_2=O(n x^{O(1)})$, $2^{-k}=O(x^2/n^2)$. El pago inicial $n^{1.60+o(1)}$ es despreciable. A diferencia del cierre original de exposición, el pago por ciclos puede ser una fracción fija de la masa. El margen cuatro que se exige ahora basta.

## Uniformidad

Por ejemplo $c=10^{-9}$ y $\log X_0\ge10^9$ satisfacen $A>100/(\gamma\delta)$ y $b_0\ge1$. Se puede aumentar más $X_0$ tras elegir D y K porque $A\ge1$ y $A/(D+A)\ge1/(D+1)$. El tamaño de la excepción de cada clique en la defensa sólo consume $\exp(\delta d)\le\exp(0.001s)$ por miembro. Los errores de los cocientes de binomiales son $O((\log x)^2/x)$ en los logaritmos y la masa inicial contiene el factor $X e^{-A}=\sqrt X$. Se conservan los márgenes de tiempo y de recorte. Una clique superior requiere más de $\lfloor c s\log X\rfloor$ aristas de E y por integridad más de $c s\log X$. El resultado garantiza un corte fijado antes de la partida, tal como se enuncia.

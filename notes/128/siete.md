# Siete clases y dos posibles clases de relleno

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se emplean los teoremas citados como resultados externos.

**Proposición.** Sea G simple regular sin triángulos sobre n vértices, de grado $dn$. Suponer que hay siete clases equinumerosas indexadas por residuos módulo siete tales que cada vértice ve una proporción $E,C,B,A$ de cada clase situada respectivamente a distancia cíclica $0,1,2,3$ de la suya. Sea L el autovalor de la adyacencia normalizada por n en el carácter de frecuencia uno de estas clases.

* Si $d+L\le .14$ y $d\le .2176$, hay una mitad fraccionaria de coste a lo sumo $n^2/50$. La condición espectral es automática si L es mínimo, por [Cai y colaboradores](https://arxiv.org/pdf/2610.14503#page=2).
* Para grafos de Cayley sin triángulos sobre el grupo aditivo de $\mathbb F_7^m$ se obtiene la misma conclusión si $d\le .2323$, sin exigir más condiciones.

Ambas cotas dan el objetivo para la mitad entera inferior, también en ampliaciones uniformes, por el redondeo de [cinco](cinco.md). No cubren todas las densidades posibles.

## 1. Restricciones y prueba de una mitad

Poner
$$
 D=7d=E+2(C+B+A),\qquad
 S=2E+3.24697C+1.55495B+.19806A\le7(d+L)\le.98.
$$
En efecto los tres coeficientes no enteros se redondearon hacia abajo en $2+2\cos(2\pi j/7)$ para $j=1,2,3$. Los tres valores de $2\cos$ son las raíces en orden decreciente de $x^3+x^2-2x-1$, por la suma de raíces de la unidad. Los signos en $1.24697,2$ son $-,+$, en $-.44505,0$ son $+,-$ y en $-1.80194,-1$ son $-,+$.

Medir las aristas en unidades de $(n/7)^2$. Tomar enteras las clases $0,1,2$, con coste $3E/2+2C+B$. Falta la mitad de una clase. Cada vértice de las clases 3 o 6 tiene hacia la parte tomada exactamente $(A+B+C)n/7$ aristas. Si $2B\ge1/2$, $A+C\ge1/2$ o $A+E\ge1/2$, se puede completar la masa dentro de un independiente en su unión tomando vecinos de un punto en la clase 1, 0 o 3, respectivamente. En otro caso se coloca peso 1/2 en toda la clase 3, pagando $E/8$ por su interior. Así el coste multiplicado por ocho es a lo sumo
$$
 F=12E+20C+12B+4A
$$
en el primer caso y $F+E$ en el segundo. La meta es $7.84=8\cdot49/50$.

## 2. Certificados lineales

Si $2B<1/2$, $A+C<1/2$ y $A+E<1/2$,
$$
 F+E\le5.744S+1.35(A+C)+1.513(A+E)+3.069B<7.84.
$$
Basta comparar coeficientes y poner los máximos en la derecha. En los demás casos utilizamos
$$
 F\le 5.26048 S+1.47906D+.8621B.
$$
Para $d\le .2176$ y $B\le1/2$ la derecha es a lo sumo $7.839224592$. Para $d\le .2323$ y $B\le2/7$ es menor que $7.807$.

Si $B>1/2$, tanto E como A se anulan. En efecto dos vértices adyacentes de la clase 0 tendrían vecino común en la clase 2, y dos adyacentes de las clases 0 y 4 también. En ese caso $F\le 7.72 S<7.84$. Queda probada la primera afirmación.

## 3. Las fibras en característica siete

Salvo el grafo vacío, un carácter mínimo de Cayley es no trivial por traza nula. Su forma lineal da las siete clases con L mínimo. Como en [cinco](cinco.md), el conjunto de conexión es libre de sumas. Sean $T_j$ sus fibras, identificadas con el núcleo H tras elegir un vector que se proyecta en 1 y restar j veces dicho vector. En particular $|T_2|=B|H|$.

Sólo falta $B>2/7$. Suponer $F>7.84$. Por coeficientes tenemos
$$
 F\le 5.44737 S+1.15629 D+.60853(A+2B).
$$
Por tanto $A+2B>50/49$, pues de otro modo el miembro derecho no supera $7.83962$. Además si $A=0$, ya se vio que $B>1/2$ es imposible en un fallo, así que $A>0$. La suma $T_2+T_2$ evita $T_4$ de densidad A, luego su estabilizador K es propio. Por [Kneser](https://arxiv.org/pdf/2604.02894#page=3)
$$
 (1-A)|H|\ge |T_2+T_2|\ge 2|T_2|-|K|,
$$
luego $|K|>|H|/49$ y el índice es siete. La imagen de $T_2$ en este cociente tiene exactamente tres puntos. Tiene al menos tres por la cota de B y con cuatro abarcaría todo el cociente al sumar el conjunto consigo mismo. Así $B\le3/7$.

La desigualdad
$$
 F\le6.16 S+2.78 A+2.43 B
$$
fuerza $A>3/14$ y $A+B>4/7$ por sustitución. Luego la imagen de $T_4$ ocupa al menos dos clases. La suma de los tres puntos consigo mismos ocupa a lo sumo cinco porque $T_2+T_2$ es unión de clases completas. Hay una colisión entre las seis sumas de pares no ordenados con repetición. Al ser siete impar sólo puede ser un doble igual a la suma de los otros dos puntos. Tras trasladar el vector que se proyecta en 1 por un elemento de H y elegir escala en $H/K$, la imagen de $T_2$ es $\{-1,0,1\}$. Las de $T_4$ y $T_3=-T_4$ son entonces $\{-3,3\}$, y $A\le2/7$.

En cada clase ocupada las densidades de $T_2,T_3$ son al menos $7B-2,7A-1$, respectivamente. Suman más de uno y la segunda supera 1/2. Por intersección de trasladados, $T_3-T_2$ contiene todas las clases $\pm2,\pm3$ y $-T_3-T_3$ las de índices $0,\pm1$. Ambos conjuntos evitan $T_1$ por la condición de suma y simetría de la conexión. Luego $C=0$. Pero ahora
$$
 F\le 6 S+2.812 A+2.671 B
 \le 5.88+2.812\cdot 2/7+2.671\cdot 3/7 <7.83.
$$
La contradicción concluye. En la mejora se usó también la observación independiente de la revisión sobre el paso a la progresión aritmética.

Para la [mejora numérica a .23251](../review-128-siete.md) del revisor se separa también el índice 49 y se utilizan los tamaños enteros de las imágenes. La comprobación en [Lean](lean.md) sólo llega a las desigualdades de la versión .2323.

# Un máximo de orden raíz por logaritmo, con la misma cola simultánea

29 de diciembre de 2026 UTC. Candidata de IA para [Erdős 153](https://erdosproblemaday.com/problem/153). Variante de [máximo](maximo.md) en la escala crítica $T=\lfloor n^{3/2}\rfloor$. Se usan sólo tres familias para cubrir el interior, además de una de relleno. A cambio de descartar algunas marcas del núcleo ahora se puede alcanzar el corte crítico y utilizar sus sumas **mixtas**. Las constantes implícitas son absolutas salvo indicación contraria.

**Proposición.** Para todo n suficientemente grande hay un Sidon A de exactamente n enteros y diámetro de orden $n^2$ tal que, para los huecos consecutivos g entre sus sumas incluidas las dobles y $N_A(h)=\#\{g:g\ge h\}$ contados con multiplicidad,
$$
 \begin{aligned}
      \max g&\ll\sqrt n\log n,\\
      N_A(h)&\ll n^2/h^2 &&(h\ge1),\\
      N_A(h)&\gg n^2/h^2 &&(1\le h\le \sqrt n).
 \end{aligned}                                                      \tag{1}
$$
En particular se puede limitar el máximo casi a la raíz del cardinal manteniendo la cota para todos los umbrales. En esta construcción el segundo momento ordenado por huecos sigue siendo comparable a $\log n$. Para cada r fijo mayor que dos, el momento r normalizado está entre constantes dependientes de r por $n^{(r-2)/2}$ y $(\sqrt n\log n)^{r-2}$, por integración de (1). No se determina el mejor exponente para el máximo ni se contesta si el segundo momento debe divergir.

## 1. Datos y elección en dos etapas

Usar siempre los [paquetes](paquetes.md) con probabilidad inicial $p_i=c i^{-2/3}$ sobre cada etiqueta a partir del sitio 1 y $p_0=1$. E y F son las dos sucesiones tras borrar los conflictos internos, y $E',F'$ sus cortes a T. La constante c se podrá elegir bastante pequeña. Hay que distinguir el muestreo inicial del apartado 2 de esa nota y los cortes finales.

Tomar el [núcleo del §2 de máximo](maximo.md#2-el-núcleo) con **r igual a dos**, prescindiendo de los parámetros $\delta,\eta,H_0$ y de la exigencia sobre r para la segunda parte de (4) de esa nota. Así
$$
           m=\left\lfloor (n-\lceil n^{2/3}\rceil)/3\right\rfloor,\qquad
           C_2 m<p<2C_2m,\quad W=2pmL .
$$
En cada fila de marcas $0\le i<m$ hay cuatro sitios
$$
 z_{ij}=L(2pi+[Q_j(i)]_p+p\epsilon_{ij})+\sigma_j+K(i\bmod 2),
                 \qquad 0\le j\le3 ,
$$
con la última familia destinada al relleno. Fijar los coeficientes de las cuadráticas de modo que se cumplan (2) de máximo y $Z_h=O(J)$ en todas las escalas diádicas, como en su §3.1. Esto se apoya en [Davis, §§2–5, en especial ecuación (9)](https://itsdavis.com/solved-conjectures/results/erdos-153-sidon-gaps/gap-tail/). Las condiciones se refieren sólo a los coeficientes. Elegir después los bits de manera independiente y uniforme, con independencia de los paquetes. Para **cada** elección de los bits el núcleo completo $\mathcal H$ es Sidon, de tamaño $4m$, con
$$
       |\mathcal H\cap I|\le C(1+u/n) \quad
                 \text{para intervalos I de longitud u}.                 \tag{2}
$$
Si $I\subset[0,W]$ y $u\gg n$ con $u/n\to\infty$, hay también $\gg u/n$ marcas de las tres primeras familias en I, pues cada fila de ancho $2pL$ aporta tres. Denotar esas familias en conjunto por $\mathcal H_0$.

## 2. Qué descartar del núcleo

Para cada $z\in\mathcal H$ considerar los siguientes conflictos con otro $z'\in\mathcal H$, $z'\ne z$.

* Una distancia $s=|z-z'|$ igual a una diferencia positiva de dos sitios con la misma etiqueta de paquete.
* Una distancia reflejada $s=W-|z-z'|$ igual a la suma de un sitio de cada etiqueta.

Se usan sitios en $[0,T]$ de la **muestra inicial**, con todas sus posibles repeticiones de diferencias o sumas. Más tarde sólo van a interesar los cortes $E',F'$. Para cualquiera de los dos tipos, dentro de cada franja de valores de s de ancho n hay $O(1)$ vecinos potenciales $z'$ por (2). Los valores $s<n$ cuestan por tanto $O(1)$ vecinos por vértice y se dejan para la coloración. Trabajar para los demás con tres grafos auxiliares de sitios, dos dentro de las etiquetas para las diferencias y uno bipartito para las sumas. Una arista posible es una pareja de sitios que da alguna distancia solicitada $s\ge n$. Se la cuenta sólo si ambos sitios fueron elegidos.

**Conflictos con un sitio por debajo de n.** Con probabilidad $1-o(1)$ el número de esos conflictos por vértice está acotado simultáneamente, contando como máximo un conflicto por pareja de sitios y vértice. Para cada z fijo y cada grafo, su esperanza se acota por
$$
           O\left(n^{1/3}\sum_{j=1}^{\lceil 2T/n\rceil}(jn)^{-2/3}
                     +n^{-1/3}\right)=O(n^{-1/6}).              \tag{3}
$$
En efecto para una diferencia $s\in[jn,(j+1)n)$ y un extremo $i<n$ el otro vale $i+s\ge jn$, y $\sum_{i<n}p_i=O(n^{1/3})$. Para la suma se usa $s-i\ge jn/2$ si $j\ge2$. Con $j=1$ se aplica $\sum_{i=0}^s p_i p_{s-i}=O(s^{-1/3})$ por las dos mitades. Para una estrella con centro fijo hay $O(1)$ posibles hojas de valor menor que n, y la suma de las probabilidades de las demás hojas es $O(T^{1/3}/n)=O(n^{-1/2})$ por la separación en franjas. La misma observación vale para el grafo completo de cada z. Por independencia, la probabilidad de b aristas disjuntas del tipo de (3) es $O_b(n^{-b/6})$ y la de b hojas elegidas de valor al menos n con centro fijado es $O_b(n^{-b/2})$. Por unión sobre los $O(n)$ vértices y los $O(T)$ centros, con b fijo suficientemente grande, con probabilidad $1-o(1)$ simultáneamente

1. todos los grafos de cada z tienen grado máximo acotado por una constante $b_0$,
2. las aristas del tipo de (3) tienen número acotado por vértice z, porque los extremos de un emparejamiento maximal cubren todas esas aristas.

Estos conflictos se dejan también para la coloración.

**Conflictos restantes.** Para z, sea $D_z$ el número total de aristas de sus tres grafos con ambos sitios de valor al menos n y $s\ge n$. Un par de sitios de esos grafos determina a lo sumo una arista del núcleo entero por la propiedad de Sidon, también para la distancia reflejada. Descartar z cuando
$$
                              D_z\ge D_* ,                       \tag{4}
$$
donde $D_*$ será una constante grande. Esta decisión mira exclusivamente la muestra inicial y el núcleo. El siguiente lema vale uniformemente condicionado sobre cualquier núcleo de la forma indicada.

**Lema de listas.** Fijados $0<\rho<1$ y $B>0$, tomando $D_*$ suficientemente grande, para cualquier lista prefijada U de $1\le u\le(\log n)^2$ vértices distintos,
$$
   \mathbb P\big(\#\{z\in U:D_z\ge D_*/16\}\ge \rho u\big)
                            \le e^{-Bu}+n^{-100}.                \tag{5}
$$
La constante se puede elegir uniformemente para $0<c\le1/2$.

**Prueba.** Formar la unión de los grafos de sitios de la lista, con las tres clases de aristas restantes. La suma de las probabilidades de sus aristas es $O(u)$, por (5) de [máximo](maximo.md#4-el-grafo-de-conflictos) con $T=n^{3/2}$ salvo parte entera, y por su §5 para las sumas. Es la cuenta de $O(1)$ valores s por franja y probabilidad total $O(s^{-1/3})$ de las parejas de cada valor, antes de unir las listas. Para cualquier sitio, la suma de las probabilidades de sus hojas vecinas es $O(u n^{-1/2})$, puesto que las hojas son de valor al menos n. Por la cuenta de estrellas y unión sobre $O(T)$ centros, salvo probabilidad $n^{-100}$ el grado de este grafo inducido por los sitios elegidos es menor que un entero absoluto b grande. Si falla la cota de fracción en (5), las aristas presentes son al menos $\rho u D_*/32$, pues se cuentan como máximo dos veces. Hay por tanto un emparejamiento de al menos
$$
                       v=\lceil \rho u D_*/(64b)\rceil
$$
aristas. Sin condicionar en el grado, la probabilidad de tal emparejamiento se acota por $(C u)^v/v!$, multiplicando probabilidades de aristas disjuntas y descontando las ordenaciones. Por $v!\ge(v/e)^v$ basta elegir $D_*$ suficientemente grande. Esto prueba (5).

En adelante se fija $\rho$ suficientemente pequeña, en particular menor que $1/20$, y B suficientemente grande. Las estimaciones siguientes precisarán sólo condiciones absolutas sobre ellos. Al dividir cada una de las cuatro familias en listas de longitud del orden de $(\log n)^2$ y aplicar (5), con probabilidad $1-o(1)$ se conserva más de $(1-\rho)4m$ marcas en el núcleo completo. A la vez siguen quedando a lo sumo $3m$ marcas de las tres primeras familias. Luego, como $|E'|+|F'|=O(\sqrt n)$ con probabilidad tendente a uno, podemos tomar **todas** las marcas no descartadas de las primeras tres familias y completar con una parte de la cuarta hasta tener $n-|E'|-|F'|$ marcas. Sea H ese núcleo final. No se usarán las decisiones de relleno para las cotas de cobertura.

## 3. Cobertura mixta para el máximo

Poner $h_*=\lceil A_0\sqrt n\log n\rceil$, donde $A_0$ se tomará suficientemente grande al final. De momento se trabaja antes de las etiquetas finales. Probaremos que con probabilidad $1-o(1)$ cada ventana de $h_*$ enteros dentro de $[T,W]$ contiene una posición de $H+E'$, y cada una dentro de $[W,2W-T]$ una de $H+(W-F')$. Basta la primera demostración. Para la segunda se refleja por $2W$ y se aplica el mismo argumento al núcleo $W-\mathcal H$ y a F. La reflexión conserva los conflictos y las cuentas por franjas.

Fijar los bits y una ventana que empieza en y. Representarla mediante una marca z de las tres primeras familias en
$$
                     [y-T/2,y-T/3].
$$
Por la cuenta de filas hay $\gg T/n$ marcas ahí. Elegir un subconjunto de $\asymp T/n$ de ellas con separación mayor que $h_*$, posible por (2) pues $h_*=o(n)$. Para cada z elegida hay $h_*$ posiciones de x de la primera etiqueta tales que $x+z$ cae en la ventana. Son disjuntas al variar z. Sea S su unión, y denotar por $z(x)$ la marca correspondiente. Se tiene
$$
 S\subset[T/4,3T/4],\qquad |S|\asymp h_*T/n,\qquad
 \mu=\sum_{x\in S}p_x\asymp c A_0\log n.                     \tag{6}
$$
Las constantes no dependen de c ni de $A_0$. Por Chernoff, salvo probabilidad $e^{-\Omega(\mu)}$, al menos $\mu/2$ sitios de S son elegidos.

### 3.1. Certificados azules

Requerimos dos condiciones adicionales de la muestra inicial para todas las ventanas, condicionados siempre sobre los bits.

* Para cada lista de z elegidas como arriba, la fracción con $D_z\ge D_*/16$ es menor que $\rho$. Se divide la lista en trozos de tamaño entre $(\log n)^2/3$ y $(\log n)^2$, se usa (5) y se toma unión sobre $O(n^2)$ ventanas y sus trozos.
* En $[0,T]$ hay a lo sumo $C c\sqrt n$ sitios elegidos entre ambas etiquetas. Para cada S, enteros no nulos $\alpha,\beta$ de módulo a lo sumo cuatro y entero $|w|\le 8T$, la cantidad de sitios elegidos de cualquier etiqueta en $[T/12,T]$ cuyo valor u verifica
$$
                    \alpha x+\beta u=w
                    \quad\text{para algún }x\in S
$$
es $O(c T^{-2/3}|S|)$. En efecto hay a lo sumo $2|S|$ sitios posibles por inyectividad en x, cada uno de probabilidad $\ll cT^{-2/3}$. La cota tiene fallo $e^{-\Omega(c A_0\log n)}$ por Chernoff con una constante implícita suficientemente grande. Hay un número polinómico de pruebas. El recuento total inicial usa también Chernoff.

Ambas condiciones valen con probabilidad $1-o(1)$ para $A_0$ grande según c. Se puede exigir simultáneamente la cota $b_0$ del §2. Todas estas condiciones se heredan al restringir la muestra a un color, recalculando los grafos y los $D_z$ con los sitios de ese color.

Si la ventana no recibe ninguna suma requerida, cada sitio x elegido en S fue borrado del paquete o bien su $z(x)$ fue descartado. Colorear de rojo o azul cada sitio positivo elegido, independientemente con probabilidades iguales, y dejar los ceros azules. Para un x borrado del paquete la probabilidad de ser rojo y tener todos los demás sitios de un conflicto que lo borró azules es al menos $1/16$, fijando previamente un conflicto. Para x con $D_{z(x)}\ge D_*$ se pueden ignorar las aristas de los grafos de $z(x)$ incidentes en x. Hay a lo sumo $3b_0$ de ellas. Tomar $D_*\ge 6b_0$. Entre las aristas restantes consideradas en $D_{z(x)}$, al menos $D_{z(x)}/2$, cada una tiene los dos sitios azules con probabilidad $1/4$ incluso condicionado a que x sea rojo. La esperanza del número de tales aristas azules es al menos $D_{z(x)}/8$. El número nunca supera $D_{z(x)}$. Por tanto, con probabilidad al menos $1/32$ se tiene a la vez x rojo y $D^{\rm azul}_{z(x)}\ge D_*/16$.

Cada x elegido en S tiene así probabilidad al menos $1/32$ de ser rojo y estar certificado por azules, por alguna de las dos vías. Por la esperanza y la cota trivial del número de éxitos, con probabilidad al menos $1/64$ hay al menos una fracción $1/64$ de tales sitios entre los elegidos en S. No se afirma independencia de los certificados.

### 3.2. Coste de los certificados

Condicionar ahora sólo sobre la configuración azul, restringiendo a aquellas que satisfacen las condiciones anteriores. Los sitios positivos no azules son rojos independientemente con probabilidad $p_x/(2-p_x)\le p_x$. Contar los x de S susceptibles de certificación.

* Para $D^{\rm azul}_{z(x)}\ge D_*/16$ son a lo sumo $\rho|S|$, pues todos los z de la lista originan el mismo número de sitios.
* Una relación que borre x tiene al menos un sitio u distinto de x de valor al menos $T/12$, pues $x\ge T/4$ y la suma de módulos de los coeficientes restantes es a lo sumo tres. Fijados los coeficientes y hasta dos otros sitios azules, la relación tiene la forma del segundo control en §3.1. Esto da a lo sumo
$$
             O\left((c\sqrt n)^2 c T^{-2/3}|S|\right)
                            = O(c^3 |S|)
$$
sitios x posibles. Se pueden incluir valores que no darían un conflicto válido.

Las probabilidades $p_x$ en S son comparables entre sí con constantes absolutas. El número esperado de sitios rojos certificables es por ello $O((\rho+c^3)\mu)$. Tomando $\rho,c$ suficientemente pequeños su esperanza no supera $\mu/512$. Por Chernoff la probabilidad de llegar a $\mu/128$ es $e^{-\Omega(\mu)}$. La elección de $D_*$ se ajusta a esta $\rho$ en (5). El control anterior de los descartes por listas es uniforme en c. Multiplicando por 64 y añadiendo la probabilidad de que no se alcance $\mu/2$ antes del borrado, se controla para cada ventana la probabilidad conjunta de que falle la cobertura y se cumplan las condiciones exigidas. Se elige $A_0$ para sumar sobre todas las ventanas. Así queda el control mixto incluso después de los dos tipos de borrado.

## 4. La cola del núcleo después de los descartes

Para todo h diádico, $32\le h\le C_* h_*$, con $C_*$ cualquier constante fija, se demostrará el control de ventanas vacías del núcleo en la coordenada B después de descartar por (4). Sólo se requieren las tres primeras familias. Con $J=p/h$ se tiene $J\ge n^{0.49}$ para n suficientemente grande. Seguir las filas de [máximo §3.1](maximo.md#31-hechos-que-se-toman-de-la-construcción-de-tres-familias). Las filas de profundidad $t_s<128J$ o con ambas pendientes en la excepción cuestan $O(J)$ filas y por tanto $O(pJ)$ ventanas de h sitios dentro de bloques individuales. En todas las restantes elegir, **antes de elegir los bits**, una progresión utilizable por fila. Para cada potencia de dos M agrupar las filas restantes con $M\le t_s<2M$. Escribir $q=M/J$, que en este apartado es una razón real.

Cada ventana de h enteros dentro de uno de los dos bloques de una fila de este grupo tiene al menos $q/4$ parejas candidatas de la progresión con el residuo deseado. Dentro de una ventana son disjuntas en etiquetas $(i,j)$. Se fijan las listas antes de revelar los bits.

**Prueba para listas disjuntas.** Para cualquier selección de v parejas candidatas disjuntas en etiquetas, provenientes incluso de diferentes ventanas de un mismo grupo, con $2v\le(\log n)^2$, la probabilidad de que ninguna dé su sitio en su ventana por medio de dos etiquetas conservadas es a lo sumo
$$
                       2e^{-b_1 v}+n^{-100}                     \tag{7}
$$
para cierta constante $b_1>0$. En efecto, primero revelar los bits. Por independencia, con fallo $e^{-\Omega(v)}$ al menos $v/8$ de las v parejas aciertan su sitio. Ahora el núcleo se conoce y la muestra de paquetes es independiente de los bits. Para eliminar todos esos aciertos se deben descartar al menos $v/8$ de las $2v$ marcas de la lista. Se usa (5) con $\rho<1/20$. Esto prueba (7) sin independencia entre los descartes de las parejas.

**Profundidades grandes.** Elegir una constante $C_5$ tan grande que (7) con $v=\lceil C_5\log n\rceil$ sea $O(n^{-10})$. Si $q\ge8C_5\log n$, aplicar esto en cada ventana de cada bloque y sumar sobre las $O(n^2\log n)$ ventanas de todas las longitudes. Salvo un suceso de probabilidad $o(1)$ no falla ninguna ventana de estas profundidades.

**Profundidades intermedias.** Tratar $q_0\le q<8C_5\log n$, donde $q_0$ es una constante suficientemente grande. En cada ventana conservar en su lista exactamente $u=\lfloor q/4\rfloor$ parejas candidatas. Tomar
$$
                    k=\left\lceil C_5\log n/u\right\rceil .
$$
Así $C_5\log n\le ku=O(\log n)$. Sea N el número de ventanas del grupo en los dos bloques de todas sus filas. Se tiene $N\ll Mp$. Si hay filas, cada etiqueta aparece en las listas de a lo sumo $2h$ ventanas por fila, pues la progresión elegida usa esa etiqueta en a lo sumo una pareja, y en cada bloque su residuo puede ser cubierto desde a lo sumo h comienzos. Como cada bloque contiene $p-h+1$ ventanas, cada etiqueta aparece en una fracción $O(1/J)$ de todas las listas del grupo, aun si hay pocas filas disponibles.

Elegir k ventanas independientemente con reemplazo y uniformes entre las N. En caso de que tras los bits y los descartes haya una fracción mayor que $q^{-2}$ de ventanas sin ningún acierto conservado en su lista, con probabilidad al menos $(q^{-2}/2)^k$ se elegirán k de ellas con listas disjuntas en etiquetas. En efecto, en cada paso las ventanas que emplean alguna de las $O(ku)$ etiquetas anteriores forman una fracción
$$
                        O(ku/J)=o(q^{-2}).
$$
A la inversa, para cualquier selección de k listas disjuntas fijada antes de los bits, (7) con $v=ku$ acota la probabilidad de que no haya aciertos conservados en ninguna. Promediar de ambos modos da como cota de la probabilidad del exceso de fracción
$$
                (2q^2)^k(2e^{-b_1ku}+n^{-100}).
$$
Tomar $q_0$ suficientemente grande después de $C_5$ para que $\log(2q^2)/u$ sea a la vez menor que $b_1/2$ y que $1/(10 C_5)$ en este rango. Como $ku\le C_5\log n+u\le3C_5\log n$, la cota es una potencia negativa de n, sumable sobre los $O((\log n)^2)$ grupos y escalas para cada n. El argumento omite los grupos vacíos.

Por tanto cada grupo intermedio cuesta $O(Mp/q^2)=O(pJ/q)$ ventanas vacías. Al duplicar M se duplica q, luego el total por h sigue siendo $O(pJ)$. Para $q<q_0$ basta contar las $O(q_0 J)$ filas de esas profundidades. Concluimos que con probabilidad $1-o(1)$ hay $O(p^2/h)$ ventanas vacías dentro de bloques individuales para todas las longitudes consideradas a la vez. Al usar las dos mitades de una ventana de longitud $2h$, contar los restos extremos de longitud $O(p)$ y pasar de B a z, como en [máximo §3.1](maximo.md#31-hechos-que-se-toman-de-la-construcción-de-tres-familias), da
$$
        V_{[0,2W]}(H+H,h)\ll n^2/h\qquad (1\le h\le C_* h_*).     \tag{8}
$$
Aquí V sigue siendo la suma de $(g-h)_+$ al incorporar ambas fronteras. La transferencia a h real usa monotonía y el umbral acotado se trata trivialmente. No es necesario controlar por el núcleo solo los huecos mayores que este rango.

## 5. Coloración y cierre

Después de los descartes el grafo en H que une los conflictos de los dos tipos con las posiciones de $E',F'$ tiene grado máximo acotado. Para cada z había $O(1)$ vecinos por valores $s<n$, $O(1)$ por las parejas con un sitio menor que n por §2 y a lo sumo $D_*$ parejas restantes. Cada valor s da a lo sumo dos vecinos por tipo. Con una cota entera d para este grado usar $d+1$ colores de 0 a d, $\tau(z)=1+3\,\mathrm{color}(z)$, $P=10(d+1)$, y poner
$$
             A=P E'\ \cup\ \{Pz+\tau(z):z\in H\}
                       \ \cup\ P(W-F').
$$
Las sumas de etiquetas inferiores no alcanzan P y determinan módulo tres la cantidad de marcas de H. Las sumas de dos paquetes son únicas por su separación, la unicidad interna y la disjunción de diferencias. Las de dos marcas del núcleo lo son por construcción. En las mixtas una igualdad no trivial daría dos vecinos del mismo color, pues se han incluido tanto los conflictos de un corte como los de cortes opuestos. Esto da la propiedad de Sidon. Las posiciones extremas son 0 y $D=PW$ y se obtuvo el cardinal n en §2.

La elección simultánea es válida. Los paquetes cumplen con probabilidad tendente a uno los controles de cardinal, coste cuadrático $O(T^{4/3})$ y hueco máximo $O(T^{1/3}\log T)$ hasta T en sus sumas propias. En efecto, en su prueba las constantes de las bandas grandes son fijas. Puede absorberse la contribución de las primeras bandas por las cantidades indicadas al crecer T, casi seguramente. Las pruebas de §§2 y 3 tienen fallo $o(1)$ uniforme condicionado sobre el núcleo, y la del §4 fallo $o(1)$ en la ley conjunta de bits y paquetes. Basta unión de fallos.

El §3 da, entre las fronteras T y $2W-T$, un máximo de huecos $O(h_*)$ para las sumas mixtas en las coordenadas antes de multiplicar por P. En las dos franjas extremas el mismo máximo vale para las sumas de los paquetes y éstas incluyen $W=0+W$ en el conjunto de todas las sumas de paquetes. Al unir los tramos, quitar las fronteras artificiales multiplica el máximo por a lo sumo cuatro. Multiplicar posiciones por P y añadir las etiquetas inferiores altera cada extremo en menos de P frente al reescalado. Resulta $\max g\ll h_*$. Para controlar V basta aplicar (8) en todo el rango $h\le C_* h_*$, ya que incluir las sumas de paquetes sólo puede disminuirlo y las fronteras 0 y $2W$ son sumas efectivas. Las sumas del núcleo con etiquetas están a distancia menor que P de las coordenadas multiplicadas por P, preservando el orden. Toda suma del núcleo está estrictamente debajo de $2W$ y si hubiera una sobre 0 se puede omitir junto a la frontera. Como en [máximo §6](maximo.md#6-paso-a-los-huecos-del-intervalo-completo), para $h\ge4P$ el V final no supera P veces el de (8) en $h/(2P)$. Tomar $C_*$ fijo suficientemente grande para alcanzar el máximo, con los restantes h acotados triviales. Así $N_A(h)\ll n^2/h^2$.

La cota inferior se obtiene como en [máximo §6](maximo.md#6-paso-a-los-huecos-del-intervalo-completo). En detalle, si $1\le h\le \sqrt n$ y $x=\gamma n^2/h$ para $\gamma>0$ pequeño, hay $O(1+x/n)+O(c\sqrt n)$ marcas de A hasta x, por (2) y la regularidad de los paquetes. Las constantes de esta cuenta pueden tomarse absolutas e independientes de c. Elegir c suficientemente pequeño después de $\gamma$, antes de elegir $A_0$, da $O(x/n)$ marcas y $O((x/n)^2)$ sumas en ese tramo. Por tanto $V_{[0,2D]}(A+A,h)\ge x-O(h(1+(x/n)^2))\ge x/2$. Restar el valor de V en $Ch$ con C suficientemente grande deja al menos $x/4$. Cada hueco mayor que h aporta a lo sumo $Ch$ a la diferencia, y los demás cero. Se obtiene la última parte de (1).

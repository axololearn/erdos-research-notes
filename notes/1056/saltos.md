# Tres índices con separaciones prescritas

30 de diciembre de 2026 UTC. [Fuentes y alcance](frontera.md). Adaptamos el método de multiplicidades de [Lewko](https://arxiv.org/pdf/2609.27023) al paso en que las rectas de Hu y de [Agustín-Aquino y Hernández Santiago](https://hexagonmath.org/pdf/2612.00593v1#page=2) pasan a ser curvas. La aportación buscada es el control de la concentración de masa en subconjuntos. Es una cota superior de concentraciones y no implica el crecimiento del máximo de multiplicidades.

## 1. Resultado

Poner $F_n=n!\bmod p$, $0\le n<p$, con p primo. Para $0<h<H$ enteros, $A\subseteq\mathbb F_p^\times$, $m=|A|$, se tiene
$$
 T=\#\{0\le n<p-H:F_n,F_{n+h},F_{n+H}\in A\}
                   \ll H^2 m^{11/6}.                              \tag{1}
$$
La constante es absoluta. El caso de interés tiene $m\ge1$, $H<p$. Usaremos los polinomios
$$
 P(s)=\prod_{i=1}^h(s+i),\quad R(s)=\prod_{i=1}^H(s+i),\quad U=R/P.
$$
Por cada n de (1) poner $x=F_n,s=n$. Tomar pares ordenados con x común, obteniendo al menos $T^2/m$ triples distintos $(x,s,t)$ tales que
$$
 x,\quad a=xP(s),\quad b=xP(t),\quad u=xR(s),\quad v=xR(t)\in A.   \tag{2}
$$
Basta acotar los triples por $O(H^4m^{8/3})$. Trabajaremos en la clausura algebraica k del cuerpo de p elementos. Si $m\le10^4H^6$ basta $T\le Hm^2$ usando x,a. Con $D=\lceil m^{4/3}\rceil$ podemos suponer $p>100H^2D$, pues en otro caso basta $T\le p$.

## 2. Excepciones y proyección

Descartar triples con $(s,t)$ en una curva fija de grado $O(H)$ cuesta $O(H^2m^2)$. Para cada x hay a lo sumo $Hm$ opciones de s y de t por (2), y cada s admite $O(H)$ opciones de t salvo $O(H)$ verticales completas.

Trabajar donde $P,U,R$ y sus derivadas en s y t son no nulas. Sobre la curva de u,v fijos, dada por
$$
            R(t)=(v/u)R(s),\qquad x=u/R(s),
$$
la proyección al plano de a,b tiene $a=u/U(s), b=v/U(t)$, y su pendiente logarítmica es
$$
        \frac{d\log b}{d\log a}=\frac{J(t)}{J(s)},\qquad
                  J=P U'/R'.
$$
Descartar también el numerador del jacobiano de
$$
       (s,t)\longmapsto (P(t)/P(s),J(t)/J(s)).                  \tag{3}
$$
Es un polinomio no nulo de grado $O(H)$. En efecto $P'/P$ y $J'/J$ no son proporcionales. Hay un polo de J fuera de las raíces de P, pues $R'$ no se anula en ellas y su grado excede al de $U'$. El orden del polo es menor que p, así que $J'/J$ tiene allí polo. Esto prueba que el determinante de las dos filas de derivadas logarítmicas de (3) no es idénticamente nulo.

Así para cociente $b/a$ y pendiente logarítmica prescritos hay $O(H^2)$ posibilidades no descartadas para $(s,t)$, por Bézout aplicado a los dos numeradores. Sólo se cuentan intersecciones aisladas, pues el jacobiano no se anula. La afirmación vale sobre cualquier extensión algebraicamente cerrada. En lo que sigue una fibra C será una componente irreducible de la curva de u,v fijos que contenga algún triple no descartado. Se incluye en su nombre la pareja u,v. Escribimos $c_C$ para su grado y $M_C$ para el número de sus triples no descartados. Cada triple superviviente está en una sola de estas componentes por suavidad. Se tiene $\sum c_C\le Hm^2$.

## 3. Interpolación en la primera familia de curvas

Tomar $E=\lceil 16 H^2 m^{2/3}\rceil\le D$. Hay un polinomio no nulo $S(X,Y,Z)$ de grado en X a lo sumo E y grado conjunto en Y,Z a lo sumo D tal que
$$
                    S(x,xR(s),xR(t))
$$
se anula idénticamente en las curvas con a,b fijos no nulos de A. Para cada a,b sustituir $x=a/P(s)$ y multiplicar por $P(s)^{D+E}$. El grado resultante es a lo sumo $3HD$. Reducir por $P(t)-(b/a)P(s)$, mónico en t, no aumenta el grado total. Anular el resto impone a lo sumo $h(3HD+1)$ condiciones por pareja, menos en total que $(E+1)\binom{D+2}2$. Se puede sustituir S por su parte sin factores repetidos por anulación puntual.

Usar la derivación V que mantiene constantes a,b definida por
$$
 Vs=P(s)P'(t),\quad Vt=P(t)P'(s),\quad Vx=-xP'(s)P'(t).
$$
En los triples de (2) fuera de las excepciones se anulan todos los $V^j S$, entendiendo S tras la sustitución anterior. En efecto V es tangente a la curva y respeta el ideal determinado por las dos restricciones, reducido localmente por suavidad.

En una fibra C, después de derivar j veces, el grado del numerador es a lo sumo $10H(E+j)$. Para verlo, usar variables $s,t,x,Y,Z$ con Y y Z dadas por $xR(s),xR(t)$. Sus derivadas se expresan por polinomios de grado a lo sumo $3H$ en s,t y a lo sumo uno en x. Por inducción el representante de $V^j S$ tiene grados a lo sumo $3Hj$ en s,t y $E+j$ en x. Ahora fijar $Y=u,Z=v,x=u/R(s)$ y limpiar denominadores.

Por Bézout se anulan idénticamente sobre C todos los órdenes $0\le j<j_C$, donde
$$
              j_C=\max(0,\lfloor M_C/(10Hc_C)\rfloor-E).
$$
Se cumple $j_C<p$, pues para cada u,v hay a lo sumo $H^2m$ posibilidades de a,s,t por $a=u/U(s)$ y la ecuación de la fibra.

## 4. Corte por a genérico

Tomar a trascendente sobre k y trabajar sobre la clausura algebraica de $k(a)$. Elegir para cada C un punto $z_C=(s,t)$ de esa fibra con $u/U(s)=a$. Existe porque s no es constante en C y $U'$ no se anula genéricamente. Es un punto genérico de C sobre k, así que no está en las excepciones. Distintas C dan puntos distintos, pues a,s,t determinan x,u,v.

Restringir $S(x,xR(s),xR(t))$ por $x=a/P(s)$, limpiando denominadores, y llamar F al polinomio resultante, de grado a lo sumo $3HD$. Se pueden dividir los factores situados fuera del abierto de §2. F es no nulo y sin factores repetidos en el abierto. Allí el cambio $(x,s,t)\mapsto (x,xR(s),xR(t))$ tiene jacobiano invertible. La anulación simultánea del polinomio y las tres derivadas sobre una componente implicaría lo mismo para S sobre un conjunto de dimensión dos por tener el cambio fibras finitas, imposible. El cambio a $a=xP(s)$ es invertible en el abierto. Localizar en $k(a)$ mantiene la propiedad. La extensión a su clausura tampoco introduce multiplicidades, por ser el grado en s,t menor que p. Tratar cada factor irreducible como polinomio univariado sobre el cuerpo de la otra coordenada en una variable en la que tenga grado positivo. Es separable por ese grado y los factores distintos no adquieren componentes comunes por extensión de escalares.

En la sección se induce el campo
$$
           W=P(s)P'(t)\partial_s+P(t)P'(s)\partial_t .
$$
Por §3 se anulan en $z_C$ todos los $W^j F$ para $j<j_C$, pues los cambios por unidades preservan esta condición. Quitar de F cada componente f invariante, o sea $f\mid Wf$, obteniendo $F_0$. Son excepcionales las C para las que $z_C$ está en una componente quitada. Fuera de ellas,
$$
              \sum_C (j_C-1)_+ \ll H^2D^2 .                     \tag{4}
$$
En efecto $F_0,WF_0$ son coprimos por la ausencia de repeticiones, salvo el caso constante trivial. En un punto con $j_C\ge2$ la multiplicidad de intersección es al menos $j_C-1$. Basta enviar cada polinomio g a
$$
         \sum_{i=0}^{j_C-2} (W^ig)(z_C)Z^i/i! \pmod {Z^{j_C-1}}.
$$
Es homomorfismo por Leibniz, sobreyectivo porque W no se anula y anula ambos polinomios. Se prolonga al anillo local. Aplicar Bézout con grados a lo sumo $3HD$ y $3HD+2H$. Esto demuestra (4). Las fibras ordinarias cuestan en total
$$
  \sum M_C\ll H\sum c_C(E+1+j_C)
          \ll H^2 m^2 (E+1)+H^4 D^2 \ll H^4m^{8/3}.            \tag{5}
$$

## 5. Componentes invariantes

Sobre cada componente invariante f que contiene algún $z_C$ el cociente $P(t)/P(s)$ es constante. En efecto, fijar su valor r en ese punto y tomar $g=P(t)-rP(s)$. Entonces $Wg=P'(s)P'(t)g$. El homomorfismo anterior con longitud p da multiplicidad al menos p en la intersección de f y g si no tienen componente común. Esto excede $3H^2 D$, imposible.

La siguiente simplificación se debe a la primera revisión. Para los $z_C$ de una misma f se fija por tanto el elemento $b=ar$ en la clausura algebraica de $k(a)$. Tanto s como t son separables sobre $k(a)$, pues se obtienen mediante $U(s)=u/a$, $R(t)=(v/u)R(s)$ y las derivadas correspondientes no se anulan. En el cierre separable se prolonga de manera única la derivación respecto de a. De aquí que el valor $(a/b)\,db/da$ sea también común. Es la pendiente de §2, luego (3) da a lo sumo $O(H^2)$ puntos $z_C$ por f. Hay como máximo $3HD$ factores y por tanto $O(H^3D)$ fibras excepcionales. Con la cota $M_C\le H^2m$ de §3 su coste es $O(H^5mD)\ll H^4m^{8/3}$ porque $m\ge H^3$. Esto termina (1).

## 6. Un momento de la distribución de todos los valores

En un intervalo de N índices de $[0,p)$ sea $r_y$ el número de factoriales iguales a y. Si S de los índices tienen su factorial en A, para $S\ge 6$ hay $\gg S$ ternas de tres índices sucesivos de esa selección cuyo salto total no supera $6N/S$. En efecto la suma de saltos totales es a lo sumo $2N$. Sumando (1) en h,H se obtiene
$$
     S\ll(N/S)^4 m^{11/6},\qquad
     \sum_{y\in A}r_y\ll N^{4/5}m^{11/30}.                        \tag{6}
$$
La segunda cota vale también para $S<6$. Una selección de densidad $\delta$ ocupa por tanto al menos $\gg\delta^{30/11}N^{6/11}$ valores, sea cual sea su distribución de huecos.

Ordenar las multiplicidades de mayor a menor. Por (6) la j-ésima vale a lo sumo $O(N^{4/5}j^{-19/30})$. Cortando en $j=N^{6/11}$ y cobrando en la cola por la masa total N se tiene
$$
       \sum_y r_y^s\ll_s N^{1+(5/11)(s-1)}
                          \qquad(1<s<30/19).                      \tag{7}
$$
Así la entropía de Rényi de orden s de la ley del factorial de un índice uniforme es al menos $(6/11)\log N-O_s(1)$. Una cota para el número de valores distintos por sí sola no da esta conclusión. Las cotas (6) y (7) sí son compatibles con un máximo de multiplicidades acotado, de modo que persiste el problema de obtener grandes fibras.

## 7. Aprovechar todos los puntos de la sección

Observación de la revisión de coordinación. Escribir $\ell=H-h$. Se mejoran (1), (6) y (7) a
$$
 T\ll H^{11/6}\ell^{-1/6} m^{11/6},\qquad
 \sum_{y\in A}r_y\ll N^{11/14} m^{11/28},\qquad
 \sum_y r_y^s\ll_s N^{1+(5/11)(s-1)}\quad(1<s<28/17).          \tag{8}
$$
En particular una fracción $\delta$ de los índices exige $\gg\delta^{28/11}N^{6/11}$ valores.

Para $m\le10^4H^5/\ell$ basta $T\le Hm^2$. De lo contrario usar
$$
   D=\lceil(H\ell)^{1/3}m^{4/3}\rceil,\qquad
   E=\lceil 16H^2 m^2/D\rceil\le D,
$$
donde la última desigualdad usa $m>10^4H^4$. Si $p\le100H^2D$ basta $T\le p$, pues $m\ge H\ell$. El descarte inicial, la interpolación y los límites de grados de §§2–4 siguen valiendo, usando ahora $(E+1)D^2/2>h(3HD+1)m^2$.

Cada C tiene grado exactamente $c_C$ en t. En efecto $R(t)-(v/u)R(s)$ tiene grado H tanto total como en t, así que lo mismo debe ocurrir en cada factor con su propio grado. Su coeficiente principal en t es constante. En particular, para s genérico hay exactamente $c_C$ raíces distintas en t, ya que el grado es menor que p y C irreducible. La ecuación $U(s)=u/a$ produce a su vez $\ell$ raíces separables para a genérico. Tomar pues **todos** los $\ell c_C$ puntos de la sección por fibra y repartir $M_C$ por igual entre ellos. Cada punto recibe a lo sumo m porque para cada uno de los m posibles valores numéricos originales de a, las mismas dos ecuaciones dan a lo sumo $\ell c_C$ soluciones aun si no son separables. También recibe a lo sumo
$$
             10(H/\ell)(E+1+j_C).
$$

En cada punto de cada fibra el argumento §4 conserva el mismo $j_C$. La división en ordinarios y excepcionales se hace ahora punto a punto, y la suma en (4) se extiende a todos los puntos ordinarios. Su número total no excede $\ell H m^2$. Por §5 los excepcionales son $O(H^3D)$ incluso con todas las elecciones de s y t, pues una misma pareja s,t a un mismo a genérico determina x,u,v y la componente por suavidad. El coste de todos los triples queda entonces
$$
 \ll H^2m^2(E+1)+ H^3D^2/\ell +mH^3 D
 \ll H^{11/3}\ell^{-1/3}m^{8/3}.
$$
Para el último término basta $m\ge\ell^2/H$. Esto da la primera parte de (8). En §6 sumar ahora $\sum_{\ell<H}\ell^{-1/6}\ll H^{5/6}$ y luego las potencias $H^{8/3}$ hasta $6N/S$. Sale $S\ll (N/S)^{11/3}m^{11/6}$ como se quería. La suma de momentos usa $j^{-17/28}$ en lugar de $j^{-19/30}$ y el mismo corte.

## 8. Usar las dos coordenadas que parametrizan cada fibra

Aplicamos a este problema la idea de [interpolación con multiplicidades](cartesiano.md), en una versión plana que no requiere la prueba en superficies. Mejoramos (8) a
$$
 \sum_{y\in A}r_y\ll N^{3/4}m^{11/24},\qquad
 \sum_y r_y^s\ll_s N^{1+(5/11)(s-1)}\quad(1<s<24/13).           \tag{9}
$$
Así la cota de imagen para densidad $\delta$ se convierte en $\gg\delta^{24/11}N^{6/11}$. Será suficiente probar para $m\ge10^4 H^6$
$$
              T\ll H^{5/6} h^{1/3}\ell^{-1/6} m^{11/6}.         \tag{10}
$$

Usar ahora
$$
 D=\lceil(h\ell/H^2)^{1/3}m^{4/3}\rceil,\qquad
 E=\lceil 32 h m^2/(H D)\rceil .
$$
En este rango $Hm\le D$, $E\le D$ y $E\asymp h m^2/(HD)$, directamente por sustitución. Si $p\le 100H^2D$ basta $T\le p$ pues $H\ell\le m$. Conservar las excepciones de §2.

En vez del interpolador de §3, usar
$$
 \sum_{0\le i,j<H} s^i t^j S_{ij}(x,xR(s),xR(t))
$$
con los mismos límites de grados E y D de §3 en cada polinomio. Los sumandos tienen soportes líderes distintos como polinomios en s,t sobre $k(x)$, pues los bidegrados de los monomios líderes son $(i+Hk,j+Hl)$ al usar potencias k,l de las dos últimas variables. Por tanto una elección no nula no se anula idénticamente. Tras la misma sustitución para a,b fijos y multiplicación por $P(s)^{D+E}$ el grado es $\le 5HD$. Pedir la misma divisibilidad módulo $P(t)-(b/a)P(s)$ exige a lo sumo $h(5HD+1)m^2$ ecuaciones frente a $H^2(E+1)\binom{D+2}2$ coeficientes.

Tras las derivaciones de §3, los grados en s,t antes de sustituir x aumentan respecto a esa cota en a lo sumo $2H$ por los factores iniciales. Sobre C el grado del numerador queda acotado por $12H(E+j+1)$ al derivar j veces. Se puede tomar por ello
$$
              j_C=\max(0,\lfloor M_C/(12H c_C)\rfloor-E-1).
$$
El polinomio F de la sección genérica de §4 ahora tiene grado a lo sumo $5HD$ y sigue siendo no nulo pues $a=xP(s)$ es un cambio racional invertible en el abierto. Se conservan todas sus multiplicidades y todos los puntos de §7. En cada punto z se anulan los $W^j F$ para $0\le j<j_C$.

Retirar de F los factores invariantes y omitir los puntos z situados en ellos. El argumento de §5 sigue válido, pues $5H^2 D<p$. Su coste es $O(mH^3D)$. Para las demás componentes irreducibles f de F, con multiplicidades $e_f$, y para cualquier z restante de f, sea $l_f$ la longitud de intersección de f en z con
$$
                   g=P(t)-rP(s),\qquad r=P(t(z))/P(s(z)).
$$
Aquí $g=0$ es lisa en z y W es tangente y no nulo. El orden es finito pues si f divide g entonces f es invariante por $Wg=P'(s)P'(t)g$ y suavidad en z. La intersección de la parte de F pertinente en z con esa curva lisa tiene longitud $\sum_{f\ni z}e_f l_f\le 5H^2D<p$ por Bézout en la rama de g por z. Las derivadas hasta ese orden detectan el primer término no nulo de una serie local sobre g, luego
$$
    j_C\le\sum_{f\ni z} e_f l_f,\qquad
    l_f-1\le(f,Wf)_z.
$$
La segunda desigualdad se obtiene reduciendo módulo g en el cociente local por $f,Wf$, como en [cartesiano §6](cartesiano.md). Si $F(z)\ne0$ se tiene directamente $j_C=0$.

Sumar $e_f(l_f-1)$ en f y z cuesta $O(H^2D^2)$ por Bézout, puesto que $f\nmid Wf$ y $\deg Wf\le\deg f+2H$. Para sumar los $e_f$ restantes observar que **todos** los z son ceros de
$$
      \prod_{u\in A}(aU(s)-u),\qquad
      \prod_{v\in A}(aR(t)-vP(s)).
$$
Estos polinomios de grados $\le Hm$ son coprimos, por el término líder constante en t del segundo. Intersectar cada f con uno de los dos que no la contenga da coste total $O(H^2Dm)=O(H^2D^2)$. Esto paga las multiplicidades sin suponer F reducido.

El coste de todos los triples de (2), con los pesos de §7, es pues
$$
 \ll H^2m^2(E+1)+ H^3D^2/\ell +mH^3D
 \ll H^{5/3}h^{2/3}\ell^{-1/3}m^{8/3},
$$
usando $D\ge Hm$. Cauchy en §1 da (10).

Finalmente, con $S\ge6$ y $L=6N/S$, si $m\ge10^4 L^6$, sumar (10) como en §7 da $S\ll L^3 m^{11/6}$. Si $m<10^4 L^6$ tomar en lugar de ternas las parejas sucesivas con salto h a lo sumo L, de las que hay $\gg S$. Por cada pareja de valores el polinomio de longitud h da a lo sumo h inicios. Así $S\ll L^2m^2\ll L^3m^{11/6}$ también ahora. Esto da la primera parte de (9) y para la segunda se usa la potencia $j^{-13/24}$ con el mismo corte de §6.

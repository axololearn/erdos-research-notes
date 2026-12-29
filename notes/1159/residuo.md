# Una selección con probabilidades controladas en el residuo del plano

29 de diciembre de 2026 UTC. Lema para la [partición simultánea](colores.md) relacionada con [Erdős 1159](fuentes.md). Las únicas propiedades geométricas usadas son las de un plano proyectivo finito. Empleamos [el recorte de haces](haces.md), [el empaquetamiento de rectas](empaquetamiento.md) y la prueba elemental del [lema local en móvil](movil.md#5-últimos-puntos-por-el-lema-local).

## Enunciado

Fijar $0<\epsilon<1/10$. En un plano de orden q escribir
$$
  x=\log q,\quad y=\log x,\quad z=\log y,\quad
  \Delta=q+1,\quad v=q^2+q+1,\quad
  k=\lceil\mathrm e x-(\mathrm e-1/2-\epsilon/2)y\rceil .
$$
Existen constantes $A,C$ dependientes sólo de $\epsilon$ con la siguiente propiedad para q suficientemente grande. Supongamos que $R$ es un conjunto de puntos y $A/x\le\theta\le1$ tal que en toda recta L
$$
           \big||L\cap R|-\theta\Delta\big|\le q^{-1/5}\theta\Delta .    \tag{1}
$$
Hay una distribución de subconjuntos S de R que encuentran todas las rectas en uno a k puntos y tal que, para **cada** punto $P\in R$,
$$
  x-y-C\le\theta\Delta\Pr(P\in S)
         \le x-y+C(1+\log(1/\theta)).                                 \tag{2}
$$
Además se cumple uniformemente en L
$$
                  \mathbb E[4^{|S\cap L|-k}]=o(1/q).                    \tag{3}
$$
La uniformidad de (2) permite retirar puntos sucesivamente sin perder la condición de regularidad del residuo. La cota (3) se usará para asignar los puntos restantes a los colores.

Escribir $w=\theta x$, $\alpha=\epsilon/10$, y fijar
$$
      t=\lceil24y/\log w\rceil,\quad
      h=\lceil30y/z\rceil,\quad
      K=2^{\lfloor\log_2(x/100)\rfloor},\qquad k_0=k-64t-2.
$$
Se toma A suficientemente grande, fijo, para que
$$
               64t\le\alpha y,\qquad (4e^{18})^t\le x^{\alpha/2}       \tag{4}
$$
para q grande, y se podrá aumentar A para absorber constantes absolutas posteriores. Es posible pues $\log w\ge\log A$.

## 1. Elección inicial y recorte

Elegir cada punto de R de forma independiente con probabilidad $p=\mu/(\theta\Delta)$, $\mu=x-y+30$, obteniendo T. Escribir $J_L=|L\cap T|$, y aplicar el [recorte por rectas](haces.md#2-recorte-por-cada-recta) a tope $k_0$ para obtener $U_0$. Cada recta tiene un orden aleatorio uniforme independiente usado para conservar sus primeros $k_0$ puntos elegidos, o todos si hay menos. Un punto queda en $U_0$ si sobrevive en todas sus rectas. Poner
$$
 F=\sum_L 4^{\min(J_L,k_0)-k_0},\qquad
 M=|\{L:L\cap U_0=\varnothing\}| .
$$
Afirmamos
$$
        \mathbb E F\ll q x^{-3\alpha},\qquad
        \mathbb E M\le(e^{-28}+o(1))q x.                               \tag{5}
$$

Para J binomial con $|R\cap L|$ ensayos o hasta dos menos, siempre de probabilidad p, la media es $\mu+o(1)$ por (1). La [estimación de Stirling](movil.md#1-selección-inicial) y (4) implican
$$
   \Pr(J=k_0)\ll x^{-1/2}\exp((\mathrm e-1)\mu-k_0)
          \ll q^{-1}x^{-3\alpha}.                                     \tag{6}
$$
Aquí $p k_0=o(1)$ y la potencia neta de x antes de las reservas es $-\epsilon/2=-5\alpha$. Los cocientes sucesivos por encima de $k_0$ se acotan por $1/2$ y en sentido descendente por debajo de $k_0$ por tres, como en [haces, §1](haces.md#1-selección-y-estimaciones). Por suma geométrica, con $b(j)=(j+1-k_0)_+/(j+1)$,
$$
 \mathbb E 4^{\min(J,k_0)-k_0}\ll q^{-1}x^{-3\alpha},\qquad
 \mathbb E b(J)^a\ll q^{-1} x^{-a-3\alpha}\quad(a=1,2).
$$
Estas cotas también valen si se aumenta J en una unidad. La primera da la estimación de F.

Para M fijar una recta L y exponer la elección fuera de ella. Poner
$$
     B_L=\sum_{D\ne L,\ D\cap L\subset R}
                    b(|(D\setminus L)\cap T|).
$$
Sólo se suman rectas D cuyo único punto de cruce con L está en R. Hay $O(\theta q^2)$ términos y $\mathbb E B_L\ll\theta q x^{-1-3\alpha}$. Se tiene
$$
     \operatorname{Var} B_L
       \ll \theta q x^{-2-3\alpha}+\theta^2 q x^{-1-6\alpha}.           \tag{7}
$$
El primer sumando acota la diagonal. Dos rectas de la suma tienen dependencia sólo si se cruzan fuera de L en un punto de R. Hay $O(\theta q^2)$ puntos de R por (1) y a través de cada uno de ellos fuera de L hay $|L\cap R|$ rectas de la suma. En total son $O(\theta^3 q^4)$ pares. Condicionando a la elección de ese punto común, las otras decisiones son independientes. La covarianza es $p(1-p)$ por el producto de las diferencias entre las esperanzas condicionales de los respectivos términos cuando se elige o no el punto. Cada diferencia es $O(q^{-1}x^{-1-3\alpha})$. Esto prueba (7).

Por Chebyshev,
$$
  \Pr(B_L>\theta q/x)
       \ll\frac{x^{-3\alpha}}{\theta q}+\frac{x^{1-6\alpha}}q
       =o(x/q).
$$
Dados los ensayos fuera de L, el número de puntos de $L\cap R$ elegidos que sobreviven al recorte de todas sus rectas salvo L es una suma de variables de Bernoulli independientes, por la separación de los haces usada en [haces, §2](haces.md#2-recorte-por-cada-recta). Su media es al menos $p(|L\cap R|-B_L)$. Si $B_L\le\theta q/x$, la probabilidad condicional de no tener ninguno es a lo sumo $e^{-\mu+2}$. Sólo queda sumar la probabilidad de $J_L>k_0$ por el recorte en la propia L. Esto completa (5).

## 2. Sesgar la ley conservando las probabilidades puntuales

Sea
$$
     f=q x^{-2\alpha},\qquad m_0=qK/16,\qquad
                G=(1-F/f-M/m_0)_+.
$$
Por (5) y $K>x/200$, $\mathbb E G\ge1/2$ para q grande. Usar la ley de T y de sus órdenes aleatorios multiplicada por $G/\mathbb E G$. Con esta ley $F\le f$, $M\le m_0$ y la cota de esperanza por recta en (6) para el peso exponencial pierde a lo sumo un factor dos.

Para un punto $P\in R$ comparar dos realizaciones idénticas fuera del ensayo de P, usando las mismas permutaciones al recortar. Al añadir P sólo cambian los términos de F de sus $\Delta$ rectas. Por (6) y sus consecuencias, la esperanza del cambio absoluto de F es $O(x^{-3\alpha})$. En cada una de las rectas por P desplazar un punto anterior requiere al menos $k_0$ puntos elegidos además de P. A lo sumo uno es desplazado por la regla de las permutaciones. Por (6), la diferencia simétrica entre los dos conjuntos recortados tiene tamaño esperado a lo sumo $1+O(x^{-3\alpha})$. Cada punto cambiado altera el estado de cobertura de a lo sumo $\Delta$ rectas. La esperanza del cambio absoluto de M es por tanto $O(q)$. Se sigue que las dos esperanzas condicionales de G difieren en
$$
                  O(x^{-3\alpha}/f+q/m_0)=O(1/x).
$$
En particular, en la ley sesgada la probabilidad de $P\in T$ es $p(1+O(1/x))$, por la fórmula de Bayes. Dado que se elige P, en la ley original su probabilidad de rechazo por alguna de sus rectas es $O(x^{-1-3\alpha})$, sumando las esperanzas de b sobre las otras elecciones de cada recta. En la ley sesgada la **probabilidad conjunta** de elección y rechazo es a lo sumo dos veces la original. Así
$$
                    \theta\Delta\Pr(P\in U_0)=x-y+O(1).                \tag{8}
$$

## 3. Empaquetar usando sólo puntos de R

Damos la modificación del [lema de empaquetamiento](empaquetamiento.md) que se necesita. Sean $\mathcal H,\mathcal J$ disjuntas con $|\mathcal H|=m\le qK/16$, $|\mathcal J|\le q x^{-\alpha}$. Poner $D=\lceil\theta\Delta(1+q^{-1/5})\rceil$. Se puede elegir una distribución de W con estas propiedades.

* Cada punto de W pertenece a R y está en entre una y K rectas de $\mathcal H$. En cada recta de $\mathcal J$ se eligen a lo sumo 64 puntos.
* El número esperado de rectas de $\mathcal H$ no cubiertas es a lo sumo $C_1m/w$ para una constante absoluta $C_1$.
* Para $1\le j\le\lceil4x\rceil$ puntos distintos la probabilidad conjunta de elección es a lo sumo $(6/D)^j$.

En la construcción de [empaquetamiento, §1](empaquetamiento.md#1-grafo-de-incidencias-auxiliar) usar únicamente los puntos de R y excluir por separado los que están en más de K rectas de $\mathcal H$ o en más de K rectas de $\mathcal J$. Las pérdidas del primer tipo son a lo sumo $4qm/K$ incidencias con $\mathcal H$ por la misma varianza aplicada a $\mathcal H$ sola en todo el plano. Las del segundo tipo son a lo sumo $m|\mathcal J|/K$ porque en cada recta de $\mathcal H$ la suma de incidencias puntuales con $\mathcal J$ es $|\mathcal J|$. Se puede completar a K principales y K controles por arista como allí, dividiendo en 64 las clases de puntos **de R** de cada recta de $\mathcal J$. Regularizar los principales a grado D en vez de $\Delta$. A las incidencias no reales anteriores en $\mathcal H$ hay que agregar a lo sumo $3mD q^{-1/5}$ por las diferencias $D-|L\cap R|$ en (1).

Las estimaciones de [empaquetamiento, §§2–4](empaquetamiento.md#2-rondas-y-probabilidades) siguen valiendo sustituyendo $\Delta$ por D en todos los grados y probabilidades. En efecto, $D\ge q/x$ y $D\exp(-3K)>q^{0.96}$, como requiere el control de grados. Los grados de control siguen acotados por $D/32$, las cotas de codegrado no cambian y el número de variables en el cálculo de la martingala no aumenta salvo factores constantes. El coste final de [§5](empaquetamiento.md#5-cobertura) por cada incidencia no real es $6/D$. Se pagan en total a lo sumo
$$
           \frac{2m}x+\frac6D
             \left(\frac{4qm}K+\frac{m|\mathcal J|}K+3mD q^{-1/5}\right)
                      \le C_1 m/w,
$$
usando $K>x/200$ y $D\ge\theta q$. Esto prueba la modificación, incluyendo el caso vacío por selección nula.

## 4. Reducción de las vacías

Tras la elección sesgada, hacer t etapas. El conjunto actual V tiene tope a y potencial $\Phi=\sum_L 4^{|V\cap L|-a}$. Inicialmente $V=U_0$, $a=k_0$, $\Phi\le F\le q x^{-2\alpha}$. En cada etapa subir el tope a $a+64$ y aplicar el apartado anterior a las m rectas vacías en V y las rectas a margen $r_L=a+64-|V\cap L|\le h$ como $\mathcal J$. Durante el procedimiento se mantendrá
$$
                \Phi\le(4e^{18})^t q x^{-2\alpha}\le q x^{-3\alpha/2}.
$$
Así $|\mathcal J|\le4^h\Phi\le q x^{-\alpha}$ y la hipótesis de la sección anterior se mantiene. La cantidad de vacías no aumenta.

Sea W la selección de esa sección. Quitar de W los excesos por encima del nuevo tope, manteniendo V intacto. Para $m_L=|W\cap L|$ se tiene
$$
              \mathbb E\binom{m_L}j\le6^j/j!\quad(0\le j\le k+1)
$$
pues hay a lo sumo D puntos disponibles por recta. No hay exceso si $r_L\le h$ por las 64 plazas reservadas. Si $r_L>h$, el exceso esperado en L es a lo sumo
$$
          \frac{6^{r_L+1}}{(r_L+1)!}\le x^{-20}4^{-r_L}
$$
por Stirling en h y monotonía. Se pueden quitar los puntos simultáneamente por unión de las elecciones en cada recta. Cada punto quitado reabre a lo sumo K vacías. Para el nuevo conjunto $V'$ y su potencial $\Phi'$ calculado al tope $a+64$, se obtienen por tanto
$$
       \mathbb E m'\le C_1m/w+Kx^{-20}\Phi\le C_1m/w+q x^{-19},
       \qquad
       \mathbb E\,4^{|V'\cap L|-(a+64)}
             \le e^{18}4^{|V\cap L|-a}.                               \tag{9}
$$
La última desigualdad resulta de expandir la potencia de cuatro del incremento por el binomio truncado en k con los momentos anteriores, como en [segundo, §2](segundo.md#2-cubrir-las-vacías-y-controlar-los-excesos).

En cada etapa condicionar a $m'\le 4(C_1m/w+q x^{-19})$ y $\Phi'\le4 e^{18}\Phi$. La probabilidad condicional de éxito dada V es al menos $1/2$ por Markov. Se mantiene la cota prometida para $\Phi$. La estimación de (9) por recta pierde como mucho un factor dos y cada punto se añade con probabilidad a lo sumo $12/D$ en esa etapa. Elegir A suficientemente grande para que $4C_1/w\le w^{-1/2}$. Al cabo de t etapas el tope ha llegado a $k-2$ y las vacías cumplen
$$
              m\le (qK/16)w^{-t/2}+8q x^{-19}\le q x^{-10}.             \tag{10}
$$

## 5. Los dos últimos lugares y las probabilidades finales

En cada recta vacía elegir uniformemente y de modo independiente un punto de R que no esté en las demás vacías. Por (1) y (10) hay al menos $D/2$ opciones en cada una. Las listas de opciones son disjuntas y las rectas inicialmente vacías reciben exactamente uno. En cada recta L no vacía poner $r=k-|V\cap L|\ge2$. Formar eventos prohibidos para cada conjunto de $r+1$ elecciones que caigan todas en L. La suma de probabilidades de esos eventos que usan una variable concreta es a lo sumo
$$
        \frac2D\sum_{L\text{ no vacía}}\frac{(2m/D)^r}{r!}
                 \le\frac{2\Phi}{D}(8m/D)^2=o(x^{-2}),
$$
pues $\sum 4^{-r}\le\Phi\le q$, $D\ge q/x$ y $m\le q x^{-10}$. Como en [móvil, §5](movil.md#5-últimos-puntos-por-el-lema-local), se puede condicionar a evitar todos esos eventos. La misma inducción del lema local muestra que para un suceso arbitrario que dependa de a lo sumo $k+1\le4x$ elecciones su probabilidad en la ley condicionada es a lo sumo el doble de la inicial. En efecto se condiciona primero a evitar los no vecinos y luego se divide por el producto de los $1-2\Pr(E)$ de los vecinos, que es $1-o(1)$.

Por la disjunción de las listas, cada punto se añade con probabilidad a lo sumo $4/D$. En cada recta no vacía la esperanza del factor de incremento de $4^{|V\cap L|}$ es a lo sumo $2\exp(6m/D)$, expandiendo por las colecciones de a lo sumo k elecciones que caen en L. En una vacía el factor vale cuatro. El conjunto final S cubre y tiene tope k. Los cálculos de primer momento por recta, desde (6) hasta (9) y esta última etapa, dan
$$
         \mathbb E 4^{|S\cap L|-k}\ll
                       (2 e^{18})^t q^{-1} x^{-3\alpha}=o(q^{-1}).
$$
Por (8), la estimación puntual por etapa y la estimación de las últimas elecciones, la probabilidad de inclusión de cada $P\in R$ multiplicada por $\theta\Delta$ está entre $x-y-O(1)$ y $x-y+O(1)+12t+4$. Finalmente
$$
             t\le1+24\frac{\log x}{\log(\theta x)}
                 \le25+24\log(1/\theta),
$$
porque $\log(\theta x)\ge\log A\ge1$. Queda probado (2) y concluye el lema. $\square$

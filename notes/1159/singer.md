# Las secantes de un arco cíclico por una cuadrática del cuerpo inferior

29 de diciembre de 2026 UTC. Paso previo al estudio de coberturas por arcos de Kestenband. El plano es $\mathrm{PG}(2,r^2)$ y r una potencia de primo. Se reconstruye la cuenta para admitir simultáneamente grupos de Singer distintos. En [esta descripción de los arcos cíclicos](https://www.sciencedirect.com/science/article/pii/S0378375800003062) figuran los antecedentes de Kestenband y de sus órbitas. En [Unitals in Projective Planes Revisited, capítulo 4](https://ir.canterbury.ac.nz/server/api/core/bitstreams/e060269c-3d51-4180-8109-c033dd262637/content#page=63) se trata en particular el unital dual de sus tangentes en característica dos. [Botteldoorn, Coolsaet y Fack](https://assets-eu.researchsquare.com/files/rs-3313695/v1_covered_118c4fe2-2e71-4f84-99d3-8c3fe369e105.pdf#page=17) comentan una unión bloqueadora de tres arcos en orden nueve. No se reivindica como nueva la existencia de los arcos ni su interpretación por el grupo cíclico.

## La fibra de la norma

Escribir $F=\mathbf F_r$, $E=\mathbf F_{r^2}$, $K=\mathbf F_{r^3}$ y $L=\mathbf F_{r^6}$. Tomar el espacio L de dimensión tres sobre E. En L escribir $\bar w=w^{r^3}$ y $Nw=w\bar w\in K$. Sobre E la barra induce la conjugación respecto de F. Considerar
$$
        A=\{[u]\in L^*/E^*:Nu\in F^*\}.
$$
La multiplicación induce el grupo cíclico regular de Singer. Como la norma de $L^*$ sobre $K^*$ es sobreyectiva y la de $E^*$ sobre $F^*$ también, A es la órbita de un subgrupo de orden $(r^4+r^2+1)/(r^2+r+1)=r^2-r+1$. Aquí llamaremos arcos de Kestenband a A y sus imágenes por proyectividades, sin fijar un grupo de Singer común para todos. Las otras clases del subgrupo ya se obtienen por multiplicación.

Identificar las rectas por el emparejamiento no degenerado de traza. Para $x\ne0$ poner
$$
       \ell_x=\{[u]:\operatorname{Tr}_{L/E}(xu)=0\},\qquad
       z=Nx,\quad z_i=z^{r^{2i}},\quad 0\le i\le2,
       \quad B(x)=\sum_i z_i,\qquad P(x)=\sum_{i<j}z_i z_j.
$$
Los valores de B y P pertenecen a F. En las seis coordenadas sobre F son formas de grados dos y cuatro. En coordenadas sobre E, B es la diagonal de la forma hermitiana no degenerada
$$
                 H(x,v)=\operatorname{Tr}_{L/E}(x\bar v)
$$
lineal en x. En particular $B(x)=H(x,x)$. Cuando se aplica una transformación E-lineal invertible al parámetro x, la incidencia con A equivale a la incidencia de la recta original con otra imagen proyectiva de A, por transposición respecto del emparejamiento de traza.

## Cuenta de intersecciones

Sea $W=\ker(\operatorname{Tr}_{K/F})$. Tiene dimensión dos y $\ker(\operatorname{Tr}_{L/E})=W\otimes_F E$ dentro de L. La multiplicación identifica $\operatorname{Sym}^2 W$ con K, ya que si $a,b$ forman una base, $a/b$ tiene grado tres y $a^2,ab,b^2$ son independientes. Para el elemento z sea $Q_z$ la cuadrática binaria correspondiente en $W^*$. La aplicación $[u]\mapsto [y]=[xu]$ identifica $A\cap\ell_x$ con las clases proyectivas de vectores $y\in W\otimes_F E$ tales que $Ny$ es proporcional a z sobre F. Esto equivale a que $Q_z$ sea proporcional al producto de un factor lineal por su conjugado. Por la factorización sobre E el número de clases es

* cero cuando $Q_z$ tiene dos factores lineales distintos sobre F,
* uno cuando tiene un factor doble,
* dos cuando es irreducible sobre F.

En efecto, dos factores distintos definidos sobre F no se intercambian por conjugación, un factor doble está definido sobre F y en el caso irreducible se puede elegir cualquiera de los dos conjugados. Queda probado el tope dos para A.

Tras extender a K, las tres inclusiones de K en sí mismo sobre F se restringen a formas en W cuya suma es cero y dos cualesquiera son independientes. Para ver la independencia basta aplicarlas a $a,b$ y recordar que $a/b$ tiene tres conjugados distintos. Al evaluar $Q_z$ en esas tres formas se obtienen $z_0,z_1,z_2$. En la base de las primeras dos la cuadrática es
$$
                z_0 U^2+(z_2-z_0-z_1)UV+z_1 V^2.
$$
El paso de F a K no altera ninguno de los tres tipos pues $[K:F]=3$ es impar. En característica impar, el discriminante es
$$
                   \Delta(x)=\sum_i z_i^2-2\sum_{i<j} z_i z_j.
$$
Pertenece a F y por tanto la recta es exterior, tangente o secante según sea cuadrado no nulo, cero o no cuadrado en F.

En característica dos la tangencia equivale a $B(x)=0$. Para $B(x)\ne0$ la prueba habitual de resolubilidad de $T^2+T=a$ por la traza absoluta, aplicada sobre K, da
$$
      |A\cap\ell_x|=2\operatorname{Tr}_{F/\mathbf F_2}
                    \left(\frac{P(x)}{B(x)^2}\right),                  \tag{1}
$$
identificando el bit con el entero cero o uno. En efecto el término constante después del cambio de variable es $z_0 z_1/B(x)^2$ y su traza de K a F es $P(x)/B(x)^2$. Aquí $z_0,z_1$ son no nulos. Las tangentes de A son exactamente los puntos del unital hermitiano $B=0$ en el plano dual. Las transformaciones unitarias de H conservan este conjunto aunque cambien A.

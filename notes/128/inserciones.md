# Una ley simultánea para toda inserción independiente

30 de diciembre de 2026 UTC. [Fuentes](frontera-dual.md). Se combina el principio de [cargas](cargas.md) con las inserciones de [la nota del 23](../23/insercion.md). Aquí cambiar las masas altera la restricción de factibilidad de una mitad. El §2 justifica la derivada incluso cuando el soporte es continuo y la nueva mitad se aproxima sólo en sentido débil.

## 1. Enunciado

Sea B el supremo de los costes mínimos de mitades fraccionarias sobre todas las plantillas finitas sin triángulos con pesos de suma uno. En un grafón W sin triángulos sobre el intervalo unidad, poner
$$
       Q(f)=\frac12\int fWf,\qquad
       g_f=Wf,\qquad 0\le f\le1,\quad \int f=1/2 .
$$
Las funciones se toman salvo igualdad casi en todas partes. Hay un grafón binario cuyo mínimo es B. Para **cualquier** tal grafón existe una ley sobre parejas $(f,\lambda)$, con f una mitad óptima y $0\le\lambda\le1/2$ tal que
$$
               f=1\text{ si }g_f<\lambda,\qquad
               f=0\text{ si }g_f>\lambda                           \tag{1}
$$
casi en todas partes. Llamar $\Lambda=\mathbb E\lambda$, $U=\Lambda/2+2B$. Se tiene
$$
      \mathbb E\min(\lambda,\int_I f)\le U
                       \quad\text{para todo independiente medible I},\tag{2}
$$
con igualdad para $I=N(x)$ en casi todo x. En particular $y=2\mathbb E f$ es una densidad con
$$
                       Wy\ge2U=\Lambda+4B\ge8B.                   \tag{3}
$$
La ley se puede exigir en la clausura del conjunto dado por escoger de antemano un umbral permitido por cada óptimo, aunque la elección no sea continua. En plantilla finita que alcance B y con todos los pesos positivos se puede tomar la ley sobre mitades básicas y con umbrales arbitrarios de cada una, sin clausura. Esto último no presupone que exista tal plantilla.

Para la existencia del máximo se usan los mismos resultados de compacidad y muestreo de [Lovász](https://doi.org/10.1090/coll/060) que en la nota del 23. El mínimo sobre mitades fraccionarias varía uniformemente con la norma de corte porque $f(x)f(y)$ se promedia sobre indicadores rectangulares por capas. En un grafón de una plantilla, tomar medias en cada celda no cambia ni la masa ni el coste. El muestreo de grafones sin triángulos produce grafos finitos sin triángulos casi seguramente, aproximando el mínimo en la métrica de corte. El supremo es pues el mismo sobre grafones y se alcanza. Reemplazar el grafón por el indicador de su soporte positivo no crea triángulos de medida positiva y no disminuye el mínimo. En particular, si el 128 falla para el piso entonces $B>.02$, y la conclusión recíproca se obtiene por aproximación racional y ampliaciones de orden par. La dirección directa usa el redondeo cóncavo de dos posiciones.

Equipar las funciones entre cero y uno con la topología débil estrella de $L^\infty$. Es un espacio compacto metrizable. Q es continuo, por aproximación de W en norma uno por sumas de indicadores rectangulares. La convergencia $f_j\to f$ implica $Wf_j\to Wf$ en norma uno por convergencia puntual para casi toda sección y dominada. El conjunto de óptimos es compacto. Para cada óptimo f, éste minimiza también el funcional lineal $h\mapsto\int h g_f$ sobre las mitades, por derivación en la dirección $h-f$. De ahí (1), eligiendo una mediana de $g_f$. Las parejas de óptimo y umbral admisible forman asimismo un compacto, pues la igualdad $\int f g_f=\lambda/2-\int (\lambda-g_f)_+$ es equivalente a (1). En particular $2B\le\lambda/2$.

## 2. Una corrección de masa de primer orden

Sean $t_j\downarrow0$, $0\le f_j\le1$ con $\int f_j=1/2+\delta_j$, $\delta_j=O(t_j)$ y $f_j\to f$ débil estrella, con f óptimo. Para **cada** umbral $\lambda$ de f vale
$$
              Q(f_j)\ge B+\lambda\delta_j-o(t_j).                  \tag{4}
$$
En efecto, para $\delta_j>0$ basta poder retirar una porción de masa $\delta_j$ de $f_j$ con campo medio $g_{f_j}$ al menos $\lambda-o(1)$. Para $\delta_j<0$ se debe añadir $-\delta_j$ con campo medio a lo sumo $\lambda+o(1)$ aprovechando la capacidad libre. El término cuadrático de la corrección está acotado por $\delta_j^2/2$.

Si f es binaria, $\|f_j-f\|_1\to0$ por convergencia de las integrales en el conjunto donde vale uno y su complemento. Luego la convergencia de los campos es uniforme en norma esencial. El exceso se puede quitar en $\{f=0\}$ y el déficit añadir en $\{f=1\}$, con los precios deseados por (1). En otro caso existe una región fija de medida positiva donde f está entre $\eta$ y $1-\eta$ para algún $\eta>0$. En ella $g_f=\lambda$ y las masas tanto ocupada como libre de $f_j$ son mayores que una constante positiva para j grande. Usar una proporción de la masa correspondiente en esa región. Como los campos convergen en norma uno, el error en su media ponderada allí es $o(1)$ en ambos casos. Esto prueba (4), sin exigir una cota respecto de $t_j$ para la distancia entre $f_j$ y f.

## 3. Perturbar conjuntamente

Fijar una densidad acotada a de media cero y conjuntos independientes $I_1,\ldots,I_l$ con coeficientes $b_i\ge0$. Escribir $b=\sum b_i$, $v=a-b$. Cambiar la medida del intervalo original a densidad $1+t v$ y crear clases independientes entre sí de masas $tb_i$, cada una adyacente exactamente a $I_i$ en el intervalo original. Para t positivo pequeño es un espacio de probabilidad sin átomos, que se puede identificar con el intervalo. No aparecen triángulos, de modo que el coste mínimo no excede B.

Tomar mitades óptimas de estas ampliaciones para $t=t_j\downarrow0$. En la parte original escribir sus fracciones $f_j$ y en la i-ésima clase nueva su fracción media $z_{ij}$. Pasar a una subsucesión con límites f débil estrella y $z_i$ ordinarios. Se tiene
$$
  \delta_j=-t_j(\int v f_j+\sum b_i z_{ij}),\quad
  Q(f_j)+t_j\left(\int v f_j Wf_j+
                     \sum b_i z_{ij}\int_{I_i} f_j\right)+O(t_j^2)\le B .
$$
Los términos entre paréntesis convergen por continuidad débil estrella y convergencia de campos. Así f es una mitad óptima. Por (4), (1) y $0\le z_i\le1$, con $L_x=(\lambda-g_f(x))_+$,
$$
   \int v L_x\,dx+
                \sum b_i(\lambda-\int_{I_i} f)_+\ge0               \tag{5}
$$
para cada umbral permitido de este óptimo.

Para cada densidad acotada a de media cero tomar como columna del juego $\int a L$. Para cada independiente I tomar como columna $(\lambda-\int_I f)_+-\int L$. Es lícito incluir simultáneamente a y su opuesta. La fórmula (5) garantiza que toda combinación convexa finita de columnas alcanza un valor no negativo en algún óptimo con el umbral previamente elegido. Cada columna es continua en la clausura de las parejas elegidas. Por separación convexa en dimensión finita existe una ley que da esperanza no negativa a cada columna de cualquier familia finita prefijada. La compacidad de las leyes por la topología débil y la propiedad de intersección finita dan una sola ley para todas. Por (1),
$$
                 \int L=\lambda/2-2B,
$$
así que $\mathbb E L_x=\Lambda/2-2B$ casi en todo x. La columna de I es exactamente (2) tras promediar. Para las vecindades la igualdad resulta de la fórmula puntual anterior. Las secciones son medibles en x y continuas en la variable de función por linealidad débil estrella, por lo que se puede aplicar Fubini. La esperanza de f se entiende por integración contra funciones de norma uno finita. De $g_f\ge\min(\lambda,g_f)$ se sigue (3).

En el caso finito elegir mitades básicas en las ampliaciones, contando una sola coordenada por clase. El límite restringido a las clases originales tiene a lo sumo una coordenada parcial. En el juego de dimensión finita se permiten las densidades y las inserciones sobre las clases originales. La igualdad puntual se aplica a cada clase por positividad de sus pesos.

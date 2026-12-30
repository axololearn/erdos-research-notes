# Segunda potencia en la red de una proyección

30 de diciembre UTC. [Fuentes](frontera.md), [cuerpo de partida](proyecciones.md). Partimos de los resultados externos de planitud y de pendientes indicados abajo.

## 1. Estructura necesaria en una escala difícil

Poner $L=\log x$, $D=x/L$, $x\to\infty$. Sean
$$
           D^2 L^{-1/4}\le T\le x^2,\qquad P=c_0 T\log T
$$
con $c_0>0$ fijo. Si T primos distintos $p\ge P$ con $p>m_p\ge p L^{-1/8}$ no dan ninguna subsuma en $(1-e^{-x},1)$, existen una red euclídea $\Gamma$ de rango n y vectores $h,w_p$ de ella con las propiedades siguientes.

* $D/L^{5/4}\ll n\ll D$. Toda subred no nula tiene covolumen al menos uno en su propio espacio.
* $\|w_p\|\ll D L^{1/8}$, $\|h\|\le e^{2x}$ y $w_p-h\in p\Gamma$.
* Los vectores $w_p$ generan linealmente el espacio real completo. Todo subespacio de dimensión $\le n/3$ contiene sólo $O(D)$ filas, contadas con sus etiquetas p.
* El rango de las filas $w_p\otimes w_p$ es $O(x/\log L)$.

La primera coordenada de los vectores es uno. El último rango es por tanto el de las evaluaciones de todos los polinomios de grado a lo sumo dos sobre las coordenadas restantes. Es $o(T)$ en esta escala. No se prueba que la configuración sea imposible. El supuesto sobre las copias es más fuerte que ser un primo pesado.

## 2. Seleccionar una dimensión

Usamos B y $U_d$ de [proyecciones §§2–3](proyecciones.md), incluidas las entradas de Wang–Xue y Lian–Xue. En (3) la contribución de $j\ge 4D$ es $o(1)$. Para $4D\le j\le x$ el máximo sobre $d\ge j$ es por (5) a lo sumo $O(x^{1/4}/P)$, y para $j>x$ es $O(1/P)$. Para todo j, el máximo es $O(1/W)$ por (4), con $W=T/D$. En efecto, si el primer ancho H es menor que W, se aplica la cuenta de §4 de proyecciones a esa dirección. Allí basta que $H<P/2$, $H\le x^3$ y $H<\min m_p/2$, las tres ciertas para $H<W$. La dependencia en $o(x)$ que garantizaba ausencia de empates se sustituye aquí por la tercera desigualdad.

Los primeros $c_1W$ índices contribuyen pues menos de $1/4$ eligiendo $c_1>0$ absoluto pequeño. Resulta, para algún d,
$$
             c_1 W\le d\le 4D,\qquad U_d\gg 1/D
$$
porque los valores con $d>4D$ son $o(1/D)$. Tomar A como en proyecciones §2 realizando la cota salvo un factor dos. En particular $d!\operatorname{vol}(AB)\le(CD)^d$.

## 3. Normalizar la imagen

Hay un isomorfismo lineal real S en dimensión d con
$$
              \operatorname{diam}(SAB)\le C_2D,\qquad
                         |\det S|\ge 2^d.
$$
En efecto sea E una matriz de máximo determinante en la envolvente convexa de los $v v^\top$ con $v\in AB-AB$. Existe por compacidad y es definida positiva porque el cuerpo tiene interior. Derivar en cero a lo largo del segmento de E a $vv^\top$ da $v^\top E^{-1}v\le d$. Tomando d vectores independientes en sentido probabilístico con la distribución finita que realiza E, la esperanza del cuadrado de su determinante es $d!\det E$, por expansión. Cada determinante tiene módulo $\le 2^d d!\operatorname{vol}(AB)$, pues se descompone cada diferencia desde un punto fijo de $AB$ y los $2^d$ sumandos son volúmenes orientados de símplices con factor $d!$. Por tanto $S=(C_2D/\sqrt d)E^{-1/2}$ sirve aumentando $C_2$ y usando $d!\ge(d/e)^d$.

La red $SA\mathbb Z^T$ tiene covolumen al menos $2^d$. Mientras haya una subred de covolumen menor que uno, proyectar ortogonalmente al complemento de su espacio. La nueva red sigue siendo discreta y su covolumen aumenta. En efecto, la subred saturada en ese espacio tiene covolumen también menor que uno y se completa una base de ella hasta una de la red total, de modo que los covolúmenes de subred saturada y proyección se multiplican. Nunca se alcanza rango cero. Obtenemos así una aplicación F con imagen de red $\Lambda=F\mathbb Z^T$ de rango $n-1\le d$, covolumen $\ge 2^d$, toda subred de covolumen al menos uno, y diámetro de $FB$ a lo sumo $C_2D$.

Poner $v_p=pFe_p$ para los vectores coordenados $e_p$. La distancia de dos $v_p$ es a lo sumo $C_2D L^{1/8}$. En efecto B permite dos repartos de suma uno que difieran en la posición de una masa $L^{-1/8}$, repartiendo lo demás en las otras coordenadas. También $\|v_p\|\le e^{2x}/2$ para x grande. Basta notar que $\bar v$, la media uniforme de los $v_p$, y $(1-e^{-x})\bar v$ pertenecen a $FB$.

Fijar una etiqueta $p_0$ y definir en $\Gamma=\mathbb Z\oplus\Lambda$
$$
               w_p=(1,v_p-v_{p_0}),\qquad h=(1,-v_{p_0}).
$$
Las cotas y la congruencia de §1 son inmediatas. Toda subred de $\Gamma$ tiene covolumen al menos uno, proyectando a la primera coordenada y tomando el núcleo. Cuando la proyección no es trivial, la altura sobre el núcleo es al menos el módulo del generador de la proyección. Escribir $R=C_3D L^{1/8}$ como cota para $\|w_p\|$.

## 4. Contar etiquetas en subespacios

Sea V el espacio generado por r vectores $w_p$ independientes. Si $h\notin V$, el producto exterior de estos r vectores y h es no nulo, y es divisible en la potencia exterior de la red por **cada** etiqueta q tal que $w_q\in V$. En efecto podemos reemplazar h por $h-w_q$. Como las etiquetas son primas distintas es divisible por su producto. Un vector exterior descomponible no nulo con coordenadas enteras en una base de la red tiene norma al menos uno. En efecto, en el espacio racional que determina se elige la base de la subred saturada, se completa a una base de la red entera y el vector es un múltiplo entero del producto exterior de la primera base. La propiedad de los covolúmenes da la cota. Por tanto
$$
                   P^{\#\{q:w_q\in V\}}\le e^{2x}R^r.
$$
Esto cuesta $O(D)$ etiquetas puesto que $r\le n\le d+1=O(D)$.

Todos los $w_p$ junto con h generan el espacio, porque las diferencias con h son los $(0,v_p)$. Por el párrafo anterior, el espacio de todos los $w_p$ contiene h. Por tanto tiene dimensión n y
$$
               2^d\le \det\Gamma\le R^n,
$$
luego $n\gg d/L\gg D/L^{5/4}$. Si V contiene h y $r\le n/3$, completar los r vectores con otros $n-r$ vectores de las filas. Restar h de cada uno de estos últimos no altera el determinante. La divisibilidad por sus etiquetas da entonces
$$
                        P^{n-r}\le R^n,
$$
imposible por $P^{2/3}>R$. En cualquier subespacio de dimensión a lo sumo $n/3$ basta aplicar esto al generado por las filas que contiene.

## 5. El rango en grado dos

Por [Chen–Yuan, teorema 1.2](https://arxiv.org/pdf/2611.28474#page=6) sobre los racionales, el producto tensorial euclídeo $\Gamma\otimes\Gamma$ también tiene toda subred de covolumen al menos uno. Es la aditividad de la pendiente máxima, que para una red es el máximo de los valores $-\log(\det\Gamma')/\operatorname{rango}(\Gamma')$ sobre las subredes no nulas. El uso es externo, sin verificar aquí la demostración de ese preprint.

Si hay b filas independientes $w_p\otimes w_p$, en su lista reemplazamos cada una por $w_p\otimes w_p-h\otimes h$, que pertenece a $p(\Gamma\otimes\Gamma)$. La lista nueva pierde a lo sumo un rango. Para $a=b-1\ge1$ filas independientes de ella tomamos el producto exterior. Su norma es por lo menos $P^a$ y, por multilinealidad, a lo sumo
$$
              R^{2a}+a e^{4x} R^{2a-2}.
$$
En efecto, se puede usar como máximo una vez el vector común. Como $P/R^2\gg L^{1/2}$ y $a\le T$, tomando logaritmos se obtiene $b\ll x/\log L$. En esta normalización el coste real de cada fila tensorial es $R^2$ y no $\sqrt a\,R^2$ como daría una cota por entradas. Las condiciones de rango y concentración obtenidas aún admiten en principio familias sobre curvas. No se deduce una mejora incondicional para el déficit en el 312.

## 6. Afinamiento por el segundo momento

Se puede sustituir $n\gg D/L^{5/4}$ por
$$
                    n\gg W/\log L\ge D/(L^{1/4}\log L).
$$
En dimensión $k=n-1$ considerar la matriz
$$
          M=\frac1T\sum_p(v_p-\bar v)(v_p-\bar v)^\top
                     +e^{-2x}\bar v\bar v^\top.
$$
Es definida positiva porque los $v_p$ generan. Su traza es $O(R^2)$ por §3. Para $u\ne0$ de la red dual de $\Lambda$ afirmamos $u^\top M u\ge c^2W^2$ con c absoluto pequeño. De otro modo los enteros $r_p=u^\top v_p$ son múltiplos de p y se sitúan salvo $T/4$ de ellos en un intervalo de radio $2cW$ centrado en su media, de módulo menor que $e^xcW$. Si el intervalo no contiene cero, la cuenta de divisores de proyecciones §4 da a lo sumo $(4cW+1)3x/L<3T/4$ de ellos. Si contiene cero, la media tiene módulo a lo sumo $2cW$, pero al menos uno de los $r_p$ tiene módulo $\ge P$. Así la desviación cuadrática media es al menos $(P-2cW)^2/T$, contradicción pues $P/(W\sqrt T)\to\infty$ por $W\ll D$ de §2 y $T=WD$.

Por el empaquetamiento de bolas de radio $cW/2$ en $M^{1/2}\Lambda^*$,
$$
       (cW/\sqrt k)^k\le\frac{\sqrt{\det M}}{\det\Lambda}
                \le\frac{(C R/\sqrt k)^k}{\det\Lambda}.
$$
Para el primer lado basta inscribir el cubo y para el segundo usar la traza. Luego $2^d\le\det\Lambda\le (C R/(cW))^k$. Como $R/W\ll L^{3/8}$ y $d\gg W$, se sigue la mejora.

**Actualización posterior.** [El lema de potencias](potencias.md) excluye ahora la familia de §1. [Aplicación a todos los umbrales](quintos.md). El análisis de esta nota mantiene por separado los pasos previos utilizados.

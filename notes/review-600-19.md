# Revisión de la ganancia espectral del primer salto en 600

29 de diciembre de 2026 UTC. Contrasté [espectro](600/espectro.md) en la formulación que incluía $c_\eta p^3/\log(e/p)-4m^{-1/2}$. No encuentro un error. Propongo además dos sustituciones que dejan una ganancia $c'_\eta p^3$ para m suficientemente grande.

## Control de la prueba original

1. En el caso irregular, $D\le2p$ y el signo centrado tiene media cero y valor absoluto a lo sumo dos. La contribución lineal vale $2auD$ y la pérdida cuadrática a lo sumo $4pu^2$, aun sin suponer grados acotados. Con la u elegida queda al menos $uD\gg_\eta p^3$.
2. El recorte elimina a lo sumo $10mD/p$ vértices. Su suma de grados se acota por $mp$ veces su número más $m^2 D$. La pérdida de densidad sin renormalizar no supera $22D$ y volver a dividir por $b^2$ da el margen $50D$. El promedio sobre H de la alteración de grado debida a los vecinos eliminados cuesta a lo sumo $11D/b^2$. Sumando la desviación original, el cambio por el tamaño de H y $|p-q|$ se obtiene el margen $100D$. Con $b\ge1-10^{-7}$ y $|p-q|\le5\cdot10^{-7}p^2$ las tres cotas posteriores son válidas.
3. La matriz de incidencia usa todos los triángulos originales, aun los que tocan el conjunto retirado. La restricción da $T\succeq-1.1mp/(2Mq) I$. Perder los testigos de algunas aristas no crea un problema. La media de $s_i/q$ es uno y su desviación absoluta no supera uno punto a punto, por lo que el segundo momento de esa desviación no supera $D'/q$. El término cruzado de la descomposición con la constante es a lo sumo $\|K\mathbf1\|$ veces la norma al cuadrado, suficiente para $-0.57$. Confirmé la traza cúbica por $\operatorname{tr}(T^2P)=1+\|K\mathbf1\|^2$ y $\operatorname{tr}(TP)=1$.
4. La comparación en aristas va en el sentido necesario. La media de $MQ_{ij}$ allí es a lo sumo $-1+1/(Mq^2)$, de modo que la media de sus cuadrados es al menos 0.99. En la primera rama $K_+^2\preceq K^2$ y $\|K_+\mathbf1\|\le\|K\mathbf1\|$ por la descomposición espectral, sin monotonicidad de entradas. En la segunda rama $0.5\cdot0.1+0.57\cdot1.101<0.68$. Las identidades con $\operatorname{tr} K^4$ usan $M^2$ al promediar sobre todas las parejas ordenadas, diagonal incluida. La covarianza es positiva por el producto tensorial indicado.
5. La recenterización del gaussiano cuesta a lo sumo $2D'$ en esperanza. Con varianza a lo sumo cuatro cada cuarto momento es a lo sumo 48. Al truncar, el error cuadrático tras proyectar sobre media cero no aumenta. La pérdida posterior se acota por $12\sqrt{10}\exp(-L^2/32)=12\sqrt{10}(q/e)^{12.5}<0.001q^2$. No se necesita acotar simultáneamente todos los gaussianos antes de truncar. El ajuste del orden en la versión original es válido en esperanza y en cada realización la multiplicidad del tercer vértice da exactamente el número de testigos.
6. El ejemplo ternario da un tercer vértice único coordenada a coordenada. Su grado $2^k$ y $3^k>m/3$ dan $p\gg m^{\log_3 2-1}$, suficiente para $mp^2\ge1000$ eventualmente. Por sí sola esta última cota no garantiza que la ganancia escrita originalmente sobrepase $4m^{-1/2}$. El enunciado original con ese error sí se prueba. El siguiente cambio permite absorberlo sin otro antecedente.

## Ajuste determinista del orden

Dados pesos $w_i\in[1,2]$ de suma entera n, si dos fraccionarios i,j no son adyacentes, modificar $(w_i,w_j)$ por $(t,-t)$ hasta un extremo del intervalo factible elegido para no disminuir $w^tAw$. Se puede porque la forma restringida es afín. Se fija al menos un peso integral. Cuando ya no haya tal par, el soporte fraccionario es una clique de tamaño a lo sumo tres, pues $K_4$ contradiría el testigo único. Un fraccionario aislado es imposible por la suma prescrita. Bastan a lo sumo dos ajustes más. Elegir en cada uno el extremo que deje no negativo el término lineal, perdiendo a lo sumo $2t^2\le2$. Quedan multiplicidades enteras con pérdida total a lo sumo cuatro en aristas orientadas. Normalizada por $n^2$ cuesta a lo sumo $4m^{-2}=o(p^3)$ ya por $mp^2\ge1000$.

## Eliminar el logaritmo mediante signos

Usar las mismas matrices R del apartado 3. Denotar por $\operatorname{av}$ el promedio sobre todas las parejas y por $\operatorname{av}_e$ el promedio en aristas orientadas. Para cualquier vector X,
$$
  \langle X,KX\rangle=(\operatorname{av}_e-\operatorname{av})(X_iX_j).
$$
Tomar gaussianos centrados de covarianza $R/4+\operatorname{diag}(1-R_{ii}/4)$, positiva con diagonal uno. Si S son sus signos, entonces
$$
  \mathbb E S_iS_j=(2/\pi)\arcsin(R_{ij}/4)\qquad(i\ne j).
$$
En efecto se realizan dos gaussianos como proyecciones de un gaussiano plano estándar en dos direcciones de ángulo $\arccos(R_{ij}/4)$. Por simetría angular los signos difieren con probabilidad igual al ángulo dividido por $\pi$. Al sustituir la fórmula en todas las entradas y corregir la diagonal, la pérdida en el criterio es a lo sumo $1/M\le q^2/900$. Para $|x|\le1/4$ se tiene $|\arcsin x-x|\le x^2$, y para $0\le x\le1/4$ se tiene $x\le\arcsin x\le1.1x$, por integración de la derivada. Las entradas de R tienen módulo a lo sumo uno por semidefinitud y diagonal.

**Primera rama.** Escribir $U=\operatorname{tr}K_+^3\ge0.1$. El término lineal antes de multiplicar por $2/\pi$ da $qU/12$. Además
$$
 \operatorname{av} R_{ij}^2=\frac{q^2}{9}\operatorname{tr} K_+^4\le q^2 U/3
$$
por $\|K\|_{\rm op}<3$. El promedio en aristas es a lo sumo $1/q$ veces el promedio total para esos cuadrados. El coste del error de arcoseno antes del mismo factor es por tanto a lo sumo $qU/24$. Así
$$
 \mathbb E\langle S,KS\rangle\ge(2/\pi)qU/24-q^2/900>0.001q.
$$
Restar la media de S cuesta a lo sumo $2D'/q\le4\cdot10^{-6}q$ pues $|S_i|=1$, $|\bar S|\le1$ y $\langle\mathbf1,K\mathbf1\rangle=0$.

**Segunda rama.** Aquí R tiene entradas no negativas. Por el control de las dos medias de la nota,
$$
 \mathbb E\langle S,KS\rangle\ge
   (2/\pi)(0.99-1.1\cdot0.68)q^2/36-q^2/900>0.002q^2.
$$
Además $\mathbb E\bar S^2\le(2/\pi)1.1\cdot0.68 q^2/36+q^2/900\le q^2$. En esta rama restar la media cuesta en esperanza a lo sumo $2q(D'/q)=2D'$ por Cauchy.

En los dos casos alguna realización de $h=(S-\bar S\mathbf1)/2$ satisface $|h_i|\le1$, $\bar h=0$ y $\langle h,Kh\rangle\ge c q^2$ con c absoluto positivo. Se conserva la restricción de $n/m$ en el intervalo interior. Con el ajuste determinista anterior esto da
$$
                 y_3(n)\ge y_2(m)+c'_\eta y_2(m)^3
$$
para m suficientemente grande. No proporciona una comparación a orden idéntico ni la convergencia del cociente.

# Una clase de masa positiva y retornos locales de la discrepancia

31 diciembre UTC. [Antecedentes](nuevo.md). Los rótulos pueden variar con el corte N.

## 1. Objetivo en una clase

Sea $C_N\subseteq\mathbb N$, con límite μ de la ley de
$X=(1_{C_N}(x+t))_{t\in\mathbb Z}$, para x muestreado en $[1,N]$ con pesos proporcionales a $1/x$ y N en una subsucesión. Se prolonga por ceros. Supongamos $\delta=\mu(X_0=1)>0$. Basta **una** de las dos hipótesis siguientes:

* La probabilidad condicional del uno dado el pasado remoto pertenece al espectro puntual, como en [retornos §8](retornos.md).
* La ley es totalmente ergódica y débilmente mezclante sobre Kronecker en todas las potencias no nulas como en [cuatro §1](cuatro.md).

Para $\alpha\in\mathbb R$ arbitrario, $K,Q\in\mathbb N$ positivos y $\eta>0$, hay enteros $k>K$, $k\equiv1\bmod 2Q$, $|b-(k-1)\alpha|<\eta$ tales que
$$
                   x,\quad x\pm(k-1)/2,\quad kx+b
                      \ \in C_N                                      \tag{1}
$$
con probabilidad de limsup positivo en la subsucesión. Sólo se exige **una clase**.

En las pruebas citadas los cambios afines y traslaciones de una paleta se efectúan todos con el **mismo N**. Los costes de los extremos en las medias logarítmicas van a cero para cualquier número finito de transformaciones fijas. Las leyes conjuntas existen en una subsucesión ulterior por compacidad.

En [retornos §6](retornos.md) se llama bueno a i sólo cuando $C_i=1$ y $U_i(1)\ge t$, con $C_i$ allí el símbolo observado. La probabilidad es al menos $\delta-t-\tau-\rho$ por la definición de pronóstico y el ajuste de §8, tomando τ como cota del error de redondeo en media y ρ la del transporte. Vale lo mismo en cuatro con el pronóstico de Kronecker. En (7) sólo se cuenta el color uno. De no haber pareja, se tendría
$$
 \delta-t-\tau-\rho \le (M+1)/(J+1)+1/(Mt^4)+4J^2\epsilon/(M^2t^4).
$$
Se elige $t<\delta/8$, después M y J grandes, y finalmente ε, τ, ρ pequeños en el orden de esas pruebas. Esto es imposible. Para irracionales está todo justificado por retornos §9 o cuatro §§6–7. Damos una alternativa por primos que trata también el caso racional. No se requiere que k sea primo.

## 2. Transferencia con primos

Se pueden elegir los multiplicadores m entre primos en bandas diádicas $[L,2L)$, $m\equiv1\bmod 2Q$ y con los recortes de frecuencias y α de retornos §4. Cada banda suficientemente grande retiene $\gg L/\log L$ primos, con constante que depende de los datos fijos. En efecto tras separar la base racional y despejar denominadores como en retornos §2, basta una progresión reducida $m\equiv1\bmod B$ y un entorno del origen en el toro de fases independientes de $(m-1)/B$. Se aplica PNT en progresiones y equidistribución de fases lineales irracionales en primos en esa progresión por Vinogradov y el criterio de Weyl, por ejemplo [Richter §2.3](https://arxiv.org/pdf/2507.00515). Si α es racional se incluye el denominador en B.

En cada banda tomar ley uniforme sobre el conjunto retenido $S_L$ y combinar bandas con pesos proporcionales a $|S_L|/L$. La suma $Z=\sum_L |S_L|/L$ se puede hacer arbitrariamente grande con un número finito de bandas arbitrariamente lejanas. Si $\pi_m=1/(ZL)$ es la probabilidad individual, la densidad W de retornos §2 tiene media uno y varianza
$$
              \sum_m \pi_m^2(m-1)\le 2/Z
$$
en el límite logarítmico, pues dos congruencias con módulos primos distintos son independientes. Sirven cualesquiera residuos $b_m$. En particular en el argumento de entropía de retornos sólo cambia la transferencia. Cada $|S_L|$ es tan grande como se necesite y en (6) no se pide densidad inferior positiva.

## 3. Potencias de primos y el argumento cuadrático

En la segunda hipótesis hay que conservar las medias **en el orden de cuatro §7**. Dos precisiones bastan.

Primera. En (1) de cuatro la media de las normas sigue tendiendo a cero con el índice sustituido por $(p-1)/2$ para p primo impar. En la demostración por el cuadrado relativo basta la media escalar de los cuadrados de norma. Para todos los enteros de cada progresión fija del índice original se anula esa media por el mismo argumento de Bergelson y Leibman. Pasar a los primos por [Frantzikinakis, Host y Kra, proposición 3.6](https://arxiv.org/pdf/1009.1484#page=10). En detalle, si S es el desplazamiento en el cuadrado relativo, añadir un bit uniforme y usar su raíz
$$
               V(z,0)=(z,1),\qquad V(z,1)=(Sz,0).
$$
Usar los polinomios $2p_i((x-1)/2)$ cuando tengan coeficientes enteros. En general se usa la raíz de orden D potencia de dos que despeje todos los coeficientes en $D p_i((x-1)/2)$, por el mismo ciclo de D pisos, y funciones que ignoran el piso. Para x impar resultan las potencias originales en la base. Con $W=\prod_{p\le w}p$ y r reducido, $Wn+r$ es impar para w grande. La media ordinaria de los productos integrados tiende a cero en cada una de esas progresiones. La proposición permite reemplazar el peso uno por $\phi(W)\Lambda'(Wn+r)/W$ con error que se anula cuando primero crece N y luego w, uniforme en r. Aquí $\Lambda'(p)=\log p$ en primos y cero fuera. Promediar las clases, retirar los finitos primos no coprimos y usar sumación parcial. Esto da el límite requerido, que también vale en bandas diádicas y, para cantidades no negativas, en cada recorte de proporción positiva entre los primos de la banda.

Segunda. La última banda de m del paso j en cuatro §7 puede ser dispersa. En (2) de cuatro tomar como w de n la indicadora del recorte de primos $2n+1$ de esa banda dividida por su proporción entre los impares. Su máximo A es $O(\log L)$ para los recortes fijados. No se precisa aproximación trigonométrica. Conservar los pesos en las dos diferencias. En la primera sale $w(n+h)\overline{w(n)}$, que queda dentro de la media de B. En la segunda el peso de C es una segunda diferencia multiplicativa de w de módulo a lo sumo $A^4$. En (3) de cuatro los dos términos de borde y diagonal se pagan con $A^2$ la primera vez y $A^4$ la segunda, usando $H=U=\lfloor L^{1/2}\rfloor$. En el cuadrado final de la norma las tres diagonales cuestan $O(A^8/L)$. Con L, n, n', h, u fijos, todo lo demás tiende a cero por el párrafo anterior en los límites sucesivos en P y en R de cuatro §7. Los pesos no dependen de esas dos variables. Por tanto tras Cauchy los costes que quedan se anulan al crecer L. En la versión de un solo centro de cuatro §5 basta pagar $O(A^2/L)$ por la única diagonal.

Así funcionan también las tres bandas de primos. Todas las exigencias se imponen simultáneamente como al final de cuatro §7. La banda en la variable más externa se elige grande después de fijar sus recortes. Las interiores se eligen después y sus recortes pueden depender de la lista finita ya elegida.

## 4. Coordenadas distintas en cada intervalo

Sea $a_n$ una lista estrictamente creciente de enteros positivos. Fijados $s>0,c\in\mathbb R$, para cada corte X se permite dividir $[1,X]$ de **índices** en intervalos I de longitud mínima tendente a infinito. En cada uno fijar libremente un entero $b_I$ y un origen real para la primitiva F. Para cada $n\in I$ imponer
$$
                  F_n-F_{n-1}=a_n-s(n+b_I)-c.
$$
Cada I tiene su propia F, incluso en el punto fronterizo compartido. Supongamos que en una subsucesión de X hay marcas n en dichos intervalos, con $a_n\le X$, tales que
$$
          |F_n|,\ |F_{n-1}|\le B,\qquad \sum_{n\ \mathrm{marcado}}1/a_n
                          \gg\log X                                  \tag{2}
$$
para B fijo. Por palomar en una partición fija, restringir a una misma celda de diámetro menor que $1/8$ en cada variable y conservar (2) tras otra subsucesión. Formar $C_X$ con los enteros positivos $x=n+b_I$ de esas marcas. Se puede incluso restar una subfamilia, siempre que conserve (2).

Si algún límite logarítmico de este indicador cumple una de las dos condiciones espectrales de §1, la lista tiene colisiones en longitudes fijas arbitrariamente grandes, incluso $1\bmod 2Q$ para cada Q prescrito, con densidad logarítmica superior positiva de comienzos medida en **valores** $a_u$.

En efecto $|a_n-sx-c|\le 2B$. Cada x corresponde a un número acotado de índices por crecimiento, y se conservan pesos comparables salvo un número acotado de valores iniciales. El corte en x puede cambiar de $X/s+O(1)$ a X con coste $O_s(1)$ en la suma armónica, por lo que la masa límite es positiva. Aplicar (1) con $\alpha=c/s$ y $s\eta<1/4$.

Para cada x hallado tomar un representante n. Si $x'=x\pm(k-1)/2$ con marca $n'$, entonces
$$
            |n'-n|\le |a_{n'}-a_n|\le s(k-1)/2+4B .
$$
Salvo un coste $o(\log X)$ estos tres índices están en un mismo I. En efecto los índices a distancia acotada de las fronteras tienen ese coste aun con peso $1/n\ge1/a_n$ por la separación mínima. Luego $n'=n\pm(k-1)/2$ exactamente. Sean u,v esos dos extremos y j representante del objetivo $y=kx+b$, quizá en otra isla. Se tiene
$$
 \sum_{\ell=u}^v a_\ell-a_j=s((k-1)\alpha-b)
                       +(F_v-F_{u-1})-(F_j-F_{j-1}).
$$
Los dos primeros valores de F de la diferencia se leen en I y los otros en la isla de j. La celda común da diferencia total de módulo menor que uno, luego nula. La positividad y $k>1$ fuerzan $j>v$. Para los pesos de los comienzos basta que $a_u\asymp x$ para x grande y que distintos x dan distintos u.

## 5. Basta que la discrepancia vuelva con frecuencia positiva

Una hipótesis que produce (2) es la siguiente. Sean $E_n=\sum_{i=1}^n(a_i-si-c)$. Para una constante D pedir
$$
  \limsup_{H\to\infty}\limsup_{X\to\infty}
    \frac1{H\log X}\sum_{\substack{1\le h\le H,\ n\ge1\\a_{n+h}\le X}}
        \frac{1_{|E_{n+h}-E_n|\le D}}{a_{n+h}}>0.                \tag{3}
$$
Se sigue necesitando la hipótesis espectral sobre las marcas obtenidas. Si $a_n\ll n$, se puede usar en (3) el peso $1/n$ y corte $n\le X$ por comparación para H fijo.

Tomar sucesivamente H grande y X arbitrariamente grande según H con cociente acotado inferiormente. Dividir los índices en bloques de longitud $2H$ con fase aleatoria uniforme, fundiendo los incompletos con los contiguos. Cada pareja permanece en un mismo bloque con probabilidad al menos media. Fijar una partición conservando al menos esa fracción en peso. En cada bloque elegir un origen $E_n$ entre las primeras coordenadas con el mayor peso de segundas coordenadas asociadas, ignorando el bloque si no hay ninguna. Como hay a lo sumo $6H$ opciones de primera coordenada, las segundas elegidas conservan en total peso $\gg\log X$. Para ellas $F_t=E_t-E_n$ tiene módulo a lo sumo D, usando $b_I=0$.

Retirar de las marcas las que no tengan tanto una anterior como una posterior de la misma selección y en el mismo bloque a distancia a lo sumo R, donde R es una constante grande. Las que fallan por delante son R-separadas dentro del bloque y lo mismo para las que fallan por detrás. Su peso es $O(1+\log X/R+\log X/H)$ usando $1/a_t\le1/t$, pues en cada tramo inicial de longitud L hay $O(1+L/R+L/H)$ de ellas. Se conserva una fracción positiva. Para una marca t restante sean l y r sus dos vecinas originales. De los promedios de $a_i-si-c$ en $(l,t]$ y $(t,r]$, ambos de módulo a lo sumo $2D$, se deduce
$$
                     |a_t-st-c|\le2D+sR
$$
por monotonía de los $a_i$. Por tanto $|F_{t-1}|\le3D+sR$ y (2) se cumple en una sucesión diagonal de cortes.

## 6. Muchas longitudes en un número finito de copias de los primos

Tanto en §1 como en §4 hay $\lambda>0$ y un conjunto finito $\mathcal D$ de enteros positivos libres de cuadrados y congruentes a uno módulo $2Q$ tales que
$$
   \liminf_{V\to\infty}\frac1{\log\log V}
      \sum_{\substack{p\le V\ \mathrm{primo}\\ \exists D\in\mathcal D:\ Dp\in G_\lambda}}
                      \frac1p>0.                                \tag{4}
$$
Aquí $G_\lambda$ son las longitudes k permitidas de (1) con limsup de probabilidad al menos λ, o en §4 las longitudes de colisión con limsup de peso armónico de comienzos en valores $a_u\le X$, dividido por $\log X$, al menos λ. En particular las longitudes con colisión frecuente tienen serie recíproca divergente. No se concluye que las longitudes mismas sean primas.

En efecto la contradicción de §1 tiene un margen fijo. Sin suponer la ausencia de acierto, en la cuenta se puede añadir al número esperado de índices buenos la cota de error en el miembro derecho
$$
       \sum_{i<j}\Pr(E_{ij}=(1,1),\,C_i=C_j=1)
$$
con la notación de retornos. Cada aparición buena con selección y algún acierto se cobra a una de esas parejas. Por tanto la suma supera una constante positiva fijada antes de escoger las bandas, aun disminuyendo ρ cuanto se desee. Para cada pareja, fijados los pasos posteriores a i, la probabilidad tras promediar los pasos hasta i es a lo sumo la de (1) con $k=R_{ij}$ y el correspondiente b, más ρ en el límite, por la transferencia hasta i. Se evalúa (1) con x inicial ordinario de ley logarítmica. No se divide por la pendiente de ninguna aplicación anterior. En §4 la transferencia desde esos x a comienzos de colisiones conserva un factor uniforme, por ejemplo al menos $1/(2s)$, pues $a_u=sx+O_k(1)$ inyectivamente, y el recorte en X cuesta masa normalizada nula para cada k fijo.

Si falla (4), fijar λ suficientemente pequeño respecto al margen anterior dividido por el número de parejas, con el ajuste del factor en §4 y ρ aún menor. Al preparar inversamente el paso $i+1$ ya se conocen todos los posibles productos D de los pasos $i+2$ a j para cada $j>i$, incluyendo el producto vacío. Las bandas de niveles distintos se toman disjuntas, luego esos D sirven como lista de (4). Elegir las bandas diádicas consecutivas del paso $i+1$ desde el mínimo requerido hasta un corte V arbitrariamente grande en que la suma de (4) sea $o(\log\log V)$ para esa lista, tomando sólo bandas completas. Por §2 el normalizador Z es $\gg\log\log V$ una vez fijados los recortes y el inicio. Se satisfacen todas las estimaciones anteriores y la probabilidad de escoger un primo con algún $Dp\in G_\lambda$ es arbitrariamente pequeña, pues $\pi_p\le 2/(pZ)$. Así se hacen pequeñas todas las probabilidades de acierto en el párrafo anterior, contra el margen fijo.

Si α es irracional de exponente finito, las bandas de [retornos §2](retornos.md) permiten incluso exigir que $\bigcup_{D\in\mathcal D}\{m:Dm\in G_\lambda\}$ tenga densidad natural inferior positiva, quitando la exigencia de que D sea libre de cuadrados. En caso contrario se obtienen tantas bandas arbitrariamente lejanas como se desee, cada una con $o(L)$ enteros en esa unión. Basta tomar por L el piso de la mitad del corte de baja densidad. Para cada recorte fijado se conservan $\gg L$ candidatos iniciales por banda y la probabilidad de tomar uno en la unión se hace arbitrariamente pequeña. Se promedian las bandas como en retornos para conservar también la estimación cuadrática de la transferencia. Como la lista es finita, esto implica densidad natural inferior positiva del propio $G_\lambda$.

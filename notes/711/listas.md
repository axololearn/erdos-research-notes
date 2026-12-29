# Los índices no se pueden predecir con listas cortas tras trasladar cada progresión

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-27.md). Se precisó que los vectores del lema son enteros. Se extiende [sincronía](sincronia.md) a subconjuntos arbitrarios de densidad positiva, con un número fijo mayor de proyecciones.

## Dos resultados previos

Sea $\alpha_0=1.67513\ldots$ la mayor raíz de $x^3-4x+2$ y fijemos $\alpha_0<\alpha<2$. Escribir $\gamma=\alpha-1$.

* Usamos [Katz y Tao, definición 3.1 y teorema 4.1](https://arxiv.org/pdf/math/0102135#page=6), en la formulación con pendientes racionales de [Tao, §1.1, pp. 1–3](https://arxiv.org/pdf/2511.15135#page=1). Hay un entero fijo $s\ge1$ tal que para cualquier conjunto finito de pares de enteros $(a,u)$ donde todas las proyecciones $a+ju$, $0\le j\le s$, tienen a lo sumo N valores, u toma $O_\alpha(N^\alpha)$ valores. En efecto, se dispone de un conjunto finito de formas racionales $cA+dB$, con $c+d\ne0$, que permiten acotar la proyección $B-A$ con ese exponente. Sustituir $A=a+\lambda u,\ B=a+(\lambda+\mu)u$, con $\mu>0$ entero tal que todos los $\mu d/(c+d)$ sean enteros y $\lambda$ entero que traslade esos índices al intervalo $[0,s]$. Las proyecciones de entrada son múltiplos no nulos de las indicadas, y la salida es $\mu u$.
* Usamos el [teorema de Szemerédi, enunciado por Tao como teorema 1.2](https://arxiv.org/pdf/math/0405251#page=2). Para todo $\delta>0$ fijo, un subconjunto de $[0,K)$ entero de cardinal al menos $\delta K$ contiene $\gg_{\delta,s} K^2$ progresiones de índices $i,i+d,\ldots,i+sd$ con d positivo cuando K es suficientemente grande. Para ver el recuento, fijar una longitud B que garantice una progresión de $s+1$ términos a densidad $\delta/2$. Para cada $1\le t\le\delta K/(10B)$, considerar todos los segmentos de B términos con paso t en $[0,K)$. Se cuentan al menos $B(\delta K-2Bt)\ge0.8B\delta K$ pertenencias al subconjunto, sumando sobre los segmentos y usando los puntos alejados de los dos extremos. Hay a lo sumo K segmentos y por tanto $\gg_\delta K$ con densidad al menos $\delta/2$. Cada uno contiene una de las progresiones buscadas. Las posiciones de su primer y segundo término dentro de un segmento determinan t y el comienzo del segmento, así que cada progresión se cuenta a lo sumo $B^2$ veces.

## Versión densa del lema de sincronía

Para un conjunto finito $W\subseteq\mathbb Z^2$ de V puntos, de diámetro a lo sumo $L^C$ en la primera coordenada con C fijo, tomar J progresiones de longitud $L^\epsilon\le K\le L$, con vectores enteros $(p,h)$, p distintos y h fijo no nulo. Basta que cada una tenga al menos $\delta K$ puntos en W, con $\delta,\epsilon>0$ fijos. Entonces
$$
                       JK\le V(1+V/K^2)^\gamma L^{o(1)}.              \tag{1}
$$
No hace falta que los p sean primos. Si $J=0$ es inmediato.

Suprimir secciones b con más de $2V/(\delta K)$ puntos, donde b es la segunda coordenada. Cada progresión conserva al menos $\delta K/2$ puntos en W. Por el recuento anterior hay en total $\gg J K^2$ progresiones de índices de longitud $s+1$ en las partes conservadas. Para $1\le d\le K$, escribir $m_d(b,r)$ para el número de puntos conservados de segunda coordenada b y primera coordenada congruente a r módulo d. En las progresiones de índices con un d fijo, agrupar por $(b,r)$ inicial. En cada grupo las primeras coordenadas tienen la forma $a+jdp$ para $0\le j\le s$. En particular pertenecen a las secciones $(b+jdh,r)$, y en el grupo el valor de $dp$ determina la progresión original y b determina el índice inicial. La desigualdad de proyecciones con $u=dp$ acota el número de registros del grupo por
$$
                O_\alpha\left(\Big(\sum_{j=0}^s m_d(b+jdh,r)\Big)^\alpha\right).
$$
Sumar sobre las clases, usar convexidad y dividir la suma en d por K. Resulta
$$
                  JK\ll \mathbb E_d \sum_{b,r}m_d(b,r)^\alpha .
$$
El promedio es uniforme sobre los K valores de d. El primer momento es a lo sumo V y el segundo a lo sumo $V+L^{o(1)}V^2/K^2$ por la cuenta de divisores de diferencias distintas de cero en una sección, igual que en [sincronía](sincronia.md). Interpolar con Hölder en la medida conjunta de $d,b,r$ concluye (1). ∎

## Predicción en una obstrucción a Hall

Tomar M progresiones de longitud L con pasos enteros distintos p e inicios arbitrarios $a_p$, dentro de una ventana de diámetro $L^{O(1)}$, con unión U de tamaño a lo sumo M. Sea $M=L^{a+o(1)}$ con $2\le a<2+1/\gamma$. Para cada p elegir un desplazamiento entero $s_p$ y un multiplicador entero no nulo $h_p$, arbitrarios, con a lo sumo $L^{\theta+o(1)}$ valores distintos del multiplicador, $\theta\ge0$ fijo. Una incidencia de índice i ocupa $x=a_p+i p$ y recibe la etiqueta $b=s_p+h_p i$.

**Teorema.** Si $\lambda\ge0$ es fijo y
$$
                   \alpha\lambda+\theta+\gamma(a-2)<1,                \tag{2}
$$
ninguna elección de listas $B(x)$ de a lo sumo $L^\lambda$ etiquetas por posición puede acertar $b\in B(x)$ en una proporción positiva de las ML incidencias para L arbitrariamente grande. El coste es $o(ML)$ aciertos, uniforme en los desplazamientos, multiplicadores y listas, para un límite dado en la cantidad de multiplicadores.

En efecto, si hubiera al menos $2\delta ML$ aciertos para una constante $\delta>0$, al menos $\delta M$ progresiones tendrían $\delta L$ aciertos o más. Aplicar (1) con $K=L$ a cada valor de h, sobre
$$
                        W=\{(x,b):x\in U,\ b\in B(x)\}.
$$
Se tiene $V\le M L^\lambda$. Sumando en h y usando $a\ge2$ se obtiene
$$
            \delta ML\le M L^{\theta+\gamma(a-2)+\alpha\lambda+o(1)},
$$
en contradicción con (2). ∎

Así, para $M=L^{3+o(1)}$, incluso después de elegir un origen y un sentido independientes en cada progresión, las listas de longitud $L^\lambda$ aciertan en una fracción $o(1)$ siempre que
$$
                         \lambda<2/\alpha_0-1=0.1939\ldots .
$$
En efecto, se puede elegir $\alpha>\alpha_0$ suficientemente próximo y hay sólo dos multiplicadores. Para una incidencia uniforme, si X es la posición y T la etiqueta, esto implica también
$$
                    H(T\mid X)\ge(2/\alpha_0-1-o(1))\log L .
$$
Basta poner en cada lista las etiquetas de probabilidad condicional mayor que $L^{-\lambda}$, estimar la entropía sobre los fallos y dejar subir $\lambda$ al límite. El resultado no implica uniformidad ni independencia de índices en distintas incidencias.

## Ajuste de la recuperación por el mismo módulo

Como aplicación a [sincronía](sincronia.md#aplicación-a-un-único-módulo-para-el-paso-y-la-posición), (1) con $\delta=1$ permite sustituir $3/4$ por $\gamma$ en el lema anterior. La misma descomposición por longitudes da el resultado allí para
$$
       \gamma(1+\eta)+(2+\gamma)\beta<1,\qquad
       \rho=\frac{1-\gamma(1+\eta)-(2+\gamma)\beta}{1+2\gamma}.
$$
En efecto el exponente de L junto a M para los tramos largos es $2\beta+\gamma(1+\eta+\beta+2\rho)=1-\rho$. Se conservan los requisitos $0\le\eta$, $\beta>0$ y las demás hipótesis sobre primos, inicio y ventana. La prueba con todas las posiciones disponibles no precisa Szemerédi porque se pueden elegir directamente los índices en una progresión completa.

# Una tasa común para las dos densidades

30 de diciembre de 2026 UTC. Se puede extraer de [planos](planos.md) y [alturas](alturas.md) una constante absoluta $c>0$ tal que
$$
           M(x)+G(x)\ll \frac{\pi(x)}{(\log\log x)^c}.              \tag{1}
$$
Usamos las letras M y G de McNew en (1). En las estimaciones de entropía M seguirá siendo el parámetro de alturas. El exponente no se ha calculado numéricamente, porque la contracción de planos se obtuvo por compacidad.

## 1. Selección por aumento de densidad

Sean B y $\nu$ las constantes de planos §2. En $N\le n<2N$ escribir
$$
 Y=\log\log N,\qquad
 J=\left\lfloor\frac{\log Y}{4\log100}\right\rfloor,\qquad
 c=\frac{\nu}{32\log100},\qquad
 \alpha=Y^{-c}.
$$
Suponer al menos $2\alpha N$ centros de uno de los dos tipos. Tomar las escalas $L_j$ de planos §3, ahora con ese J. En particular
$$
 \beta_0\ge \tfrac12Y^{-1/4},\qquad
 \log L_0\ge \exp(.49Y^{3/4}).
$$
En el caso de los buenos retirar los centros con longitud de imagen grande exactamente como en alturas §4. Se descartan también los índices de la cola sobrante al partir en celdas de longitud $L_J$. A todos los niveles $0\le j\le J$ retirar los centros que estén en celdas donde la variación total exceda $L_j\log^3N$. Esto cuesta $O((1+J)N/\log^2N)$ en total, por lo que quedan al menos $\alpha N$ centros.

Elegir una celda de longitud $L_J$ con densidad al menos $\alpha$ de los centros restantes. Si en la celda actual de longitud $L_j$ con densidad d hay más de una fracción $\nu$ de subceldas de longitud $L_{j-1}$ con densidad inferior a $d/2$, pasar a una subcelda de densidad al menos $(1+\nu/2)d$ por promedio. Como $\alpha(1+\nu/2)^J>1$ para N grande, se termina en algún nivel $j\ge1$. En él al menos $(1-\nu)R$ subceldas están activas con los umbrales de planos y alturas, incluso con densidad $\ge\alpha/2$ en cada una y con el control de variación a ambas escalas.

La contracción hasta el descendiente I tiene constantes absolutas, incluidas las del apartado adicional de variación de alturas §4. En consecuencia, para el caso estricto la prueba por Roth sigue igual, ya que
$$
 \log(SE)\ll\log L_{j-1}+\log\log N\ll(\log L_j)^{1/100}
           \ll(\log |I|)^{1/100}.
$$
Para el multiplicativo tenemos $T=S|I|$ y una fracción $\gg\alpha$ de etiquetas en el grupo. La separación en $\gg_\alpha T$ posiciones para acotar la pendiente se puede tomar $\gg\alpha T\gg E$.

## 2. Coste cuando la masa inicial tiende a cero

Fijar $\sigma$ un múltiplo absoluto suficientemente pequeño de $\alpha$. Se cumple $\sigma^{-1}=M^{o(1)}$, pues $M=(\log T)^{1/30}$ y $\log\log T\gg Y^{3/4}$. Verificamos que las selecciones de alturas son uniformes en este rango.

En alturas §2 la primera alternativa da separación media absoluta de orden al menos $\sigma^2$. En la segunda, al reemplazar H por su media, (2) es $\gg\sigma^3$ pues $\epsilon=o(\sigma^3)$ y ambas masas son al menos $\sigma/8$. El promedio original es cero y los productos están acotados por uno en valor absoluto. Así, para una fracción $\gg\sigma^3$ de t se tiene correlación normalizada $\gg\sigma^3$ tras Parseval. El coste de promediar en la última escala es $O(\epsilon+\eta)$, por lo que la separación media final es $\gg\sigma^6$.

En §3 el potencial gana por paso $\gg\sigma^{12}$, pues el término lineal de error es $O(M\epsilon/\sigma)=o(\sigma^{12})$. El número de pasos es $O(M/\sigma^{13})\le M^2$ para M suficientemente grande. Por tanto el rango es $\le M^2$ y el logaritmo del inverso del radio es $O(M^2\log M)$. En §5 aún se tiene
$$
       \log q\ll M^2((\log T)^{1/4}+M^2\log M)=o(\log T).
$$
El promedio sobre la progresión pierde $O(\epsilon)=o(\sigma)$. Al final la suma de los inversos de los primos de criba es $\gg\log\log T\gg Y^{3/4}$ por Mertens. Queda una fracción de valores de t a lo sumo $O(Y^{-3/4})=o(\sigma)$, contradicción.

Esto prueba la estimación afirmada en bloques. Para (1) se puede sumar a partir de $N\ge\sqrt{\pi(x)}$, donde $Y\asymp\log\log x$, y absorber los índices iniciales trivialmente.

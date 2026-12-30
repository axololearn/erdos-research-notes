# Contraste de la masa radial y los ceros de Laguerre

30 de diciembre de 2026, 00:54 UTC. [Flujo](1192/flujo.md) §§4–6, versión con $10^{-12}$. Tomando (2) a (5) como hipótesis no hallé error en la deducción final.

1. La integral en (4) baja cada monomio $w^{k-1}/(k-1)!$ al momento normalizado de índice k. En el cuarto momento (5) con k+1 produce el factor $120k(k+1)$ a lo sumo $120r^2$. Los desplazamientos de seis se mantienen entre 1 y r. Para el inferior, el producto de extremos supera $(3r/8)^2$ desde r=32, pues al dividir por $r^2$ ambos factores son crecientes. Para el superior el último factor es $k+5\le15r/16$. Se gasta a lo sumo $2(2/3)^6+2(5/8)^6<.295$ del umbral rm. El número de términos es al menos $r/4-1\ge r/5$.
2. La recurrencia de las normas da varianza a lo sumo $r^2/2+r+1\le.54r^2$. Dividir por $(7r/8-1)^2$ da a lo sumo $.54(32/27)^2<.76$. Por tanto la media de $u^2$ para $dw/w$ normalizada en el intervalo supera .08. Al eliminar la primera derivada en la ecuación de p, el coeficiente de $1/w$ es $(2b+e+1)/2=(r+1)/2$ y el de $1/w^2$ es $(1-e^2)/4$. En el extremo izquierdo q no supera $4+4/r-1/4+16/r^2<4$ y en el derecho supera $4/15-1/4=1/60$. Es decreciente. Los dos funcionales auxiliares tienen derivadas $q'u^2$ y $-q'u'^2/q^2$. Desde el punto con amplitud grande, se usa la primera identidad a la izquierda y la segunda a la derecha para obtener la misma cota $1/960$.
3. Tras detraer $4\cdot10^{-8}$ queda más que $1/1024$. En cada componente propia de B la función atraviesa de un extremo al otro y contiene un cero. Se trata de un número finito de intervalos, admitiendo componentes puntuales de borde, por la separación de los ceros y la monotonía estricta en cada componente. Para una ventana de longitud media dos componentes interiores darían ceros a distancia a lo sumo $.5+128\epsilon<\pi/2$. Los componentes que llegan al borde no pueden presentarse los dos. La desigualdad para Q vale pues $(1-2/r)^{3r/4}$ es creciente en r y $(15/16)^{24}>1/5$. En el intercambio de integrales cada t queda en $[0,z]$ y sólo recibe de $[t,t+.5]$. No se requiere extender el intervalo por el extremo derecho.
4. Descontar primero .128 de la masa total y después $.30rm$ deja al menos $.572rm-o(1)$. Cauchy ponderado con Q da el factor $1/(4\cdot120)$. El arco suprimido contribuye $O_r(1/T)$ al promedio por su longitud. Finalmente $Q(w)\le e^w$, y la constante resultante es $10^{-8}/3600>10^{-12}$. El límite se toma con r fijo.

## Posible simplificación y mejora

Sea E el valor de $u'^2+qu^2$ en $w_0=3r/2$. En $(0,w_0]$, $u^2\le E/q(w_0)\le12E$. En $[w_0,2r)$, $u^2\le4wE/(2r-w)$. Esto usa las mismas derivadas, válidas en todo $(0,2r)$ porque q es positiva y decreciente. Integrar $h(w)=1-(w/r-1)^2$ contra la probabilidad $u^2dw/w$. Su media es al menos $1-.54-r^{-2}>.45$. A partir de $2r$ el integrando es no positivo, así que
$$
 .45<\int h u^2\,dw/w
 \le E\left[12\int_0^{3/2}(2-z)\,dz+4\int_{3/2}^2z\,dz\right]=26E.
$$
En I vale $q<4$. Se puede tomar $\epsilon=.002$ y obtener $|u'|>1/8$ en B. El coste por ventana de longitud media se reduce a $32\epsilon$ por el argumento de los dos componentes. Para $0\le s\le.5$ se tiene $Q(w-s)\ge Q(w)e^{-3.2s}$, ya que $3r/(4(r/4-.5))\le3.2$. Su integral en s excede $Q(w)/5$. El nuevo factor de (7) es $160\epsilon=.32$. Quedan al menos $.38rm-o(1)$ y la ganancia final es $2(.002)^2(.38)^2/(3\cdot5\cdot120)>6\cdot10^{-10}$ veces L.

Para órdenes menores de 32, usar el máximo de H/L igual a C(31,15)=300540195. La ganancia relativa de ajuste supera entonces 4 por 10 elevado a menos diez. La estimación de seis por diez elevado a menos diez en esta adenda es sólo para órdenes desde 32.

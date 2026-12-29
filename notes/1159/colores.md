# Partición de cualquier plano en bloqueadores simultáneos de carga acotada por un logaritmo

29 de diciembre de 2026 UTC. Resultado para [Erdős 1159](fuentes.md) que requiere el [lema de selección en un residuo](residuo.md). Todos los logaritmos son naturales. Los colores son clases disjuntas de puntos cuya unión es todo el plano.

## Teorema

Para todo $\epsilon>0$ fijo existe una constante $C_\epsilon$ tal que para todo plano proyectivo de orden q suficientemente grande hay una coloración con un número r de colores que satisface
$$
                  r\ge \frac{q}{\log q-\log\log q+C_\epsilon}
$$
y en cada recta la cantidad de puntos de **cada** color está entre uno y
$$
         \mathrm e\log q-(\mathrm e-1/2-\epsilon)\log\log q.           \tag{1}
$$
En particular, se obtienen simultáneamente muchos bloqueadores de carga controlada. La carga máxima de un solo bloqueador se acota mejor en [móvil](movil.md). Ninguna de las dos afirmaciones da un tope constante.

Como antecedente de la cobertura simultánea, el [teorema 1 de Bollobás, Pritchard, Rothvoß y Scott](https://people.maths.ox.ac.uk/scott/Papers/coverings.pdf#page=3) da para hipergrafos generales, aplicado al dual de un plano, al menos $(q+1)/(\log(q+1)+O(\log\log(q+1)))$ cubiertas disjuntas. Aquí se especifica el segundo término del denominador para planos y se impone también (1). No se afirma prioridad sobre todas las variantes de coloración policromática.

## 1. Calendario y extracción

Basta probarlo para $0<\epsilon<1/10$. Usar los parámetros $x=\log q$, $y=\log x$, $z=\log y$, $\Delta=q+1$, $v=q^2+q+1$, el tope k y las constantes A y C de [residuo](residuo.md). Escribir
$$
            g(\theta)=x-y+C(1+\log(1/\theta)).
$$
Partir de $\theta_0=1$ y tomar $\theta_{i+1}=\theta_i-g(\theta_i)/\Delta$ mientras el resultado siga siendo al menos $A/x$. Llamar r al número de pasos realizados. El calendario es determinista. Uniformemente $x/2\le g(\theta)\le2x$ en el intervalo usado. Luego
$$
      \theta_r\le A/x+2x/\Delta,
      \qquad r\le 2\Delta/x,qquad
      \sum_{i<r}(1+\log(1/\theta_i))\le 4\Delta/x.                     \tag{2}
$$
Para la última desigualdad, cada intervalo $[\theta_{i+1},\theta_i]$ tiene longitud al menos $x/(2\Delta)$. Integrar $1+\log(1/t)$ en los intervalos y usar que su integral total entre cero y uno vale dos. Sumando la recurrencia,
$$
       r(x-y)\ge \Delta(1-A/x)-2x-4C\Delta/x.
$$
De aquí resulta la cota de r aumentando $C_\epsilon$, y también $r\asymp q/x$.

El conjunto disponible $R_0$ consta de todos los puntos. Al comenzar el paso i comprobar que
$$
          \left||R_i\cap L|/\theta_i-\Delta\right|
                                  \le q^{-1/5}\Delta                   \tag{3}
$$
para todas las rectas L. Si falla, detener el experimento. Si pasa, extraer un color $S_i\subseteq R_i$ mediante el [lema de residuo](residuo.md). Condicionando sólo al historial antes de extraerlo, escribir $a_P=\Pr(P\in S_i)$ para $P\in R_i$. Tenemos
$$
       a_P\le p_i=\frac{g(\theta_i)}{\theta_i\Delta}=o(1).
$$
Una vez elegido $S_i$, retirar además cada $P\in R_i\setminus S_i$ independientemente con probabilidad
$$
           \frac{p_i-a_P}{1-a_P}\ll_\epsilon
                       \frac{1+\log(1/\theta_i)}{\theta_i\Delta}.        \tag{4}
$$
La cota se sigue también de la parte inferior de (2) de residuo. Estos puntos retirados adicionalmente forman $D_i$ y se reservan sin color. Tomar $R_{i+1}=R_i\setminus(S_i\cup D_i)$. Cada punto disponible tiene probabilidad total de retiro exactamente $p_i$. En particular $1-p_i=\theta_{i+1}/\theta_i$.

## 2. Concentración del residuo y de los descartes

Para una recta L, el proceso $Y_i=|R_i\cap L|/\theta_i$ es una martingala hasta detenerse por el primer fallo de (3). Prolongarla con valor constante si se detiene. Demostraremos que con probabilidad $1-o(1)$ no hay fallo, incluyendo la comprobación tras el último paso.

Fijada la historia, en cada paso activo el número de retiros en L es como máximo $k+|D_i\cap L|$. Por (3) y (4), incluso después de fijar el color extraído, el segundo sumando es una suma de variables independientes de Bernoulli con suma de probabilidades $O_\epsilon(1+\log(1/\theta_i))$. En consecuencia la esperanza condicional de $\exp(|D_i\cap L|/x)$ es acotada por una constante, por el producto de los factores de Bernoulli. Para $Z_i=Y_{i+1}-Y_i$ se tiene
$$
    |Z_i|\le\frac{p_i|R_i\cap L|+k+|D_i\cap L|}{\theta_{i+1}}
           \le C' x^2(1+|D_i\cap L|/x)
$$
con $C'$ fijo. También vale tras una detención poniendo los descartes posteriores vacíos. Por tanto la esperanza condicional de $\exp(|Z_i|/(C'x^2))$ es acotada. Usando $\mathbb E[Z_i\mid\text{historial}]=0$ y la serie de la exponencial, para $|\lambda|\le1/(2C'x^2)$ se obtiene
$$
     \mathbb E[e^{\lambda Z_i}\mid\text{historial}]
                            \le \exp(O_\epsilon(\lambda^2x^4)).
$$
En efecto los momentos absolutos de orden j se acotan por una constante por $j!(C'x^2)^j$ y se suman los términos desde dos.

Con $\lambda=\pm q^{-0.55}$ se deduce por Markov en cada prefijo una probabilidad a lo sumo
$$
         2\exp(-q^{-0.55} q^{-1/5}\Delta+O_\epsilon(r q^{-1.1} x^4))
$$
de que el valor detenido se aparte de $\Delta$ por más de $q^{-1/5}\Delta$. La unión sobre rectas y prefijos es $o(1)$, lo que excluye el primer fallo con la probabilidad requerida.

Asimismo, con probabilidad $1-o(1)$ en toda recta se han reservado en total $O_\epsilon(q/x)$ puntos. Para verlo, en el cálculo inicial de este apartado usar $\exp(|D_i\cap L|)$, de esperanza condicional a lo sumo $\exp(O_\epsilon(1+\log(1/\theta_i)))$. Multiplicar las cotas sucesivamente y usar (2) da $\exp(O_\epsilon(q/x))$ para la esperanza exponencial de la suma. Markov a una constante suficientemente grande por $q/x$ y unión sobre las rectas prueban la afirmación. Sumando el residuo final de (3) y (2), el conjunto sin color
$$
                  U=R_r\cup\bigcup_{i<r}D_i
$$
tiene a lo sumo $C''q/x$ puntos en cada recta para cierta constante $C''$.

## 3. Colores admisibles por punto

Para un punto P y el color del paso i definir
$$
                    Z(P,i)=\sum_{L\ni P}4^{|S_i\cap L|-k}.
$$
Usar cero si el paso se omitió por detención. Por (3) de residuo la esperanza condicional de $Z(P,i)$ es $o(1)$ uniformemente. Esto vale incluso si P ya no está disponible, pues usamos una estimación por recta. Un color es admisible en P si $Z(P,i)\le1$. Escribir $N(P)$ para el número de pasos donde se supera ese umbral. Markov y multiplicación sucesiva de las cotas condicionales dan
$$
                    \mathbb E 2^{N(P)}\le(1+o(1))^r .
$$
De ahí que con probabilidad $1-o(1)$ cada punto tenga al menos $r/2$ colores admisibles, por unión sobre los v puntos.

Fijar una realización sin fallos con todas las propiedades anteriores. Cada color extraído ya corta toda recta en uno a k puntos. Falta asignar los de U.

## 4. Extender la coloración a todo el plano

Dar a cada punto de U un color admisible uniforme, con elecciones independientes. Fijar $b=\lceil10y/z\rceil$. Para una recta L y color i falta un margen de
$$
                    a_{Li}=k+b-|S_i\cap L|\ge b
$$
hasta el nuevo tope $k+b$. Para cada subconjunto de $a_{Li}+1$ puntos de $U\cap L$ formar el evento de que todos reciban i. Se pueden omitir los eventos de probabilidad cero.

Para un punto concreto $P\in U$, la suma de probabilidades de eventos que lo usan es a lo sumo
$$
     \frac2r\sum_{i\text{ admisible en }P}\sum_{L\ni P}
                       \frac{(2 C'' q/(x r))^{a_{Li}}}{a_{Li}!}.
$$
Aquí se eligieron los otros $a_{Li}$ puntos en la recta y cada asignación individual tiene probabilidad a lo sumo $2/r$. El factor $2 C'' q/(xr)$ está acotado por una constante $C'''$. Para todo $a\ge b$, por Stirling y monotonía del cociente,
$$
                        (C''')^a/a!\le x^{-8}4^{-a}
$$
para q suficientemente grande. Por tanto la suma de probabilidades por punto está acotada por
$$
                \frac{2x^{-8}}r\sum_{i\text{ admisible en }P}
                           Z(P,i)\le 2x^{-8}.
$$
Cada evento usa a lo sumo $k+b+1\le4x$ variables. La suma de probabilidades de sus vecinos es $o(1)$, de modo que el [argumento del lema local](movil.md#5-últimos-puntos-por-el-lema-local) da una elección sin eventos prohibidos.

Queda una partición en r colores con al menos una incidencia en cada recta para cada color y a lo sumo $k+b$. Por $b=o(y)$ y la definición de k, para q suficientemente grande $k+b\le\mathrm e x-(\mathrm e-1/2-\epsilon)y$. Esto demuestra (1). $\square$

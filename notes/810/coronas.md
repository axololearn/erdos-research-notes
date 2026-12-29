# Tres coronas y un factor logarítmico para los emparejamientos inducidos

29 de diciembre de 2026 UTC. Cota inferior para [Erdős 810](fuentes.md) y para el problema de Ruzsa y Szemerédi. Logaritmos naturales. La idea geométrica de usar tres bolas y la base $\sqrt{3/4}$ son de [Hunter, teorema 1 y §3](https://arxiv.org/pdf/2507.05231#page=2), quien obtiene un factor $D^{-O(1)}$ delante de $(3/4)^{D/2}n^{-2/D}$. Aquí se usa una discretización aleatoria de tres coronas delgadas para obtener el factor $\sqrt D$ en la zona del óptimo. La constante principal del exponente se conserva. No se afirma prioridad frente a todos los trabajos posteriores.

## Resultado

Para todo entero n suficientemente grande y todo entero d con $\sqrt{\log n}\le d\le 5\sqrt{\log n}$ existe un grafo bipartito con n vértices por lado, cuyas aristas son unión disjunta de a lo sumo n emparejamientos inducidos, con número de aristas
$$
         m\gg n^2\sqrt d\,(3/4)^{d/2} n^{-2/d}.                          \tag{1}
$$
La constante implícita es absoluta. En particular, para todo entero N suficientemente grande, el máximo del problema 810 satisface
$$
 M(N)\gg N^2(\log N)^{1/4}
                \exp\big(-2\sqrt{\log(4/3)\log N}\big).                  \tag{2}
$$
La densidad garantizada todavía tiende a cero. La condición de emparejamientos inducidos es más fuerte que la de cuatro colores y en esa condición la densidad necesariamente tiende a cero por el lema de eliminación de triángulos.

## 1. Paso de volumen a grafo

Sean $d\ge2$, $R^2>w>0$ y
$$
      S=\{u\in\mathbb R^d:R^2-w\le\|u\|^2\le R^2\},\qquad
      V=\operatorname{vol}_{2d}\{(x,y): x,y,y-x\in S\}.
$$
Supongamos que
$$
         |S|\le n/20,\qquad |B(0,2\sqrt w)|\le1/10,                    \tag{3}
$$
donde las barras denotan volumen y B es la bola cerrada. Entonces hay un grafo del tipo de (1) con al menos $V/2$ aristas.

Tomar un primo p tendiendo a infinito con d, n, R y w ya fijos. Poner $h=p^{-(d-1)/d}$. Identificar cada punto de $S\cap h\mathbb Z^d$ con su índice entero reducido módulo p. La identificación es inyectiva porque $ph=p^{1/d}$ tiende a infinito. De hecho exigimos $ph>10R$, de modo que tampoco se confundan diferencias interiores a la bola con vectores cortos distintos por reducción.

Escoger uniformemente una recta vectorial L en $\mathbb F_p^d$ y, condicionadas a L, dos clases laterales A, B independientes uniformes módulo L. Usar como filas, columnas y colores los puntos de la cuadrícula en S cuyos índices pertenecen respectivamente a A, B y $B-A$. Trazar la arista de x a y si $y-x\in S$, con color el propio vector $y-x$. Este color siempre está en la lista indicada. Cada color es un emparejamiento. Declarar fallida la elección y eliminar todas las aristas si se cumple cualquiera de estas condiciones.

* Alguna de las tres listas tiene más de n elementos.
* Hay un vector no nulo de $h\mathbb Z^d$ de norma a lo sumo $2\sqrt w$ cuyo índice módulo p pertenece a L.

En una elección que no falla ningún color admite ni siquiera una arista cruzada. En efecto, si $(x,x+z),(u,u+z)$ son dos aristas distintas de un mismo color, poner $v=u-x$. Se tiene $\|v\|^2>4w$, mientras que
$$
  |2v\cdot z|
     =|(\|u+z\|^2-\|x+z\|^2)-(\|u\|^2-\|x\|^2)|\le2w .
$$
Por tanto $\|z\pm v\|^2>R^2-w+4w-2w>R^2$. Las dos cruzadas están ausentes.

Para contar lo conservado, fijar cualquier pareja de cuadrícula x, y con $x,y,y-x\in S$. La probabilidad de que sus índices estén en A y B es $p^{-2(d-1)}=h^{2d}$ para **cada** L. Condicionada a ese acierto, L sigue siendo uniforme y las tres clases son las de x, y y $y-x$. Todo vector fijo distinto de cero módulo p pertenece a L con probabilidad
$$
                   \frac{p-1}{p^d-1}=(1+o(1))h^d .
$$
En cada lista, quitado el punto fijado, el número esperado de puntos es a lo sumo $|S|+o(1)$, pues las diferencias con el punto fijado son no nulas módulo p. La esperanza del número de vectores cortos prohibidos es a lo sumo $|B(0,2\sqrt w)|+o(1)$ por la misma cuenta. En ambos casos se usan sumas de Riemann y los errores son uniformes en la pareja. Tener más de n puntos en una lista requiere al menos n adicionales. Por Markov y la cota de la unión, la probabilidad condicional de fallo es a lo sumo $3/20+1/10+o(1)$.

Sumar sobre las parejas y usar de nuevo las sumas de Riemann. Los bordes tienen medida cero, pues se imponen tres condiciones de corona a mapas lineales sobreyectivos. La esperanza de aristas conservadas es al menos $(3/4-o(1))V$ si $V>0$. Alguna elección alcanza $V/2$. Añadir vértices aislados completa cada lado. El caso $V=0$ es inmediato.

## 2. Volumen de las coronas

Sea $v_d$ el volumen de la bola unidad. Tomar $w=c d$ con una constante absoluta positiva c suficientemente pequeña. Por Stirling $v_d^{2/d}\asymp1/d$, de modo que la segunda desigualdad de (3) vale para d grande. Elegir R de modo que
$$
                 v_d R^{d-2}\frac{d w}{2}=n/20 .
$$
En el rango del teorema,
$$
 R^2=\left(\frac{n}{10v_d d w}\right)^{2/(d-2)}
       \asymp d\,n^{2/d},\qquad d w/R^2=o(1).                          \tag{4}
$$
En efecto $n^{2/(d-2)-2/d}=\exp(O(\log n/d^2))$ está acotado. Al desarrollar el volumen,
$$
 |S|=v_d R^d\big(1-(1-w/R^2)^{d/2}\big)
                  =(1+o(1))n/20\le n/20 ,
$$
donde la desigualdad exacta se sigue de Bernoulli.

Tomar x e y uniformes independientes en S. Dados sus radios r y s, el coseno t del ángulo entre las direcciones independientes tiene densidad
$$
              \frac{\Gamma(d/2)}{\sqrt\pi\,\Gamma((d-1)/2)}
                   (1-t^2)^{(d-3)/2},\qquad -1<t<1 .
$$
Esto se obtiene por coordenadas polares alrededor de la primera dirección. La condición sobre $y-x$ restringe t a un intervalo de longitud $w/(2rs)$ con extremo izquierdo $(r^2+s^2-R^2)/(2rs)$. En todo él $t=1/2+O(w/R^2)$, por lo que está dentro de $(-1,1)$ para n grande. Usando (4) y Stirling, la densidad es uniformemente comparable a $\sqrt d(3/4)^{d/2}$. Así
$$
          V\asymp n^2\sqrt d\,(3/4)^{d/2}\frac{w}{R^2}
                 \asymp n^2\sqrt d\,(3/4)^{d/2} n^{-2/d}.
$$
El paso anterior prueba (1).

## 3. Consecuencias

Tomar d entero más cercano a $2\sqrt{\log n/\log(4/3)}$. La pérdida en el exponente al redondear es $O(1)$. Para (2) usar $n=\lfloor N/2\rfloor$, completar el número de vértices y refinar los colores hasta N, lo que es posible porque hay más de N aristas para N grande. Dos aristas de un mismo emparejamiento inducido no pueden pertenecer al mismo ciclo de cuatro.

Para obtener un grafo de triángulos usar una tercera parte de n colores y unir cada arista de las dos primeras partes con el vértice de su color. Por la condición de emparejamiento inducido, cada arista del grafo resultante está en exactamente un triángulo. En la notación $\eta$ de Hunter también se obtiene
$$
       \eta(N)\gg (\log N)^{1/4}\exp(-2\sqrt{\log(4/3)\log N}),
$$
ahora con $n=\lfloor N/3\rfloor$. No se requiere que los emparejamientos tengan todos el mismo tamaño.

## 4. El segundo término en el lema de eliminación

Sea $\delta(\epsilon)$ el supremo de las constantes que permiten volver libre de triángulos todo grafo de t vértices con menos de $\delta t^3$ triángulos, borrando a lo sumo $\epsilon t^2$ aristas. Para $L=\log(1/\epsilon)\to\infty$ se tiene
$$
 \log\frac{1}{\delta(\epsilon)}
     \ge \frac{L^2+L\log L}{4\log(4/3)}-O(L).
$$
En efecto, poner $C=2\sqrt{\log(4/3)}$ y tomar N igual a la parte entera de
$$
               \exp\left(\frac{(L+\tfrac12\log L-K)^2}{C^2}\right).
$$
Para K fijo suficientemente grande, la cota de $\eta(N)$ da un grafo con más de $3\epsilon N^2$ aristas, todas en exactamente un triángulo. En efecto $(\log N)^{1/4}\exp(-C\sqrt{\log N})/\epsilon$ tiende a $e^K/\sqrt C$. Se deben quitar más de $\epsilon N^2$ aristas, y hay menos de $N^2$ triángulos. Si se exigen tamaños arbitrariamente grandes, reemplazar cada vértice por b vértices independientes y cada arista por el bipartito completo correspondiente. Por cada triángulo anterior hay $b^3$ triángulos y cada arista nueva está en b de ellos, por lo que el coste mínimo se multiplica al menos por $b^2$. Esto da $\delta(\epsilon)\le1/N$. Al desarrollar $\log N$ resulta la cota anunciada.

## 5. Ensayo finito

[annuli.py](../../experiments/810/annuli.py) comprueba la cuenta de incidencias con rectas en dimensión tres y la ausencia de las dos cruzadas en cinco cuadrículas pequeñas. Ejecutar desde la raíz con Python sin optimización.

~~~sh
python3 -B experiments/810/annuli.py
~~~

El ensayo usa las unidades de la cuadrícula, con los parámetros de radio al cuadrado y anchura en esas unidades. Se verifica directamente la inyectividad en la corona por $2R<p$ y la ausencia de índices nulos para los vectores cortos no nulos por $2\sqrt w<p$. Se recorren todas las rectas y las parejas de todas las clases que dan lugar a aristas. Se excluyen las rectas con vectores cortos. No se exige la cota de capacidad n en este ensayo. Para p igual a 23 y radio al cuadrado 91, con anchura 6, hay 504 puntos en la corona, 7152 parejas posibles, 193 rectas descartadas y 28128 parejas de aristas de igual color examinadas entre las clases supervivientes. Esta cuenta no sustituye las estimaciones de volumen.

# El exponente crítico contra listas de posibles injertos

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). [Injerto](injerto.md) añade un bloque de Sidon de orden raíz a cualquier bloque de tamaño $O(N^{1/3})$ con tope dos. La parte nueva allí procede de una familia de tamaño polinómico de parábolas antes de recortar. Aquí se impide ese procedimiento para **cualquier** familia corta de plantillas, a partir del mismo exponente salvo logaritmos. Las plantillas pueden ser completamente arbitrarias, sin hipótesis de energía sobre ellas. Permitimos al recorte final tener el tope dos en lugar de exigir la propiedad de Sidon.

## 1. Resultado

Dados $K,\delta>0$, existen constantes $C,c>0$ para las que vale lo siguiente para todo N suficientemente grande. Sea
$$
          p=\sqrt N,\qquad n=\lceil C N^{1/3}(\log N)^{2/3}\rceil .
$$
Fijar de antemano $\le\exp(cn)$ plantillas de cardinal $\le Kp$ y diámetro $\le K N$. Hay un conjunto $B\subseteq[1,N]$ con $2n\le |B|\le3n$ y tope dos sin orden que no admite añadir un conjunto disjunto de al menos $\delta p$ elementos recortado de ninguna de las plantillas, ni siquiera trasladándolo. «Añadir» significa mantener el mismo tope dos en la unión.

## 2. Localización

Tomar $T=\lceil L n^{5/2}\rceil$, con L grande fijo, y $P=T/p$. Así $T=o(N)$ y $P/n\sim LC^{3/2}\log N$. La parte antigua procederá de una muestra en $[1,T]$.

Partir cada plantilla en intervalos de diámetro a lo sumo $T/2$ y subdividir cada pieza en grupos de hasta $\lfloor P\rfloor$ posiciones. En total hay $O_K(N/T+p/P)=O_K(N/T)$ grupos por plantilla. Algún grupo X contiene al menos $\rho P$ posiciones del recorte deseado, para cierta $0<\rho<1$ según K y $\delta$. Podemos trasladar X a $[0,T/2]$. Basta obstruir en cada X todos los subconjuntos S de tamaño al menos $\rho P$ y tope dos por un testigo de tres sumas mixtas iguales. Este testigo se conserva al trasladar.

Para $h\in\mathbb Z$ poner $D_X(h)=|X\cap(X-h)|$. Llamar admisible a un par de X con diferencia h si $D_X(h)\le J$, con J constante suficientemente grande en función de $\rho$. Entre los pares ordenados de S hay a lo sumo $2P^2/\sqrt J$ no admisibles. En efecto $\sum_h D_S(h)^2\le4P^2$ y hay a lo sumo $P^2/J$ diferencias excluidas.

## 3. Ensayo con máscara

Usar [sondeo §§2–5,7](sondeo.md), con T en el papel de N y P en el de p, **sin** suponer $P^2=T$. Se comprueban aquí las modificaciones. Tomar tres listas de n muestras independientes en $[1,T]$, $m=\lfloor a n\rfloor$ con a pequeño fijo, y para cada ensayo fijar $R\subseteq X$ de tamaño m y un corte de $X\setminus R$ en U y V por el orden usual. Sólo contar ternas $(r,u,v)\in R\times U\times V$ en las que los tres pares son admisibles.

Denotar por $m w_{uv}$ el número de r que completan $(u,v)$ de esa manera, con $0\le w_{uv}\le1$. Se exige ahora en la definición de F, en lugar del tamaño de $U',V'$,
$$
                   \sum_{U'\times V'}w_{uv}\ge\rho^2P^2/20.        \tag{1}
$$
Si no hay recortes que cumplan (1) no hay ensayo. El recorte se permite después de los borrados, pero F sigue siendo 1-Lipschitz en cada posición.

Las dos concentraciones de sondeo tienen parámetros
$$
     D_1=Pn^2/T=n^2/p,\qquad D_2=(mn/T)D_1\sim
                      (a C^{3/2}/L)\log N .
$$
La condición de ocupaciones acotadas en todos los trasladados es válida con alta probabilidad pues $nP/T=n/p=N^{-1/6+o(1)}$. El tamaño $D_1$ domina una potencia de N. Se controla Y de sondeo §3 en sumas de filas y columnas como antes. Al estimar la norma se aplica en cambio la primera concentración a las matrices con cada entrada multiplicada por el peso fijo $w_{uv}$. Sus filas y columnas siguen acotadas y su media total es $w_{uv}M(u,v)$ entrada por entrada, con $M(u,v)\ge n^2/(3T)$.

Con las otras dos listas fijadas, la media condicional de la matriz Z, que ahora sólo cuenta las ternas admitidas, es $(mn/T) w_{uv}Y(u,v)$ entrada por entrada. Las sumas de filas y columnas se controlan por las del ensayo original sin restricciones. Por la segunda concentración, si $a C^{3/2}/L$ es suficientemente grande en función de $\rho$, la norma de la diferencia entre Z y la matriz de entradas $(mn/T)w_{uv}M(u,v)$ es $\le(\rho^2/120) D_2$ con alta probabilidad. Así en todo recorte de (1) quedan antes de borrar al menos $(\rho^2/120)W$ incidencias, donde
$$
                       W=P D_2=m n^3 P^2/T^2.
$$

## 4. Segundos momentos y determinación del ensayo

Se mantiene la cota $\mathbb E L_b^2\ll(W/n)^2$ de sondeo §5 con constante absoluta para N suficientemente grande. Para fijar ideas, los términos sin otro índice compartido cuestan a lo sumo $m^2P^4 n^4/T^4$. Si se comparte otro índice aparte de b, una diferencia queda repetida. Hay a lo sumo $JP^2$ elecciones de los cuatro puntos involucrados, por admisibilidad. Las dos entradas restantes cuestan $P^2$, y con la elección de índices y la probabilidad esto da $O(JP^4 n^3/T^3)$. Si se comparten ambos, una terna determina a lo sumo J traslaciones con la misma primera diferencia, dando $O(JmP^2 n^2/T^2)$. Los cocientes de las dos últimas cotas con $(W/n)^2$ son
$$
            O(J T/(m^2n))=o(1),\qquad
            O(J T^2/(m n^2 P^2))=O(Jp^2/(mn^2))=o(1).
$$

Como en sondeo, para el ensayo fijo $\mathbb P(F\le\eta n)\le e^{-c_1 n}$ con constantes positivas sólo según $\rho$. La precisión de las dos concentraciones y la cota final del segundo momento justifican esta dependencia.

Si tras borrar a lo sumo $\eta n$ posiciones queda un S infractor, fijarlo en función de las muestras y elegir R uniforme dentro de X de modo independiente. Con probabilidad al menos $(\rho/2)^m$ queda dentro de S. Bajo esa condición R es uniforme en S y el número esperado de pares no admisibles de $R\times S$ es a lo sumo $2mP/(\rho\sqrt J)$. Con probabilidad al menos media hay a lo sumo el doble por Markov. Para cada tal R tomar un corte de mediana en $S\setminus R$ y sus dos partes como $U',V'$, cada una de tamaño al menos $\rho P/3$. De las ternas correspondientes como mucho
$$
           2mP^2/\sqrt J+8mP^2/(\rho\sqrt J)
$$
fallan en algún par. Para J suficientemente grande queda (1). El recorte infractor daría entonces $F\le\eta n$. Por tanto la probabilidad de fracaso en un grupo es a lo sumo
$$
                  2(2/\rho)^m(1+P)e^{-c_1 n}.
$$
Fijar a pequeño según $c_1,\rho$, L grande según $\eta$, y por último C grande para la segunda concentración. Con c suficientemente pequeño cabe la unión sobre todos los grupos de todas las plantillas.

Finalmente la probabilidad de repeticiones de valores es $O(n^2/T)=o(1)$ y la esperanza del número de conflictos internos con valores distintos es $O(n^6/T^2)=O(n/L^2)$ por [sondeo §6](sondeo.md). Escogiendo $\eta<1$ y L como se ha indicado, con probabilidad al menos media caben los borrados necesarios en el presupuesto. La intersección con el éxito de los ensayos da el conjunto buscado. El enunciado no asegura que cualquier bloque de partida impida el injerto, ni cubre una lista de todas las posibles plantillas de tamaño de orden raíz.

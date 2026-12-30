# Medida exacta de los puntos con representación única

30 de diciembre UTC. [Comparación](frontera.md). Para $0<r\le1/4$ usar $h(r)=r\log_2(1/r)$, $h(0)=0$. Por medida de Hausdorff entendemos el límite de los ínfimos del coste de cubrir por conjuntos de diámetro a lo sumo $\delta$, con coste h del diámetro, cuando $\delta$ tiende a cero.

**Resultado.** El conjunto U de puntos de $(0,2)$ con una única representación satisface
$$
                    \mathcal H^h(U)=C\in(0,\infty),
$$
donde C es exactamente el límite de $n I_n$ de [aisladas](aisladas.md). También $\mathcal H^h(U\cap(0,\epsilon))>0$ para todo $\epsilon>0$. El antecedente de [backlands420](https://erdosproblemaday.com/submission/dud2tt) ya daba dimensión uno en esos intervalos.

## 1. Transferir desde una altura arbitraria

Usar (2) de aisladas comenzando en el instante m con la densidad constante uno sobre $(0,m+2)$, en vez de comenzar en cero. Sea $I_{m,n}$ la integral de la densidad resultante a tiempo $n\ge m$. Para m grande se tiene, uniformemente en n,
$$
             I_{m,n}=(m+2)\frac{m+1}{n+1}
                       (1+O((\log m)/m)).                           \tag{1}
$$
Escribimos de nuevo $a_j,M_j,V_j$ para media, máximo y variación en cada tiempo j de este proceso.

Sea $d_j=\lceil2\log_2 j\rceil$. Si $j-2d_j<m$, tenemos $j-m=O(\log j)$ y la densidad es a lo sumo uno. Como sólo se elimina masa a lo sumo uno por paso, $a_j=1+O((\log j)/j)$. Para y central la densidad vale también $1+O((\log j)/j)$ por la cota de exclusiones de [aisladas §2](aisladas.md), retrocediendo $j-m$ pasos.

Para $j-2d_j\ge m$, la prueba de (7) de aisladas y la comparación de medias que la precede siguen valiendo, porque sólo usan esas últimas $2d_j$ transiciones. Por inducción en j, $M_j\le 2a_j$. En efecto, poniendo $i=j-2d_j$ la hipótesis da
$$
            M_i\le 2a_i\le2a_j+O((d_j/j) M_i),
$$
luego $M_i\le3a_j$ y $M_j\le a_j+O((d_j/j)a_j)\le2a_j$. Todos los umbrales son absolutos. A la vez hemos probado que la densidad en el centro vale $a_j(1+O((\log j)/j))$ para todo $j\ge m$. Por ello los cocientes de integrales sucesivas son $j/(j+1)+O((\log j)/j^2)$ al entrar en j. Multiplicar desde $j=m+1$ da (1).

## 2. Desde una sola celda

En tiempo m empezar en cambio por el indicador de una celda unitaria cualquiera. Su masa es uno y la variación a lo sumo dos. Se afirma que para $n\ge m+3d_m$ la masa que llega a n es a lo sumo
$$
                 \frac{m}{n+1}(1+O((\log m)/m)).                     \tag{2}
$$
En efecto, en toda esta evolución la masa no supera uno, el máximo tampoco, y la variación no supera dos, por (3)–(4) de aisladas. En $j=m+d_m$ se tiene $M_j=O(1/m)$ por la mezcla de (5) de aisladas aplicada con $d_m$ pasos. Basta descartar las exclusiones hacia atrás y usar que la media inicial vale $1/(m+2)$. En $k=m+2d_m$ la variación ya es $O(1/m)$ al iterar (4). De nuevo por la mezcla, el máximo en $l=m+3d_m$ no supera
$$
                \frac1{k+2}+O(1/m^2)=\frac1m(1+O(1/m)).
$$
Comparar por positividad con el proceso de (1) desde l, multiplicado por esta cota, para obtener (2).

## 3. Paso a la medida de Hausdorff

Sea $E_n$ el conjunto de objetivos con los n primeros dígitos forzados, retirando los diádicos. Es una unión de celdas diádicas de longitud $2^{-n}$ salvo el conjunto retirado. En efecto al fijar cada prefijo las condiciones de admisibilidad y de elección son desigualdades de extremos diádicos de nivel a lo sumo n, en la variable inicial. La longitud total es $I_n$. Las clausuras de las celdas cubren U salvo a lo sumo los diádicos, de coste nulo, y suman $nI_n$ en coste h. De aquí la cota superior C.

Tomar un límite débil $\mu$ de alguna subsucesión de las medidas
$$
                 d\mu_n=n{\bf1}_{E_n}\,dx
$$
sobre el compacto $[0,2]$. Existe por acotación de masas y tiene masa C. Está concentrado en la intersección de las clausuras de los $E_j$ por anidación. Esta intersección difiere de U a lo sumo en diádicos.

Para cada celda diádica abierta D de nivel m, si admite los m primeros dígitos forzados, estos son los mismos en toda la celda salvo las exclusiones de medida nula, y el resto a tiempo m recorre exactamente una celda unitaria bajo un cambio de pendiente $2^m$. Por tanto (2) da, para m grande y n suficientemente grande en función de m,
$$
                \mu_n(D)\le 2^{-m}m(1+O((\log m)/m)).                 \tag{3}
$$
En otro caso el miembro izquierdo es cero. Para un intervalo abierto J de longitud r pequeña, tomar $m=\lceil\log_2(1/r)+2\log_2\log_2(1/r)\rceil$. J ocupa a lo sumo $r2^m+2$ celdas salvo extremos, nulos para $\mu_n$. Sumando (3) y pasando al límite débil por abiertos se tiene
$$
                  \mu(J)\le(1+o(1))r\log_2(1/r)
$$
uniformemente al tender r a cero. En particular no hay átomos, por lo que $\mu(U)=C$. La misma desigualdad vale para intervalos cerrados y da la cota inferior C al sumar sobre cualquier cubierta de diámetro pequeño, reemplazando cada parte por el intervalo entre sus extremos.

Finalmente todos los $0<x<m2^{-m}$ tienen forzados los m primeros ceros pues el menor término permitido entre esos m es $m2^{-m}$. Estos x recorren los restos de 0 a m. Al calcular $\mu_n([0,m2^{-m}])$ se puede partir de (1) y restar la contribución de las dos celdas restantes a tiempo m, acotada por (2). Así
$$
  \mu_n([0,m2^{-m}])\ge
        2^{-m}\frac{n}{n+1}\left(m^2-O(m\log m)\right).
$$
Pasar al límite débil por cerrados. Para m fijo suficientemente grande con $m2^{-m}<\epsilon$ esto deja masa positiva en $(0,\epsilon)$. La cota por intervalos da la conclusión local.

## 4. Multiplicidad prescrita

Se obtiene además para cada entero $1\le b\le1000$, usando las semillas computacionales de [backlands420](https://erdosproblemaday.com/submission/bbgmsf), que el conjunto $U_b$ de puntos con exactamente b representaciones tiene medida h **positiva y sigma finita**, incluso al restringir a $(0,2^{-58})$. Sólo se usa como entrada el enunciado verificado allí de las semillas. No repetí sus mil cálculos. Para la sigma finitud no se necesita ese insumo ni el tope 1000, y vale también en $(0,2)$.

En efecto si las representaciones son finitas en número, se pueden separar por un prefijo suficientemente largo de cada una. En cada prefijo así elegido la cola es de continuación única. Para un prefijo fijo de longitud m, el conjunto de x con esa propiedad tiene medida h finita. A tiempo n posterior se cubre como en §3 por celdas de nivel n de longitud total $2^{-m}I_{m,n}$. El coste es acotado al tender n a infinito por (1), tomando m suficientemente grande. Esto da la cobertura numerable.

Para la positividad tomamos de la fuente una altura $m\ge4096$ y un intervalo de objetivos con exactamente b prefijos válidos, de una misma suma, y con intervalo de restos comunes de longitud al menos $m/64$. Los prefijos son fijos en el intervalo por la prueba de extremos de la fuente. Se puede continuar la condición hasta alturas arbitrariamente grandes. Recordamos su argumento de dos pasos. Restringir a un intervalo de restos de longitud $m/64$. Si no toca la primera ventana, el dígito es común y el intervalo dobla longitud. Si toca la segunda ventana, tras descartar longitud a lo sumo uno de la imagen quedará un tramo de al menos la mitad de lo restante, que vuelve a duplicarse. Si se toca ya la primera ventana, quedarse con el lado más largo fuera de ella deja tras el primer paso longitud al menos $m/64-1$, a distancia del extremo correspondiente a lo sumo $2+2m/64$. Así no toca la segunda ventana y esa longitud se duplica. En todos los casos queda un intervalo de longitud estrictamente superior a $(m+2)/64$ y cada continuación hasta allí ha sido única.

Elegir en consecuencia m arbitrariamente grande con la condición de semilla. Dentro del intervalo común de restos, la masa de aquellos sin elección hasta el instante n al partir de densidad uno es al menos
$$
          \frac{1}{n+1}\left(\frac{m^2}{64}-O(m\log m)\right).
$$
En efecto restar de (1) las contribuciones de a lo sumo $m+2-m/64+2$ celdas por (2). Retirar diádicos y pasar a x por un solo prefijo, con factor $2^{-m}$. Multiplicar por n y tomar un límite débil como en §3, de masa positiva. Las estimaciones (2) y (3) se aplican a las celdas de cada nivel posterior porque en el prefijo elegido el resto tiene una evolución única hasta n. Se puede tomar cerrado el intervalo original de la semilla, recortándolo ligeramente si hizo falta al prolongar. El límite queda concentrado, salvo diádicos y extremos de masa cero, en los puntos de este intervalo cuya cola es única, que tienen exactamente b representaciones. La cota uniforme por h de §3 da la positividad.

# Revisión del argumento de cortes por cifras

29 de diciembre de 2026 UTC. Revisión adversarial independiente de [cortes](711/cortes.md) y su [programa](../experiments/711/cortes.py). No encontré una objeción invalidante. Debe mantenerse el modelo de clases completas dentro de la ventana. Una terminación artificial de las progresiones antes de su extremo derecho podría estropear los cortes.

## Ley condicionada

El residuo final del paso distingue q incluso si $Q_s=n$ y el paso n se codifica por cero. Las cadenas de residuos anteriores son funciones del último residuo correspondiente. Por ello la regla de la cadena se aplica como en el manuscrito. De las variables condicionantes completas se recupera el inicio anterior antes de reducir la observación a $X\bmod Q_j$. Al restar $c+R_{j-1}+IY_{j-1}$, la información modular restante es exactamente la de $W+IV$ módulo m, sin omitir acarreos. Al fijar sólo los residuos anteriores I sigue uniforme. No se necesita que siga uniforme después de observar Z.

En cada fibra, la probabilidad condicional de la pareja original es $\pi(v,w)/S_I(v,w)$. Otra pareja con el mismo v no interviene y, para $v'\ne v$, la primalidad de m deja una única clase de I. Por tanto incluso $\mathbb E_I S_I(v,w)\le\pi(v,w)+\rho(1-\pi_v)$, que permite reemplazar $1+m\rho$ por $1+(m-1)\rho$ en el mayorante mediante las mismas dos aplicaciones de Jensen. El límite más laxo del texto es válido. El promedio de $H(W\mid V)$ a residuos previos fijos es el sumando de E porque $Y_j$ determina $Y_{j-1}$. El soporte del índice de mayor entropía tiene el tamaño exigido en (2). La equivalencia entre entropía cero y preservación de congruencias necesita la inducción que sí figura en la nota.

## Simultaneidad y escalas

Para cada corte, $0\le a_q(c)+iq<Bq\le Bn$ en los índices considerados. Con $m_j\le B$ el factor de pérdida es a lo sumo tres. En una violación de (4), al sustituir en (2) el tamaño del subconjunto testigo se cancela exactamente. Se puede elegir un solo testigo por corte después de ver los datos, sin unión sobre subconjuntos o cadenas. La multiplicidad máxima de un punto en todos los intervalos es $nB$, y el número de cortes es asintótico a $nL$ porque $B=o(L)$. El exponente de la cota de proporción dividido por $\sqrt{\log n}$ es $1+2\log3-6+o(1)<0$. Una cadena repitiendo un primo entre $B/2$ y B cumple la profundidad para n grande.

El lema de proyección funciona también para bloques trasladados de índices si I permanece independiente de q. La separación de los bloques de salidas usa $q>n/2$ y el extremo superior abierto. Es correcta incluso en $r=0$ y para $L=2m$. En el régimen asintótico de (6), escribiendo $x=\log L$, el logaritmo del número de bloques es $\log x-\log\log x+O(1)$ y $\log m=x(1-o(1))$. El término de redondeo de la profundidad aporta $O(1)$ antes de multiplicar por $\log L$. Queda $(\log L)(\log\log L)\le(\log2+o(1))\log n$. La separación en subsucesiones de la nota da el denominador anunciado y no presupone que L sea polinómico en este último argumento.

## Ejecución

En el programa las llaves condicionantes de (1) son los pares $(i,x)$ y el tamaño de la muestra es BM. Por eso la exponencial del término de E se eleva a B y el producto de factores se eleva a BM. En (2) y (5) la escala es M. Reproduje por ejecución los resultados 6912, 180 y las parejas de cinco bloques con tamaños de unión 63511 y 82366. Los ensayos no producen una obstrucción de Hall. El argumento no fuerza entropía pequeña de los inicios para residuos independientes. Dictamen de IA, sin revisión humana ni formalización.

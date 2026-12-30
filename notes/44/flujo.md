# Transportar filas de una parábola a posiciones arbitrarias

## 1. Una obstrucción para el coste medio

Fijemos $f(x)=ax^2+bx+d$ sobre $\mathbf F_p$ con $a\ne0$, para p primo impar. Sea E una familia de filas de $[0,p)$ y sean $m_i$ enteros distintos, $i\in E$, tales que
$$
               m_i\equiv f(i)\pmod p,\qquad \{m_i:i\in E\}
               \quad\text{es Sidon en los enteros}.
$$
No hay restricción de intervalo ni de orden para los $m_i$. Escribamos $\delta=1-|E|/p$, $g_i=m_i/p-i$ para $i\in E$ y $g_i=0$ fuera de E. Para todo p suficientemente grande, uniformemente para $1\le K\le p^{1/32}$, se tiene
$$
 \left(\delta+\frac{\#\{i:|g_i|>K\}}p\right)
 \left(1+\frac1p\sum_{|g_i|\le K}g_i^2\right)\ge\frac1{50000}. \tag{1}
$$
En particular para conservar $p-o(p)$ filas la distancia media respecto de la colocación inicial debe divergir incluso en unidades de filas. Más precisamente
$$
             \frac1p\sum_i |g_i| \ \gg\
             \log\min(p,1/\delta)-O(1), \tag{2}
$$
con $1/0=+\infty$. Al medir desde $pi+f(i)$ en lugar de $pi$ el coste por fila cambia en menos de uno.

## 2. Diferencias del mismo residuo

Sea $H=\lfloor p^{7/8}\rfloor$. Escogemos T uniforme en $\mathbf F_p$ y h uniforme en $[1,H]$, independientemente. En fórmulas reales T toma su representante entre 0 y $p-1$. Para $0<i<p$ sean $x_i,y_i$ los únicos residuos que cumplen
$$
          y_i=x_i+i,\qquad f(y_i)-f(x_i)=T\pmod p.
$$
Para cada i fijo, tanto $x_i$ como $y_i$ son uniformes al variar T porque $2ai$ es invertible.

Escribamos $u_i=g_i{\bf1}_{|g_i|\le K}$, $Q=p^{-1}\sum_i u_i^2$ y $\eta_i=u_{y_i}-u_{x_i}$. Para
$$
                       n=\lceil4096(1+Q)\rceil
$$
se tiene
$$
   \mathbb E\left|\frac1n\sum_{j=0}^{n-1}\eta_{h+j}\right|
          \le 2\sqrt{Q/n}+o(1). \tag{3}
$$
En efecto los términos diagonales en el segundo momento son a lo sumo $4Q$. Para $0\le j<j'<n$ las cuatro parejas cruzadas entre $(x_{h+j},y_{h+j})$ y $(y_{h+j'},x_{h+j'})$ tienen media del producto de las u igual a $(\mathbb E u)^2+o(1)$, uniformemente.

Para comprobar esta última afirmación, dividir las cuatro coordenadas y el paso $h+j$ por $r=j'-j$ en el cuerpo, sustituyendo f por $f(rX)$ y los pesos por $u_{rX}$. Se obtiene exactamente el sistema de [cuadrática §2](cuadratica.md) con B igual a cero. La restricción $h+j\in[1+j,H+j]$ se impone por Fourier en el paso, ahora dilatado. La suma de módulos de los coeficientes normalizados de un intervalo es $O(\log p)$, por la cota de progresión geométrica $O(\min(H/p,1/|m|))$ con frecuencias centradas no nulas. La dilatación solo los permuta. La prueba de (3) de aquella nota da error antes de dividir de $O(p^{7/4})$ para pesos de módulo uno, uniforme en la frecuencia del paso, pues se usa solo que sea cero o no módulo p. La otra frecuencia se toma cero. Cada paso permitido y cada T identifican una solución única, ya que $H+n<p$. El error en cada media es por tanto
$$
 O\left(\frac{K^2 p^{7/4}\log p}{pH}\right)=o(1).
$$
Al desarrollar el producto de las diferencias los términos principales se cancelan. Así el segundo momento de la media es $\le4Q/n+o(1)$, lo que da (3).

## 3. Flujo entero

Fijado T, tomamos como entradas los i de $[1,H]$ para los que $x_i,y_i$ están en E con $|g|\le K$ y $x_i+i<p$ como enteros. A cada entrada le corresponde la salida
$$
              d_i=\frac{m_{y_i}-m_{x_i}-T}{p}
                  =i+R_i,\qquad R_i=\eta_i-T/p.
$$
Es un entero. No se exige que esté en $[1,H]$. Las salidas son distintas porque de una diferencia no nula se recupera la pareja ordenada y luego i. Además $|R_i|\le 2K+1$ y
$$
          \mathbb E_T\sum_{\text{entradas }i}R_i^2\le H(6Q+3) \tag{4}
$$
por la desigualdad del cuadrado de tres términos y la uniformidad de los extremos.

Pongamos $\Delta=\delta+p^{-1}\#\{i:|g_i|>K\}$. La cantidad esperada de sitios de $[1,H]$ sin entrada es $\le H(2\Delta+H/p)$ por unión y uniformidad. La cantidad sin salida es a lo sumo la cantidad sin entrada más $4K+2$ por las salidas exteriores. Llamamos limpio al bloque $[h,h+n-1]$ si está en $[1,H]$ y todos sus sitios son entradas y salidas. Por unión
$$
         \mathbb P(\text{no limpio})\le4n\Delta+o(1), \tag{5}
$$
ya que cada sitio afecta a lo sumo n orígenes y $n(H/p+(K+1)/H)=o(1)$.

Por cada corte j, sea $F_j$ el número de transportes que pasan de $i\le j$ a $d_i>j$ menos los que pasan de $i>j$ a $d_i\le j$. Así $F_j-F_{j-1}$ es el indicador de entrada en j menos el de salida. En un bloque limpio $F_j$ es un entero constante. Definamos $R_i=0$ donde no haya entrada, incluido fuera de $[1,H]$. Tenemos
$$
  \mathbb E\left|\frac1n\sum_{j=h}^{h+n-1}(F_j-R_j)\right|
       \le\frac{12Q+6}n. \tag{6}
$$
En efecto el transporte desde i aporta su signo en $|R_i|$ cortes consecutivos, cada uno a distancia a lo sumo $|R_i|$ de i. Para comparar con $R_i$ concentrado en i, un corte a distancia d cambia el indicador de pertenencia al bloque en no más de $2d$ orígenes h. Por suma de valores absolutos, el coste antes de dividir por $nH$ es $\le2\sum_{\text{entradas}}R_i^2$. Aplicar (4).

## 4. Cierre

En un bloque limpio la distancia de $T/p$ al entero $-F_h$ está acotada por la suma de los valores absolutos de las medias de (3) y (6). En los otros bloques usamos que la distancia al entero más próximo no supera $1/2$. De (3), (5) y (6),
$$
 1/4-o(1)\le 2\sqrt{Q/n}+(12Q+6)/n+2n\Delta+o(1).
$$
Si $\Delta(1+Q)<1/50000$ el lado derecho es a lo sumo $1/32+12/4096+8194/50000+o(1)<1/4$, absurdo.

Pongamos $V(K)=p^{-1}\sum_i\min(K^2,g_i^2)$. Por (1),
$$
 1/50000\le\big(\delta+V(K)/K^2\big)(1+V(K)).
$$
Si $\delta K^2\le1/200000$, el primer término del desarrollo es $\le1/100000$ y por tanto $1+V(K)\ge K/\sqrt{100000}$. Sumar tras dividir por K en los K diádicos admisibles. La suma de $\min(K^2,g^2)/K$ para un g fijo no supera $4|g|$ por las dos series geométricas. Hay $\gg\log\min(p,1/\delta)-O(1)$ escalas, lo que prueba (2).

## 5. Dos comprobaciones

En revisión de grafos se observó que (1) se refuerza a $1/6400$ escogiendo $n=\lceil320(1+Q)\rceil$, pues $2/\sqrt{320}+12/320+642/6400<1/4$. Además se admite $K\le p^{1/16-\epsilon}$ para cada $\epsilon>0$ fijo, con umbral dependiente de este, pues los errores de mezcla y borde son $O(p^{-2\epsilon}\log p)$ en ese rango.

Como ensayo separado de construcción, [lifts.py](../../experiments/44/lifts.py) exige Sidonicidad **módulo** $p^2$ y todas las p filas. Equivale a pedir multiplicidades de residuos como las de $i^2$ por cambio afín invertible, completando cuadrados y multiplicando por la inversa del coeficiente principal. Se traslada la marca única de residuo cero al origen y se multiplica por la inversa de una elegida de residuo uno. La unidad usada es uno módulo p, luego se preservan todas las clases. Para cada residuo cuadrático no nulo se enumeran las parejas no ordenadas de levantamientos, comprobando diferencias sin signo con el menor de $d,p^2-d$. Repetir una diferencia hace imposible cualquier prolongación de esa rama. Se obtuvo

| p | marcas módulo el cuadrado |
| --- | --- |
| 3 | 0, 1, 4 |
| 5 | 0, 1, 6, 4, 14 |
| 7 | 0, 1, 8, 30, 44, 18, 46 |
| 11 y 13 | ninguna |

Estos casos no excluyen soluciones enteras, ni modelos con menos filas, ni una familia asintótica de levantamientos modulares.

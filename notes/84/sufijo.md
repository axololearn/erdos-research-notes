# Dos listas cuya suma tiene poca masa en cada sufijo

30 de diciembre de 2026 UTC. [Fuentes y antecedentes](frontera.md). Lema auxiliar para el problema de las [marcas](diametro.md).

## 1. Lema

Sean $k\ge2$ y $t\ge1$ enteros. Sean $A,B,C\subseteq[0,t)$ enteros con $0\in A\cap B$ y $(A+B)\cap[0,t)\subseteq C$. Si
$$
 k|C\cap[t-m,t)|<m\quad (1\le m\le t),
$$
entonces $(k+1)(|A|+|B|)\le2t$. La igualdad se alcanza exactamente cuando $k+1$ divide a $t$ y A y B constan de todos los múltiplos de $k+1$ en el intervalo, sujeto a la hipótesis sobre C.

## 2. Prueba y estabilidad

Sea $a=\max A$ y $m=\min(\{t\}\cup\{b\in B:a+b\ge t\})$. Por $a\in C$ se tiene $k+1\le t-a\le m$. Los conjuntos
$$
 A\cap[t-m,t),\qquad a+(B\cap[0,m))
$$
están en el sufijo de C de tamaño m y se cortan exactamente en a. Si s es la suma de sus tamaños,
$$
 s\le1+\lfloor(m-1)/k\rfloor,\qquad
 k(2m-(k+1)s)\ge(k-1)(m-k-1).
$$

Se retira ese bloque de ambas entradas. Si $m=t$ hemos acabado. En caso contrario el nuevo intervalo tiene longitud $t-m$. Se conservan A por debajo de $t-m$ y B desde m trasladado por $-m$. Ambos contienen cero, y el nuevo C es el sufijo original desde m trasladado por $-m$. Las hipótesis se heredan, pues los sufijos examinados siguen siéndolo de la misma longitud en el intervalo anterior. Sumar la desigualdad prueba el lema. Aunque los sufijos examinados de C pueden solaparse, las partes retiradas de las **entradas** son disjuntas y los tamaños m suman t.

Con $E=2t-(k+1)(|A|+|B|)$ la longitud conjunta de los bloques de tamaño mayor que $k+1$ no supera $k(k+2)E/(k-1)$, ya que $m\le(k+2)(m-k-1)$ en ellos. Los bloques de longitud $k+1$ obligan a $a=t-k-1$ con la t de esa etapa y sólo retiran a y el cero de B. Cada serie consecutiva de esos bloques deja una progresión de paso $k+1$ en cada entrada original, leída en sentidos opuestos. Esto demuestra la necesidad en igualdad. Para la suficiencia basta contar. Se puede tomar C igual a A en ese ejemplo, pues cada sufijo de longitud m contiene $\lfloor m/(k+1)\rfloor$ múltiplos.

## 3. Redondeo y alcance

Para $k=2$ se paga a lo sumo $2t/3$. Si $t=3$ las dos entradas son necesariamente $\{0\}$. Si $t=4$ también, pues C tiene menos de dos elementos y contiene ambas. Para $t=3q+1$ o $3q+2$ la tentativa de usar todos los múltiplos de tres sitúa el último en un sufijo de tamaño uno o dos, lo que viola la desigualdad estricta. Con desigualdad débil los pares en un intervalo de longitud par ya incumplirían la conclusión.

Al proyectar marcas sobre un camino de diámetro d se pueden registrar para una marca de altura h en x las dos posiciones $x-h$ y $d-x-h$. Entre marcas de centros ordenados la suma de la primera coordenada izquierda y la segunda derecha es d menos la distancia. Si las alturas no superan H, cualquier suma menor que $d-2H$ proviene de centros estrictamente ordenados. La condición de escasez del lema exige control de **todos** los sufijos incluidos los cortos en el intervalo elegido. El lema solo no da el exponente $1/2$ para las marcas arbitrarias.

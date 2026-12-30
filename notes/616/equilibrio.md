# Equilibrar las pérdidas de las tres filas

30 de diciembre UTC. [Contexto](frontera.md), apartado D. Se usan la notación y las cotas de [dobles](dobles.md) y del manuscrito de [Osorio Oviedo](https://github.com/osvo/erdos-616-adaptive-exclusions/blob/790892853f6f9a91509de9512ac6f86b430af9a3/improve616.tex), citado como O. Cada fila es una arista de la familia, y cada columna es la lista de filas que contienen un punto dado. Las dos primeras secciones se aplican en toda la franja hipotética $r=5t+k$, $1\le k<t/3$.

## 1. Cambiar una de las tres filas

En la reducción finita de [cadena](cadena.md) sea $m=t+s$ el mínimo de las intersecciones por parejas, $r+2=5t+3s+\Delta$ y $u=s+\Delta$. Entonces $1\le s\le u\le k$. Consideramos estados de tres filas $A_1,A_2,A_3$ con
$$
 |A_j\cap A_k|=m+x_i,\quad 0\le x_i\le\Delta,\qquad
 q=|A_1\cap A_2\cap A_3|\le s+\max_i x_i.
$$
Aquí i,j,k son tres índices distintos de 1 a 3. Para cambiar la fila i fijamos la pareja opuesta con intersección P de tamaño $m+x_i$. Pedimos una fila D que evite una t-parte de P que contenga la intersección triple. Se puede, pues $q\le u<t$. Tras el cambio, la terna es aún un estado. En efecto la nueva intersección triple tiene a lo sumo $s+x_i$ puntos y las dos parejas nuevas cortan en a lo sumo $m+\Delta$ por [propagación §1](propagacion.md). Para iniciar se toma una pareja mínima y se añade cualquier fila que evite t puntos de su intersección.

Sea $p=x_1+x_2+x_3$ y $\lambda=p+s-q\ge0$. El exceso de la terna es $3t+2s+\lambda$, contando dos incidencias por cada columna triple y una por cada columna doble. Con primas para el nuevo estado y
$$
 J_i(D)=|(A_i\cap D)\setminus(A_j\cup A_k)|,
$$
la cota de las cuatro filas, que tienen intersección vacía, da
$$
                \lambda+\lambda'+J_i(D)\le\Delta+x_i .             \tag{1}
$$
En efecto D toca las dos fijas en $2t+s+\lambda'-x_i$ puntos de su unión. En particular $\lambda'\ge0$ es precisamente el coste del elemento D en una lista de O, pues vale
$$
    \lambda'=(s+x_i-q')+(|D\cap A_j|-m)+(|D\cap A_k|-m).
$$

## 2. Una elección simultánea para cualquier regla

Para cada estado y cada i se puede fijar **cualquier** distribución de cambios admitidos de esa posición. Sea $L_i$ el valor esperado de $\lambda'$ en ese cambio y $L=\sum_i L_i$. Existe un estado con
$$
                   24.06p\le16\lambda+7.98L.                    \tag{2}
$$
No se presupone que dos intersecciones de parejas distintas se solapen.

En efecto, elegir al azar una de las tres posiciones con igual probabilidad y aplicar la regla. Tomar una distribución estacionaria del proceso finito. Basta promediar las primeras n leyes y pasar a un límite subsecuencial, pues al dar un paso la diferencia con ese promedio tiende a cero. Bajo esta distribución
$$
    \mathbb E L=3\mathbb E\lambda,\qquad
    \mathbb E q=\mathbb E q'\le s+\tfrac13\mathbb E p,
     \qquad \mathbb E\lambda\ge\tfrac23\mathbb E p .
$$
Como $(16+3\cdot7.98)2/3>24.06$, hay un estado que satisface (2). Las mismas identidades y (1) dan además
$$
              \mathbb E p+\mathbb E J_i(D)\le\Delta ,
$$
con el índice elegido uniformemente.

## 3. Usar listas en la regla

Ahora suponer $t\ge2700u$. En cada estado y posición tomar como regla la distribución uniforme en una lista de O sobre la pareja opuesta, designando la parte triple para excluirla. Se eligen disjuntas tantas partes de tamaño $s+x_i$ de P fuera de la parte triple como quepan y se toma por cada parte una fila que evite su complemento en P. La longitud $N_i\ge2697$ resulta de $N_i\ge(t-3u)/(s+x_i)$. En todo lo que sigue se fija un estado que cumpla (2) para esta regla.

Mantener las regiones $G_i$, su unión con la parte común U y las extracciones $D_i$ independientes de O, *Choosing three targets together*. Es decir, U es la unión de las tres filas iniciales y $G_i$ contiene las columnas de incidencia doble en las dos filas distintas de i y las de incidencia simple en i. Escribir $w=s+\Delta-\lambda$. Entonces
$$
 \begin{aligned}
    |D_i\cap U|&\le 2t+w,\\
    d_i=\mathbb E|D_i\cap G_i|&\le w+2x_i-L_i,\\
    \mathbb E|(D_i\cap D_i')\setminus U|
       &\le v_i=\Delta+3.02s+4.02x_i-1.99L_i                       \tag{3}
 \end{aligned}
$$
para una copia independiente $D_i'$. La primera es la condición de las cuatro filas. Para la segunda, $|D_i\cap G_i|=q'+J_i(D_i)$ y se usa (1).
Para la tercera usar (pair) de O. Condicionando a entradas distintas, la coincidencia exterior media es a lo sumo $\Delta+x_i-2L_i$, pues las dos marginales siguen uniformes. En una repetición se paga a lo sumo $3t+2s+\Delta+x_i$. Ahora $2(1-1/N_i)\ge1.99$ y $(3t+2s)/N_i\le3.02(s+x_i)$.

## 4. El presupuesto para las tres regiones

En las tres listas, sumando (3), tenemos
$$
 D_0=\sum d_i\le3w+2p-L,\qquad V_0=\sum v_i=3\Delta+9.06s+4.02p-1.99L .
$$
Para cada $G_k$ elegir la unidad $X_k$ por las mayores sumas de probabilidades de las otras dos listas, y poner $S_i=X_j+X_k$. Como en *Joint rounding* de O, definir
$$
 B_{ij}=d_i+d_j+(v_i+v_j)/2-s,\qquad
 g_{ik}=\mathbb E|D_i\cap G_k|-t\quad(i\ne k),\quad
 r_k=g_{ik}+g_{jk}.
$$
Se aplican las mismas desigualdades $g_{ik}\ge-B_{ij}$, $g_{ik}+g_{ij}\le w-d_i$ y
$$
 \sum_i \mathbb E|S_i\setminus D_i|\le2\sum_{i<j}B_{ij}+\sum_k (r_k)_+ .
$$
En efecto los cruces de dos filas son de tamaño al menos m, aun si coinciden, y la intersección media fuera de U cuesta por cuadrados a lo sumo la semisuma de los $v_i$. Las tres regiones tienen al menos t puntos por $r-2m-2\Delta\ge t$. Así sólo cambia la evaluación numérica posterior a la elección.

Se tiene
$$
 \sum_{i<j}B_{ij}=2D_0+V_0-3s\le9\Delta+12.06s+8.02p-6\lambda-3.99L .
$$
Además
$$
     \sum (r_k)_+\le 7\Delta+9.04s+8.02p-4\lambda .
$$
En efecto este último lado es no negativo porque $\lambda\le s+p$. Si los tres $r_k$ son no negativos usar $3w-D_0$, suficiente por la misma razón. Si sólo $r_k$ es negativo usar
$$
 3w-D_0+2B_{ij}\le5w+2p+2\Delta+6.04s+4.02p-2s.
$$
Si sólo $r_k$ es positivo usar
$$
 2w-d_i-d_j+B_{ik}+B_{jk}
 \le4w+4x_k+2\Delta+6.04s+2.01(p+x_k)-2s .
$$
Así, por (2),
$$
        \sum_i\mathbb E|S_i\setminus D_i|
        \le25\Delta+33.16s+24.06p-16\lambda-7.98L
        \le25\Delta+33.16s.                                      \tag{4}
$$

## 5. Selección de los tres soportes

Usar el procedimiento de *Selecting the supporting pairs* de O, eligiendo dos entradas distintas al azar en cada lista y conservándolas sólo si pasan su prueba de testigos. La probabilidad de retención por lista supera $.9977$ porque $6/(2697-1)<.0023$. Sean $j_i,a_i$ las pérdidas del soporte recortado como en [dobles §1](dobles.md).

Antes del descarte $\sum\mathbb E j_i\le53\Delta+66.32s$ por (4) y el posible recorte de a lo sumo $\Delta$ puntos en cada caso, según (pair). Con $\alpha_i=1-1/N_i\ge.9996$, el mismo argumento de cuadrados que en O da
$$
 \begin{aligned}
 \sum_i\alpha_i\mathbb E_{\rm dist} a_i
 &\le 3\Delta-p-6s+4D_0+V_0+3.02(3s+p)\\
 &\le 18\Delta+24.12s+14.04p-12\lambda-5.99L
 \le 18\Delta+24.12s .
 \end{aligned}
$$
En efecto se usan $M_i=2t+\Delta-x_i$ como topes de intersección de entradas distintas y $(r-M_i)/N_i\le3.02(s+x_i)$ para las diagonales. Para la última desigualdad basta multiplicar (2) por $3/4$.

Por esperanza tras los descartes se pueden escoger los soportes con
$$
     C_i=j_i+4a_i+24\Delta+7s,\qquad
     \sum_i C_i\le198\Delta+185s .                                \tag{5}
$$
Las cuentas son $72+(53+72/.9996)/.9977<198$ y $21+(66.32+96.48/.9996)/.9977<185$. Los costes $C_i$ llevan un sumando fijo menor que en O. Aún hay que justificar el uso de estos costes en la compleción. Esto se hace por separado.

## 6. Un solo estado para todas las reglas

El razonamiento estacionario de §2 proporciona además la cuenta de J, pero para (2) basta un mínimo determinista. En particular se puede invertir el orden de los cuantificadores. Entre todos los estados tomar uno que minimice
$$
                           5p-2\lambda .
$$
Para **todo** reemplazo admisible en posición i se tiene
$$
 5p-2\lambda\le 5p'-2\lambda'\le 3\lambda'+5x_i.
$$
En efecto $\lambda'=p'+s-q'\ge p'-x_i$. Vale incluso para una fila nueva que no haya evitado la intersección triple antigua, si la terna resultante es un estado y $q'\le s+x_i$. Al sumar las tres desigualdades con medias arbitrarias en cada posición sale
$$
                    10p\le6\lambda+3L .
$$
Como $\lambda$ es no negativa, esto implica (2), con $26.60p$ en lugar de $24.06p$. Para (3) y la aplicación a los soportes se mantienen las exclusiones designadas.

# Dos formas de concentración de los primeros aciertos

31 de diciembre UTC. [Antecedentes](frontera.md). Usamos los espacios y la notación de [acoplar](acoplar.md). Aquí **no hay cota sobre el cociente** $n/q$. Se distingue cuándo se puede representar cada módulo elegido como divisor de un vector con ley dominada por $\lambda$.

## 1. Alternativa

Para $X,m$ enteros positivos tomar los $n\le X$ con primer acierto $q(n)>m$, excluyendo los n sin aciertos, y darles peso $w_n=1/(nH_X)$. Escribir $w_q^*=\sum_{n:q(n)=q}w_n$ y $Q=\{q:w_q^*>0\}$. Si la contribución de estas colas no tiende uniformemente a cero cuando m crece, podemos tomar niveles $(X,m)$ con $m\to\infty$ y masa total al menos $\delta>0$. Esto es necesario para un contraejemplo al problema 25, pues para cada m fijo la densidad de los aciertos hasta m es $\mu(U_m)$, por periodicidad salvo al comienzo.

Tras pasar a una subsucesión existe por lo menos una de las siguientes alternativas.

* **Trayectorias.** Hay una ley $\pi$ de $(z,Y)$ con $\pi_z\le C\mu,\ \pi_Y\le C\lambda,\ \pi_z(V)=1$. En cada nivel j hay una función medible parcial $n_j(Y)$ que asigna uno de los enteros de ese nivel, con $q(n_j(Y))\mid Y$ (orden por orden). Para $\pi$-casi todo par y para cada entero $b>0$ hay un conjunto de j de densidad inferior positiva en que la asignación está definida y $n_j(Y)\equiv z\bmod b$. Se obtienen la cota de información y el árbol del §3.
* **Concentración.** Hay conjuntos de módulos $D_j\subseteq Q_j$ de cada nivel tales que
$$
   \sum_{q\notin D_j} w_q^*=o(1),\qquad
   \lambda\{\exists q\in D_j:\ q\mid Y\}=o(1).
$$
Ambos errores se pueden exigir menores que cualquier sucesión positiva prefijada. Las conclusiones del §4 impiden, en particular, que quede peso positivo con cociente acotado o con segundo momento acotado de la función de múltiplos allí indicada.

## 2. Demostración por transporte

En un nivel partir el espacio de Y según la lista de módulos de Q que dividen a Y. Hay un número finito de celdas. El máximo peso que se puede asignar a puntos Y, usando a lo sumo $w_n$ por entero y a lo sumo la medida $\lambda$ por celda, con $q(n)\mid Y$, es
$$
  \rho=\min_{D\subseteq Q}\left(
       \sum_{q\notin D}w_q^*+\lambda\{\exists q\in D:\ q\mid Y\}\right). \tag{1}
$$
En efecto unir la fuente a cada n con capacidad $w_n$, cada n con las celdas permitidas con capacidad dos y cada celda al sumidero con su medida. El corte mínimo tiene coste a lo sumo uno. Si conserva con la fuente un n, debe conservar sus celdas y puede conservar todos los enteros del mismo módulo sin aumentar su coste. Para D de módulos conservados basta retener con la fuente las celdas alcanzadas por ellos. Esto da (1) por el teorema de flujo máximo y corte mínimo. Toda celda de medida positiva se puede partir según el flujo recibido, pues hay infinitas coordenadas independientes libres y el producto de sus mayores masas puntuales es cero por Mertens. Así se consigue una función parcial con masa $\rho$.

Si $\rho$ tiende a cero aplicamos (1) para la segunda alternativa. De lo contrario restringimos a niveles con $\rho\ge1/C>0$. Para un cilindro A promediar las funciones $1_{\{n_j(Y)\text{ definido},\ n_j(Y)\in A\}}/\rho_j$ en la subsucesión común de [acoplar §2](acoplar.md). Su integral está acotada por $C\sum_{n\le X_j,n\in A}1/(nH_{X_j})$ y para el espacio completo vale uno. La misma prueba por extracción casi ortogonal da $\pi$ y las frecuencias anunciadas. Para cada h fijo la masa de $U_h$ se anula pues una vez $m_j>h$ todos los enteros usados superan h y evitan esos módulos. Los niveles pueden exigirse tan separados como se quiera.

## 3. Información y árbol

Para cada conjunto finito F de primos que incluya los primos hasta h escribir $B_F=\prod_{p\in F}p^{Y_p}$ y $A_F=z\bmod B_F$. Si $\tau_h=0$ la alternativa de trayectorias es imposible. En otro caso, en nats,
$$
        I_\pi(A_F;Y_{F^c}\mid Y_F)\ge\log(1/\tau_h)-2\log C.
$$
En la prueba de [acoplar §3](acoplar.md) sustituir los dos primeros requisitos del suceso T por
$$
             q_F\mid B_F,\qquad a_q\equiv A_F\bmod q_F.
$$
Sigue siendo medible con los mismos datos. Tiene probabilidad uno por las frecuencias aplicadas a $b=B_F$ y $m_j\to\infty$. Tras volver a sortear la cola, se comprime la unión de las clases en los primos fuera de F exactamente como allí, pues la parte fija de z sigue siendo compatible con cada clase seleccionada. La misma cota de entropía relativa da el resultado.

Para un conjunto de y de medida $\lambda$ positiva se obtiene un árbol de trayectorias. Las conclusiones de [ramificar §§1–5](ramificar.md) sobre disminuciones finitas, frecuencias, residuos distintos y órdenes incomparables se mantienen usando $n_j(y')$ y $q(n_j(y'))\mid y'$ en cada par $(z',y')$. Para ello tomar un compacto H como en aquella prueba. En la cota de la probabilidad de $E_a$ reemplazar los múltiplos de $q/b$ por los de $q/q_{\le h}$ con $q_{\le h}\mid b$ y $a_q\equiv a\bmod q_{\le h}$, donde $b=Q_h(y)$. Las frecuencias en cada trayectoria testigo dan la inclusión en esa unión. Un único $z'$ con ese a sigue permitiendo acotarla por $h_h(z')$ al comprimir, como en el párrafo anterior. El resto de la construcción usa sólo esa cota y el orden sobre las coordenadas. Los residuos distinguen las subsecuencias de **enteros** de dos ramas. Ya no se afirma que se distingan como clases completas ni que todos los módulos en una profundidad sean cocientes fijos del mismo producto, pues sus partes en el prefijo pueden ser divisores propios de b.

## 4. Coste de la concentración

Si $D\subseteq Q$, escribir $\alpha=\lambda(\exists q\in D:q\mid Y)$. Para todo $K\ge1$,
$$
   \sum_{\substack{q(n)\in D\\ n\le Kq(n)}}w_n
       \le \frac{(1+\log K)\alpha}{H_X\prod_{p\le X}(1-1/p)}
       \ll (1+\log K)\alpha.                                      \tag{2}
$$
En efecto, para cada q la suma sobre $n=a_q+tq$ se acota con la suma armónica hasta K. Los sucesos $Q_X(Y)=q$ son disjuntos, implican $q\mid Y$ y tienen probabilidad $q^{-1}\prod_{p\le X}(1-1/p)$. Esto prueba (2) por Mertens.

Para toda $D'\subseteq D$ tenemos
$$
 \left(\sum_{q\in D'}w_q^*\right)^2
   \le \alpha\sum_{q,r\in D'} w_q^*w_r^*\gcd(q,r).                 \tag{3}
$$
Basta Cauchy para $Z=\sum_{q\in D'}qw_q^*1_{q\mid Y}$, de media $\sum_{q\in D'} w_q^*$, usando que el cruce de dos sucesos tiene medida $1/\operatorname{mcm}(q,r)$. Así en la alternativa de concentración el segundo momento diverge en cada parte de peso separado de cero, y se pueden exigir $n/q(n)>K_j$ salvo peso despreciable para cualquier sucesión $K_j$ prefijada, por extracción y (2).

La presencia de una de las dos alternativas es una condición necesaria. No se ha descartado ninguna para asignaciones generales ni se afirma que produzcan por sí solas un contraejemplo.

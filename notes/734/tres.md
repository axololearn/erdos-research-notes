# Tres plantillas con pendiente compartida no bastan

29 de diciembre de 2026 UTC. Obstrucción a intentar una tercera plantilla parabólica para completar los pares, aun si se eligen de nuevo todos los soportes. Lectura adversarial de IA documentada en REVIEW.md.

## Sistema local

En una celda llena fijar la pendiente a que recuperan las tres plantillas de [la construcción](esfera.md), tomando tres coeficientes $\beta_e$ no nulos distintos. Escribir $v=(x+y)/2$ para el punto medio de dos grupos distintos, y t para la diferencia de la coordenada z dividida por $x-y$. La columna física u en e satisface $t=2\beta_e(v-u)$. Numerar las posiciones de cada plantilla por $-2\beta_e u$. Para cada grupo x sean $A_{x,e}$ los conjuntos de posiciones activas. La unicidad exigiría
$$
 \sum_{e=1}^3\mathbf1_{A_{x,e}\cap A_{y,e}}(t+w_e v)=1
 \qquad(x\ne y,\quad t\in\mathbb F_p),\qquad w_e=-2\beta_e.
$$
Esto permite cualesquiera soportes y reindexaciones de las columnas sin alterar las fórmulas físicas. Suponemos que cada posición en cada plantilla está activa en a lo sumo $(1-c)p$ grupos, siendo c positivo fijo. Probaremos la imposibilidad del sistema para p primo impar suficientemente grande.

## Una suma restringida

Sean U y V conjuntos no vacíos del cuerpo con $r=|U|$, $s=|V|$. Sean $\alpha,\beta$ no nulos y $\alpha+\beta=1$. Para D arbitrario,
$$
 S=\{\alpha u+\beta v:u\in U,\ v\in V,\ u-v\ne D\}
 \quad\text{satisface}\quad |S|\ge N=\min(p-1,r+s-3).
$$
Si $N\le0$ es inmediato. Si no, elegir enteros $0\le a<r$, $0\le b<s$ con $a+b=N$ y $a\beta-b\alpha\ne0$ en el cuerpo. Si alguno de los tamaños es uno se hace directamente. En otro caso el intervalo desde $\max(0,N-s+1)$ hasta $\min(N,r-1)$ contiene dos enteros consecutivos porque $1\le N\le r+s-3$, y la expresión cambia en una unidad.

Si $|S|<N$, ampliar S a C de tamaño $N-1$. El polinomio
$$
 (X-Y-D)\prod_{z\in C}(\alpha X+\beta Y-z)
$$
se anula en $U\times V$. Su coeficiente de $X^aY^b$ es
$$
 \frac{(N-1)!}{a!b!}\alpha^{a-1}\beta^{b-1}(a\beta-b\alpha)\ne0.
$$
Esto es imposible. En efecto, tomando subconjuntos de tamaños $a+1,b+1$ de U y V y reduciendo módulo los dos polinomios mónicos de raíces respectivas en X e Y, el coeficiente de ese monomio no cambia porque el grado total inicial es N y toda reducción baja el grado. El resto se anula en la subrejilla y tiene grados individuales a lo sumo a y b, por lo que es nulo aplicando dos veces la cota de raíces.

## Aplicación a los tres conjuntos ausentes

Para x fijo sin plantilla completa, escribir $U_e=\mathbb F_p\setminus A_{x,e}$ y reordenar para que $|U_3|$ sea máximo. Las posiciones $u_1=t+w_1 v$ y $u_2=t+w_2 v$ determinan t y v. La tercera es $\alpha u_1+\beta u_2$ con ambos coeficientes no nulos de suma uno. El único punto medio excluido es $v=x$, equivalente a $u_1-u_2=(w_1-w_2)x$. Por tanto la suma restringida de $U_1,U_2$ es disjunta de $U_3$, pues una terna ausente dejaría sin cubrir la pareja de grupos $x,2v-x$ a la posición t. Si $|U_3|\ge2$, la alternativa $N=p-1$ resulta imposible, luego $\sum_e|U_e|\le p+3$. También vale si $|U_3|=1$. Así
$$
 \sum_e|A_{x,e}|\ge 2p-3.
$$

Las excepciones con una plantilla e completa son $O_c(1)$. Cada una necesita al menos $cp$ posiciones entre las otras dos plantillas, pues al promediar sobre los otros $p-1$ grupos la primera cubre a lo sumo $p((1-c)p-1)/(p-1)$ valores de t. Dos excepciones completas en e no pueden compartir ninguna posición de esas otras plantillas porque ya cubren todos sus t en e. Luego hay a lo sumo $2/c$ por e.

Finalmente escribir $d_{e,u}$ para las ocupaciones de columna y $M=\sum d_{e,u}$. La cota por grupos da $M\ge 2p^2-O_c(p)$. La unicidad exige $\sum d_{e,u}(d_{e,u}-1)=p^2(p-1)$ por suma sobre t y parejas ordenadas. Por Cauchy,
$$
 M^2\le 3p\big(p^2(p-1)+M\big)\le3p^4+6p^3,
$$
contradicción para p grande. Esto no excluye cuatro plantillas ni tres cuyas etiquetas no tengan la pendiente común.

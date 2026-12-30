# Compleción de gráficas de Costas racionales a trozos

30 diciembre UTC. [Comparación y fuentes](frontera.md). Se permite que la segunda coordenada inicial no sea inyectiva. Los trozos se restringen por clases multiplicativas, pero las funciones racionales son arbitrarias y pueden incluso tener polos en los puntos suprimidos.

## 1. Proposición

Sea q potencia de un primo p y $r\mid q-1$. Partir $\mathbf F_q^\times$ en r clases $C_i=a_i(\mathbf F_q^\times)^r$ y tomar funciones $f_i\in\mathbf F_q(X)$ de grado a lo sumo d, $d\ge1$. Sea $D\subseteq\mathbf F_q^\times$ de complemento de tamaño h. Supongamos que
$$
          n=2rd,\qquad q\ge(4n)^4,\qquad h\le q/(16nr).
$$
Si los valores $f(x)=f_i(x)$ son finitos en $D\cap C_i$ y
$$
      \{(x,f(x)):x\in D\}\subseteq
           (\mathbf F_q^\times,\cdot)\times(\mathbf F_q,+)
$$
es Sidon, entonces $f_i$ es finita en **toda** $C_i$ y la gráfica completa es una gráfica de Costas circular. Por [Low y Schmidt, corolario 3](https://arxiv.org/pdf/2611.20974#page=3) en todo el grupo multiplicativo
$$
                  f(x)=b+L(x^s),
$$
con s coprimo con $q-1$ y L una biyección $\mathbf F_p$-lineal. La clasificación en q primo ya se conocía por Muratović-Ribić, Pott, Thomson y Wang. El paso de la gráfica parcial a la total que sigue no usa esa clasificación.

## 2. Rellenar fibras de una unión finita de rectas

Para cada i de 1 a r sea $g_i:\mathbf P^1\to\mathbf P^1$ una función racional no constante de grado a lo sumo n, invariante por $X\mapsto\zeta X$ para $\zeta^r=1$. Todas están definidas sobre $\mathbf F_q$. Supongamos que de cada recta se excluyen a lo sumo $2rh+2$ puntos racionales (incluidos el cero y el infinito) y que entre los puntos racionales conservados las coincidencias de imagen sólo son posibles en la misma recta y la misma órbita de las raíces r-ésimas de la unidad. Entonces para **cada** $y\in\mathbf P^1(\mathbf F_q)$ hay en total r preimágenes racionales en la unión disjunta de las r rectas, contando también los puntos excluidos y sin multiplicidades.

Primero podemos suponer separables las funciones. Extraer el máximo exponente $p^a$ con $g_i(X)=u_i(X^{p^a})$ y trabajar con $u_i$ en esa recta. Es una permutación de las entradas racionales que preserva los extremos, las órbitas como partición y el tamaño de lo excluido. La invariancia racional se conserva porque elevar a $p^a$ permuta las raíces r-ésimas.

En cada producto fibrado $g_i(X)=g_j(Y)$ las únicas componentes geométricas definidas sobre $\mathbf F_q$ son
$$
                     i=j,\qquad Y=\zeta X,\quad\zeta^r=1. \tag{1}
$$
En efecto, otra componente tendría ambos grados de proyección entre 1 y n, pues las funciones son no constantes. Su normalización es una curva proyectiva lisa de género a lo sumo $(n-1)^2$ por la fórmula del género en $\mathbf P^1\times\mathbf P^1$. Hasse–Weil da al menos
$$
                   q+1-2(n-1)^2\sqrt q\ge7q/8
$$
puntos racionales. Se pierden a lo sumo $2n(2rh+2)$ por puntos excluidos en las proyecciones y $2nr$ por los gráficos de (1). Cada gráfico, de bigrado $(1,1)$, corta en la normalización un divisor de grado a lo sumo $2n$. En conjunto se pierden a lo sumo $q/4+4n+2nr<7q/8$, contradicción.

Explicamos el paso de (1) a todas las fibras, incluidos los valores de ramificación. Usamos el argumento de [Guralnick, Tucker y Zieve, lemas 3.2, 4.1–4.3 y proposición 4.4](https://arxiv.org/pdf/math/0511276#page=14), aplicado simultáneamente. Sobre el cuerpo de funciones de la recta de llegada, tomar la extensión de Galois obtenida juntando todas las clausuras de Galois de las r cubiertas. Escribir A para su grupo y G para el subgrupo geométrico. Tomar $\phi\in A$ que induce Frobenius sobre las constantes. Sea $\Omega$ la unión disjunta de las fibras geométricas genéricas.

Para cualquier A-conjunto finito, la media sobre $\phi G$ de su número de fijos es el número de órbitas de G preservadas por $\phi$. En cada órbita preservada cada punto queda fijo con probabilidad inversa al tamaño de la órbita, y en las demás con probabilidad cero. Sobre $\Omega$ esta media es r, pues cada recta es geométricamente irreducible. Sobre $\Omega^2$ es $r^2$ por (1), ya que las órbitas geométricas en el par de fibras dan las componentes del producto fibrado y la estabilidad por Frobenius equivale a estar definidas sobre el cuerpo de partida. Así la varianza es cero. **Todo** elemento de $\phi G$ tiene exactamente r fijos en $\Omega$.

Sobre un y racional, fijar una plaza en la extensión común. La inercia I está en G y el grupo de descomposición contiene un levantamiento $\psi$ del Frobenius residual, necesariamente en $\phi G$. Las preimágenes geométricas corresponden a las órbitas de I, y las racionales a las órbitas de I estables por $\psi$. Es la descripción por plazas de las cubiertas normales de curvas, o el lema 3.2 citado en cada sumando. La misma media sobre $\psi I\subseteq\phi G$ da r y prueba la afirmación.

## 3. Aplicación a cada cociente

Fijar $\lambda\in\mathbf F_q^\times\setminus\{1\}$. Para cada i sea j el índice de la clase $\lambda C_i$. Usar las r funciones
$$
             g_i(X)=f_j(\lambda a_iX^r)-f_i(a_iX^r).
$$
Son de grado a lo sumo n e invariantes por las raíces de la unidad indicadas. Se conservan los X finitos no nulos con $x=a_i X^r$ y $\lambda x$ en D. En cada recta se excluyen a lo sumo $2rh+2$ puntos. La hipótesis Sidon exige unicidad de la diferencia con razón $\lambda$, por lo que cada coincidencia entre X conservados es de la forma (1). Quedan más de r puntos conservados por recta, descartando también las funciones constantes.

Si $f_i$ tuviera polo en $x_0\in C_i$, escoger una razón $\lambda$ en el subgrupo de potencias r-ésimas de modo que ni $\lambda x_0$ ni $x_0/\lambda$ sean polos. Se excluyen a lo sumo $2d$ razones y el subgrupo tiene orden $(q-1)/r>2d$. Entonces $j=i$, y sobre cada una de las dos entradas distintas $x_0,x_0/\lambda$ se obtienen r polos racionales de $g_i$. La fibra del infinito superaría r, en contradicción con §2.

Para cualquier razón distinta de la identidad, toda entrada $x\ne0$ da ahora r puntos racionales sobre el valor $f(\lambda x)-f(x)$. La cota de la fibra implica que la aplicación de diferencias es inyectiva. Su imagen omite exactamente un elemento del cuerpo. Como su suma es cero por permutación de las entradas y la suma de todo el cuerpo es cero para $q>2$, omite precisamente el cero. En particular $f$ es inyectiva y estamos en el caso completo de §1.

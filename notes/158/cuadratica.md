# Tres representaciones en cualquier redondeo cuadrático

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se dan condiciones suficientes para que un conjunto de enteros **falle** el tope dos sin orden del 158. El argumento funciona también en una parte de los índices definida por fases lineales.

## 1. Enunciado

Sea $P(n)=\alpha n^2+\beta n+\gamma$ con coeficientes reales y $\alpha>0$. Sea
$$
  I=\{n\ge1:n\theta\bmod1\in U\}\ne\varnothing,
   \qquad \theta\in\mathbb R^b,
   \quad U\subseteq(\mathbb R/\mathbb Z)^b\text{ abierto}.
$$
Incluimos el caso de todos los índices. Considérese una familia de enteros $a_n$ definida para los $n\in I$ grandes con alguna de estas dos propiedades.

1. $a_n=\lfloor P(n)\rfloor$ en ese dominio.
2. $|a_n-P(n)|\le1-\epsilon$ para un $\epsilon>0$ fijo en ese dominio y además se cumple **alguna** de las dos condiciones siguientes. O bien $\alpha$ es irracional o bien $\beta$ es irracional e $I$ es el conjunto de todos los índices.

Entonces para X grande hay $\gg X^{1/3}$ **sumas distintas**, cada una con al menos tres representaciones sin orden usando seis valores distintos de índices en $I\cap[X,2X]$. Los índices en cada terna de parejas están en un intervalo de longitud $O(X^{2/3})$. Las sumas de índices de las parejas forman una progresión aritmética de paso positivo fijo independiente de X. Todas las constantes pueden depender de los datos. Sin pérdida de generalidad $0<\epsilon<1$.

También en el caso totalmente racional de las partes no constantes, cualquier perturbación entera acotada sobre todos los índices impide el tope dos, por el argumento de centros racionales en [coronas §2](../749/coronas.md). Esta última observación no pretende garantizar las mismas formas ni los mismos recuentos de testigos.

Vamos a construir tres sumas reales de valores de P con diferencia sucesiva tan pequeña como queramos y con índices dados por polinomios cúbicos. Controlar además las partes fraccionarias permitirá conservar los encuentros al redondear.

## 2. Preparación de las fases

Se permite pasar a una progresión $n=n_0+L j$ con $n_0\in I$ y L entero fijo. Así basta trabajar en una franja fija interior al intervalo pedido, de longitud proporcional a X en la variable j. Volvemos a llamar n al argumento y $P,\alpha,\beta,\gamma$ a los datos tras el cambio de variable. Tomamos L de forma que:

* Si el coeficiente cuadrático es racional, se convierte en entero.
* Las coordenadas de la frecuencia original multiplicadas por L son combinaciones enteras módulo uno de un vector $\nu=(\nu_1,\ldots,\nu_e)$ racionalmente independiente junto con 1.
* Si la parte lineal tras el cambio es racional y el cuadrático racional, la parte lineal también se convierte en entera.

En concreto, primero se eliminan denominadores racionales tomando una base sobre $\mathbb Q$ que incluya 1 para las frecuencias y los coeficientes. Se permite luego ampliarla añadiendo $u=\beta/(2\alpha)$ tras el cambio si hace falta. Se dividen los elementos distintos de 1 por un entero común para escribir finalmente
$$
    u=u_0/b_0+v\cdot\nu,\qquad
    \alpha=\alpha_0+v_1\cdot\nu,\qquad
    \beta=\beta_0+v_2\cdot\nu,
$$
con $u_0\in\mathbb Z$, $b_0\ge1$ entero, $\alpha_0,\beta_0$ racionales, $v,v_1,v_2$ vectores enteros. Si $\alpha$ es racional elegimos $\beta_0$ entero, limpiando también su parte racional al elegir L. Queda un abierto no vacío $\mathcal U$ en el toro de dimensión e tal que $n\nu\in\mathcal U$ implica pertenencia a la parte de índices requerida. Contiene al cero por la elección de $n_0$. Si se toman todos los índices elegimos todo el toro.

En lo sucesivo las fases se toman módulo uno y las normas de distancia al cero del toro se toman por el máximo de las distancias de las coordenadas. Usaremos que para toda progresión reducida de módulo **fijo** los primos q en ella dan $q\nu$ equidistribuido. Por Weyl, para cada frecuencia entera no nula se puede introducir la progresión por caracteres aditivos. Cada fase resultante tiene pendiente irracional, por lo que la cancelación sigue del teorema de Vinogradov sobre múltiplos de primos, normalizando por el teorema de los números primos en progresiones. En dimensión cero sólo hace falta este último.

## 3. Parámetros aritméticos

Fijada $\rho>0$ tan pequeña como queramos, hay enteros $q,t>0$, a entero, con
$$
        |qu-a|<\rho,\qquad \|q\nu\|,\|t\nu\|<\rho,                \tag{1}
$$
y una progresión aritmética infinita de h positivos para la que
$$
       d=\frac{h^2+q^2-t^2}{2t},\qquad
       s=\frac{d h-a}{q}-q                                     \tag{2}
$$
son enteros. Podemos tomar t arbitrariamente grande una vez fijado q.

Tomar un primo $Q\equiv3\pmod4$ mayor que $3b_0$ con $Q\nu$ suficientemente próximo al vector entero A y poner
$$
       q=8b_0^2Q,\qquad a=8b_0u_0 Q+8b_0^2(v\cdot A).
$$
Esto permite las dos aproximaciones de (1) que implican q. Tomaremos t primo congruente con uno módulo cuatro, mayor que q, con una condición adicional módulo Q. Basta resolver
$$
              h(h^2+q^2-t^2)\equiv 2ta\pmod{2tq}
                                                                    \tag{3}
$$
con $h\equiv t\pmod4$ y $h^2+q^2\equiv0\pmod t$. En efecto estas dos últimas condiciones hacen entero d y (3) da $dh\equiv a\pmod q$.

Módulo Q, si $Q\mid a$ tomar $h\equiv0$ y $t\equiv1$. Si no, poner $h\equiv\pm2t$ y exigir $\pm3t^2\equiv a$. Algún signo sirve pues menos uno no es cuadrado. Así la condición de t es una clase reducida fija y, combinándola con $t\equiv1\pmod4$, §2 permite el último requisito de (1). Módulo t pedir $h^2\equiv-q^2$, posible porque menos uno es cuadrado.

Para el factor $16 b_0^2$ de $2tq$, poner $h=t+4z$. Se tiene $h(h^2-t^2)=8z(t+2z)(t+4z)$ y el sumando $h q^2$ es cero módulo $16b_0^2$. Por tanto basta
$$
              z(t+2z)(t+4z)\equiv ta/4\pmod{2b_0^2}.
$$
Para cada primo l que divide el módulo, el lado derecho es divisible por l y en $z=0$ la derivada del primer miembro es $t^2$, una unidad. La solución se eleva a la potencia necesaria de l, pues cambiar z en $u' l^j$ cambia el polinomio en $u' l^j t^2$ módulo $l^{j+1}$ para $j\ge1$ cuando $z\equiv0\pmod l$. El teorema chino reúne esas elecciones de z y las condiciones restantes de h módulo Q y t. Esto da la progresión buscada.

## 4. La cuádrica

Para $i=0,1,2$ poner
$$
   (D_0,D_1,D_2)=(d+h,d+t,d-h),\qquad
   m_i=s+iq+D_i,\qquad n_i=s+iq-D_i .
$$
Estos seis índices son distintos y positivos para h grande. En efecto $s\sim h^3/(2tq)$ y $d\sim h^2/(2t)$, y las tres perturbaciones dentro de cada signo difieren en orden h. La identidad esencial es
$$
               (d+t)^2=d^2+h^2+q^2.
$$
De ahí, con $S_i=P(m_i)+P(n_i)$ y $T_i=P(m_i)$, se obtiene
$$
   S_{i+1}-S_i=4\alpha(qu-a)\quad(i=0,1),\qquad
   T_0-2T_1+T_2=-4\alpha\,[t s+q(h+t)]-2\beta t .              \tag{4}
$$
Para la primera diferencia se usa $q(s+q)=dh-a$ y para la segunda se desarrolla $T_i-S_i/2=(2\alpha(s+iq)+\beta)D_i$.

En la progresión de §3 las fases $h\nu,d\nu,s\nu$ se equidistribuyen conjuntamente en el toro producto, también tras pasar a cualquier subprogresión fija. Por el criterio de Weyl cada combinación entera no trivial tiene un coeficiente irracional en su mayor grado presente, entre 1, 2 y 3. Cuando $s\nu$ se restringe a un abierto cuya clausura está en $\mathcal U$, se garantiza $m_i\nu,n_i\nu\in\mathcal U$ haciendo pequeños $h\nu,d\nu$ y aplicando (1) con $\rho$ suficientemente pequeño.

## 5. Coeficiente cuadrático irracional

En la primera propiedad de §1 sustituimos P por $P-1/2$, sin cambiar (1) ni (2), y tomamos $\epsilon=1/2$. Basta por tanto tratar la segunda propiedad. Buscamos que las seis fases de los valores de P disten menos que $\epsilon$ del entero más próximo y tengan margen para que las sumas redondeadas coincidan.

Se equidistribuyen conjuntamente
$$
          h\nu,\ d\nu,\ s\nu,\ S_0,\ T_0,\ T_1.                \tag{5}
$$
Para comprobarlo por Weyl, una combinación entera con coeficientes no todos cero en las tres últimas posiciones se escribe como combinación racional no trivial de $S_0,T_0-S_0/2,T_1-T_0$. Sus grados en h son 6,5,4 respectivamente con coeficientes principales múltiplos racionales no nulos de $\alpha$. En el último caso el término de grado cuatro procede de $2\alpha s(t-h)$. Los tres grupos iniciales sólo tienen grados hasta tres y el argumento de §4 completa la comprobación.

Sea $V$ una bola abierta cuya clausura está en $\mathcal U$. Tomar $\rho$ tan pequeño que se garantice la conclusión de §4 para $s\nu\in V$ y $\|h\nu\|,\|d\nu\|<\rho$, y que $8\alpha\rho<\epsilon/100$. Hacer t en §3 bastante grande para que la aplicación
$$
                   z\mapsto -4t(v_1\cdot z)
$$
sobre V cubra el círculo, posible porque $v_1\ne0$. Sobre una subprogresión de la obtenida en §3 se puede fijar el residuo de s módulo el denominador de $\alpha_0$, pues s es un polinomio racional entero en dicha progresión.

El miembro derecho de la segunda igualdad de (4) es ahora, módulo uno, una constante más
$$
           -4t(v_1\cdot s\nu)-4q(v_1\cdot h\nu),
$$
pues $q\alpha_0 h$ se fija también módulo uno pasando a otra subprogresión si hace falta. Existe así un abierto no vacío en (5) con las condiciones de §4, el miembro derecho de esa igualdad a distancia menor que $\epsilon/100$ del cero y $S_0,T_0,T_1$ a la misma distancia del cero. Se puede centrar en $h\nu=d\nu=0$ y ajustar $s\nu$ dentro de V.

Por (4), todas las sumas $S_i$ distan de **un mismo** entero l menos de $2\epsilon/100$. Los $T_i$ distan de enteros $b_i$ menos de $4\epsilon/100$. Entonces los otros tres valores distan de $l-b_i$ menos de $6\epsilon/100$. La condición de error de §1 obliga a elegir esos enteros, y se obtiene la suma l por las tres parejas.

## 6. Coeficiente cuadrático racional

Por §2 el coeficiente cuadrático y la parte racional de la pendiente son enteros. Si $\beta$ es entero y se usa la parte entera, se tiene $u$ racional y v puede tomarse nulo. Se elige $a=qu$ en §3. Las tres sumas reales son idénticas y la parte fraccionaria de cada sumando es la misma, luego basta la selección abierta de §4.

Si $\beta$ es irracional, la fase de $P(n)$ es $\gamma+v_2\cdot(n\nu)$ con $v_2\ne0$. Para la parte entera elegir una bola V interior a $\mathcal U$ en que este valor tenga representante dentro de un intervalo cerrado de longitud menor de $1/10$ contenido en $(0,1)$, con margen estricto. Esto es posible por no ser constante en ningún abierto.

Elegir $\rho$ pequeño y las fases de §4 de modo que los seis argumentos mantengan su fase en ese intervalo y $8\alpha\rho<1/10$. Las sumas tras tomar partes enteras difieren en valor absoluto a lo sumo $1/10+2/10<1$, por tanto coinciden. En la segunda propiedad de §1 está permitido en este caso todo el toro y se puede elegir V de modo que los seis valores disten menos de $\epsilon/10$ de enteros, haciendo pequeño $\rho$ como antes. La elección de cada entero queda forzada y las sumas coinciden de nuevo.

## 7. Tamaño y distinción de las sumas

En todos los casos bastó un abierto fijo no vacío en un toro con equidistribución por h en una progresión fija. Se retiene por tanto una proporción positiva de los parámetros de esa progresión en cualquier intervalo $[c_1 X^{1/3},c_2 X^{1/3}]$ con $0<c_1<c_2$ fijos. Como los índices originales son $n_0+L(h^3/(2tq)+O(h^2))$, se pueden elegir estas constantes para situarlos en $[X,2X]$. Las distancias dentro de las seis posiciones son $O(X^{2/3})$, y las tres sumas de índices tienen paso $2Lq$. Los seis enteros son distintos por el crecimiento de P y los errores acotados. Parámetros h distintos suficientemente grandes producen sumas distintas porque $S_0$ es un polinomio de grado seis con coeficiente principal positivo y el redondeo tiene coste acotado.

Esto excluye, por ejemplo, el uso de una corrección periódica entera a la parte entera del polinomio. Basta tomar una clase de la corrección e incorporarla como constante. No se excluyen perturbaciones acotadas arbitrarias de una cuadrática con centro irracional, ni se obtiene multiplicidad ilimitada para todos esos centros.

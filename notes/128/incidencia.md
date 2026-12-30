# Una mitad óptima que cobra cada arista en promedio

30 de diciembre de 2026 UTC. [Antecedentes](frontera-dual.md). Usamos el juego de [inserciones](inserciones.md) con una penalización por el peso de las aristas. Se obtiene una expresión de las probabilidades de inclusión en términos de un núcleo residual no negativo. Las afirmaciones son necesarias bajo la hipótesis de un contraejemplo. No se llega a una contradicción para todos ellos.

## 1. Enunciado

Si falla el 128, para todo $\rho>0$ suficientemente pequeño hay un grafón W sin triángulos, posiblemente de valores intermedios, para el que
$$
       F=\beta-\rho E>.02,\qquad E=\tfrac12\int W,\qquad
       \beta=\min_{0\le f\le1,\ \int f=1/2}\tfrac12\int f Wf .
$$
Se puede exigir la existencia de una ley sobre mitades óptimas y sus umbrales $(f,\lambda)$ como en [inserciones (1)](inserciones.md). Poner
$$
 d=W1,\quad g_f=Wf,\quad
 \Lambda=\mathbb E\lambda,\quad T=\Lambda/2-2F,\quad U=\Lambda/2+2F,
 \quad P(x,y)=\mathbb E[f(x)f(y)].
$$
Bajo una sola ley se cumplen las condiciones siguientes.

* Para casi todo par con $W>0$ vale $P\ge\rho$. Para casi todo par con $0<W<1$ se tiene $P=\rho$.
* Para toda función medible $0\le h\le1$ soportada en un independiente,
$$
   \mathbb E \min(\lambda,\int h f)-\rho\int h\le U,                 \tag{1}
$$
con igualdad para $h=W(x,\cdot)$ en casi todo x.
* El núcleo $R=W(P-\rho)$ es no negativo, sin triángulos y de integral $2F$. Se anula salvo en $W=1$. Sus grados $r=R1$ satisfacen
$$
  \mathbb E[\lambda f(x)]=T+r(x)\quad\text{casi en todo x}.          \tag{2}
$$
Así, bajo el cambio de ley por $\lambda/\Lambda$, el punto elegido con densidad $2f$ tiene una distribución que mezcla la uniforme con la del extremo de una arista elegida con densidad $R/(2F)$. El peso de la segunda componente es $4F/\Lambda$.

Esta formulación con valores intermedios no afirma que la versión binaria del soporte conserve todas las propiedades de la ley. Para un grafón no binario el núcleo R sí permite usar toda la estructura de su soporte de valor uno.

## 2. Prueba

Maximizar $\beta-\rho E$ sobre los grafones sin triángulos, sin convertirlos en binarios. Como en [inserciones §1](inserciones.md), hay máximo por compacidad y continuidad. Si el 128 falla hay una plantilla con $\beta>.02$, de modo que el máximo es mayor que .02 para $\rho>0$ suficientemente pequeño.

Usar las perturbaciones del §3 de esa nota, insertando conexiones de intensidad h en vez del indicador de un conjunto. La derivada del coste de aristas total es $\int v d+\sum b_i\int h_i$. El valor original de $\int L$ es $\Lambda/2-2\beta$ tras promediar, con $L_x=(\lambda-g_f(x))_+$. Por tanto se reemplaza la columna de una densidad acotada a de media cero por $\int a(L+\rho d)$ y la columna de la inserción h por
$$
                (\lambda-\int h f)_+ +\rho\int h-\int (L+\rho d).
$$
La corrección de masa de [inserciones §2](inserciones.md) usa sólo que W esté entre cero y uno.

Añadir simultáneamente columnas de variación de W en el cuadrado original. Sea K simétrico acotado, con $0\le W+tK\le1$ para t positivo pequeño, y K nulo donde W es cero. Esto no cambia la admisibilidad de las inserciones, que se refieren al soporte original. Usar como columna
$$
                 -\tfrac12\iint K(x,y)(f(x)f(y)-\rho).
$$
En efecto la perturbación del valor objetivo por las aristas antiguas suma el opuesto de esa columna en la derivada. Los productos de dos perturbaciones cuestan $O(t^2)$ y el límite usa continuidad débil estrella de la forma cuadrática asociada a K. Toda mezcla finita conserva estas propiedades. El mismo argumento de separación convexa da una ley que hace no negativa la esperanza de todas las columnas. Las expectativas de f y del producto $f(x)f(y)$ se pueden definir como funciones acotadas por dualidad con las funciones integrables, sin elegir simultáneamente representantes puntuales.

Las columnas de aristas con $K=-W1_D$, para conjuntos simétricos D arbitrarios, dan $P\ge\rho$ donde W es positiva. Usar $K=(1-W)1_{W>0}1_D$ para el otro signo. Las columnas a dan $\mathbb E L_x=T-\rho d(x)$ casi en todas partes por la identidad $\int(L+\rho d)=\lambda/2-2F$. Las de inserción dan (1), con igualdad en casi todas las secciones por la identidad anterior. Integrando R se obtiene $2\beta-2\rho E$. Finalmente $L_x=f(x)(\lambda-g_f(x))$ casi en todas partes para cada par óptimo. Tomar esperanzas contra cualquier función acotada y reordenar da (2).

## 3. Consecuencias por vértice y por independiente

Todos los grados y campos siguientes se entienden casi en todas partes. Sea $p=\mathbb E f$. La identidad (1) en las filas y $L\ge0$ dan
$$
        \frac{U}{1-\rho}\le d\le\frac T\rho,\qquad
        Wp\ge U+\rho d\ge\frac{U}{1-\rho}.                          \tag{3}
$$
Aquí se toma $\rho<1$. En efecto $Wp\le d$ y $\mathbb E\min(\lambda,g_f)\le Wp$. Se obtiene además $p\ge\rho$ porque $P(x,y)\le p(x)$ y cada sección de W tiene masa positiva. En cada independiente I de masa a,
$$
       Ta\le\int_I \mathbb E[\lambda f]\le Ta+F.
$$
Por (2) basta que una arista de R toque a I a lo sumo una vez.

La misma cota superior aplicada a la función $W(x,\cdot)$ permite otra estimación. Sea $\alpha$ el supremo de las masas de independientes. Entonces $\lambda\le\alpha$ por la regla de umbral y $g_f\le d\le\alpha$. Por (3),
$$
  T d+F\ \ge\ \mathbb E[\lambda g_f]\ \ge\
  \Lambda d-\alpha(d-Wp)\ \ge\
  \Lambda d-\alpha((1-\rho)d-U).
$$
De aquí
$$
                   [\alpha(1-\rho)-U]d\ge\alpha U-F.               \tag{4}
$$
En particular si $U^2>(1-\rho)F$, la cota (4) es estrictamente más fuerte que la primera cota inferior de (3). El coeficiente de d es no negativo por (3) y $d\le\alpha$, y en ese caso es positivo por la misma desigualdad.

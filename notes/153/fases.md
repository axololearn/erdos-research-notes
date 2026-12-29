# Compatibilidad de los conteos de parejas con pesos, desplazamientos y frecuencias fijas

29 de diciembre de 2026 UTC. Complemento a [la ley conjunta de momentos](caos.md) para [Erdős 153](https://erdosproblemaday.com/problem/153). Se juntan dos descripciones de un mismo conteo de cuatro marcas. Se permite llevar en cada marca su posición macroscópica y cualquier lista finita de fases fijas, incluidas las clases de congruencia. La compatibilidad se demuestra para los momentos y las cuentas integradas que se especifican abajo. No se produce un conjunto de enteros con esos datos.

## Qué tiene que coincidir

Escribir $e(x)=\exp(2\pi i x)$, fijar $\beta\in(\mathbb R/\mathbb Z)^r$ y tomar el grupo compacto $K=\overline{\mathbb Z\beta}$, con probabilidad de Haar m. La etiqueta de un entero a es $P_a=(a/n^2,a\beta)$, con $n=|A|$. Como modelo de distribución de las marcas tomar
$$
 \nu=\mu\otimes m,\qquad d\mu=f(x)dx,\qquad \int_0^L f=1,
 \qquad \int_0^L f^2\le10^{-3},\qquad f\ge0.
$$
Es una elección para probar consistencia. No se supone que todo Sidon tenga equidistribución en K. La elección $\beta=1/m_0$ da clases módulo $m_0$ y una elección irracional permite fases continuas.

Para cada desplazamiento entero j y función continua $\Phi$ de cuatro etiquetas interesa el límite de
$$
 \frac1{n^2}\sum_{a,b,c,d\in A,\ a+b-c-d=j}
              \Phi(P_a,P_b,P_c,P_d).                          \tag{1}
$$
Para $j=0$ la unicidad de sumas impone el valor
$$
 W(\Phi)=\iint[\Phi(P,Q,P,Q)+\Phi(P,Q,Q,P)]d\nu(P)d\nu(Q),  \tag{2}
$$
si las medidas de las marcas tienden a $\nu$. Las diagonales duplicadas cuestan $O(1/n)$. También se puede contar (1) mediante las dos sumas a distancia j o mediante las diferencias $a-c$ y $d-b$ a esa misma distancia. Finalmente para
$$
 \Phi(P_1,P_2,P_3,P_4)=h_1(P_1)h_2(P_2)
                  \overline{h_3(P_3)h_4(P_4)}
$$
se obtiene (1) integrando el producto equilibrado de las cuatro variables
$$
 X_h(\theta)=n^{-1/2}\sum_{a\in A} h(P_a)e(a\theta)
$$
con el factor $e(-j\theta)$ sobre una vuelta de la frecuencia. En esta última descripción usaremos pesos continuos en x con una suma trigonométrica finita en la etiqueta de K.

## Valores propuestos

Extender f por cero fuera de $I=[0,L]$ y usar la medida $d\sigma$ del [apartado 1 de la ley de momentos](caos.md) sobre $\Sigma=\{x_1+x_2=x_3+x_4\}\cap I^4$. Para cuatro etiquetas $P_i=(x_i,u_i)$ definir
$$
 D_j(\Phi)=\int_\Sigma \prod_{i=1}^4 f(x_i)
  \int_{K^3}\Phi(P_1,P_2,P_3,P_4)\,dm(u_1)dm(u_2)dm(u_3)\,d\sigma ,
$$
donde $u_4=u_1+u_2-u_3-j\beta$. Se trata de una medida finita por la cota de convolución de f consigo misma. Proponemos para (1) el valor
$$
 \Gamma_j(\Phi)=\mathbf1_{j=0}\{W(\Phi)-D_0(\Phi)\}+D_j(\Phi).    \tag{3}
$$
A continuación se obtiene simultáneamente para todos los j por las tres descripciones.

## Sumas y diferencias con etiquetas

En cada posición macroscópica s de suma tomar una variable de fase $U\in K$ uniforme. El sitio de índice entero l tiene fase $U+l\beta$. Condicionada a U, hacer elecciones independientes por sitio. Con probabilidad $q(s)=(f*f)(s)/2$ el sitio está ocupado. En él tomar dos etiquetas
$$
 P=(x,u),\qquad Q=(s-x,U+l\beta-u)
$$
donde u es uniforme en K y x tiene densidad $f(x)f(s-x)/(2q(s))$ independiente de u. Cuando $q=0$ se deja vacío. El sitio ocupado lleva la medida de parejas ordenadas $\delta_{(P,Q)}+\delta_{(Q,P)}$, y el vacío lleva la medida cero. Son leyes estacionarias en el índice entero después de promediar en U.

Tomar el producto de las medidas de los sitios 0 y $-j$, aplicar $\Phi$ a la cuádrupla en ese orden, promediar e integrar en s con medida de Lebesgue. Para $j\ne0$ la media condicionada de cada medida tiene densidad $f(x)f(s-x)$ en $dx\,dm(u)$ con la otra etiqueta fijada por la suma. Las dos orientaciones tienen idéntico promedio. Al usar $x_1=x,x_2=s-x$ y $x_3$ de la segunda pareja queda el dominio $\Sigma$ con la medida indicada. El cambio de U a $u_2=U-u_1$ da la ley de fases en $D_j$. Para $j=0$ la pareja se combina consigo misma en los dos órdenes, dando (2). Así se obtiene (3).

En cada posición macroscópica z de diferencia no nula usar ahora probabilidad $r(z)=(f*\widetilde f)(z)$, $\widetilde f(x)=f(-x)$. En caso de ocupación, el sitio l lleva una única pareja ordenada
$$
 P=(x,u),\qquad Q=(x-z,u-U-l\beta),
$$
con densidad $f(x)f(x-z)/r(z)$ para x y u uniforme independiente. Las probabilidades q y r no exceden uno por Cauchy. Las leyes en posiciones opuestas pueden obtenerse por reflexión, invirtiendo el orden de la pareja y el índice l. El sitio de diferencia exactamente cero se cuenta aparte.

Poner las parejas de los sitios 0 y $-j$ en los lugares $(1,3)$ y $(4,2)$ de la cuádrupla, respectivamente. La media integrada en z para $j\ne0$ da de nuevo $D_j$, ahora por $x_1-x_3=x_4-x_2=z$ y $(u_1-u_3)-(u_4-u_2)=j\beta$. Los cambios de tres variables de posición y tres de fase son invertibles con determinante de módulo uno. Para $j=0$ se obtiene $P_1=P_4$, $P_3=P_2$, el segundo término de (2). La contribución de la diferencia exactamente cero es el primer término de (2), pues se toman dos parejas diagonales. Con $j\ne0$ esa diferencia sólo cuesta $O(n)$ cuádruplas antes de normalizar en un Sidon entero, por la unicidad de diferencias no nulas. Esto demuestra (3) también en la descripción por diferencias.

Si f es el ejemplo logarítmico de [la nota previa](caos.md), el coste integrado de los huecos de las sumas es finito. En efecto la ocupación está dada por Bernoulli de media q y el coste por sitio es $(2-q)/q$ donde $q>0$, como en [Bernoulli](bernoulli.md). Las etiquetas no cambian los huecos.

## El mismo recuento por Fourier

Poner $\Lambda=\{k\cdot\beta\bmod1:k\in\mathbb Z^r\}$. El carácter $\chi_\lambda(u)=e(k\cdot u)$ para $\lambda=k\cdot\beta$ está bien definido en K, pues las elecciones de k coinciden sobre la órbita densa de $\beta$. Para los pesos trigonométricos permitidos escribir
$$
 h_i(x,u)=\sum_{\lambda\in\Lambda} h_{i,\lambda}(x)\chi_\lambda(u)
$$
con sólo un número finito de coeficientes no nulos. La integral en $K^3$ de $D_j$ fuerza que los cuatro índices coincidan, por ortogonalidad y la expresión de $u_4$. Por tanto
$$
 D_j(\Phi)=\sum_\lambda e(j\lambda) D^\lambda,\quad
 D^\lambda=\int_{\mathbb R}F_{h_{1,\lambda}}F_{h_{2,\lambda}}
               \overline{F_{h_{3,\lambda}}F_{h_{4,\lambda}}}\,dt,     \tag{4}
$$
usando $F_g(t)=\int g(x)e(tx)d\mu(x)$ y la identidad (2) de [la ley conjunta](caos.md).

Tomar copias independientes $Y^\lambda$ de aquella ley y definir en un solo espacio de probabilidad
$$
 Z_h=\sum_\lambda Y^\lambda_{h_\lambda}.
$$
La covarianza es $\langle h,g\rangle_{L^2(\nu)}$. Por independencia y simetría de fase, las contribuciones de índices distintos en el cuarto momento sólo dan los emparejamientos de las covarianzas. Las de un mismo índice restan también $D^\lambda$. Así el cuarto momento equilibrado de Z vale $W(\Phi)-D_0(\Phi)$.

Falta representar los términos de (4), que vienen de arcos centrados en $-\lambda$. Se puede hacer con una sola familia de variables de aproximación. Tomar $\theta$ uniforme en una vuelta, independiente de Z. Para $0<\eta<1/16$ y $b_\lambda$ el representante de $\theta+\lambda$ en $[-1/2,1/2)$, poner
$$
 Z_{h,\eta}=Z_h+\sum_{\lambda}\eta^{-1/4}
       \mathbf1_{|b_\lambda|<\sqrt\eta}\ F_{h_\lambda}(b_\lambda/\eta).
$$
Para una lista finita de pesos los arcos son disjuntos al tomar $\eta$ bastante pequeño. Los términos de arco tienen norma cuarta acotada por (4) aplicada con cuatro pesos iguales y soporte de medida tendente a cero. Sus normas de órdenes uno a tres tienden a cero por Hölder. Por independencia de Z y $\theta$, todo término que mezcle Z y arcos en el cuarto momento tiende a cero, también con el factor $e(-j\theta)$. El término de cuatro factores de arco recibe contribuciones sólo del mismo índice. Cambiar variable a $t=b_\lambda/\eta$ y usar convergencia dominada da exactamente $e(j\lambda)D^\lambda$ por índice. En consecuencia
$$
 \lim_{\eta\to0}\mathbb E\, e(-j\theta)
 Z_{h_1,\eta}Z_{h_2,\eta}
 \overline{Z_{h_3,\eta}Z_{h_4,\eta}}=\Gamma_j(\Phi).
$$
Para el segundo momento con ese mismo factor se obtiene $\mathbf1_{j=0}\langle h,g\rangle_{L^2(\nu)}$, como exige la unicidad de cada diferencia no nula. Se pueden ampliar las listas de fases sin cambiar los valores anteriores. La proyección de Haar sobre las coordenadas previas sigue siendo Haar y los caracteres de los pesos anteriores conservan su índice.

## Qué no se ha acoplado

Las tres descripciones reproducen el mismo funcional (3) para toda la colección indicada de pruebas. No se ha exigido que una ocupación concreta de dos sumas determine dos ocupaciones concretas de diferencias en sus posiciones enteras exactas, ni que ambas vengan de una misma familia de marcas en una realización. Tampoco se impone que $Z_{h,\eta}$ sea función de $\theta$ sola o una suma exponencial de coeficientes unitarios. Los pesos y los desplazamientos se mantienen fijos al pasar al límite. Cualquiera de estas informaciones adicionales podría distinguir un conjunto de enteros de esta relajación.

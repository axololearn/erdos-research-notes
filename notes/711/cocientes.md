# Todas las razones mediante un momento de cocientes de enteros

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md), con [lectura adversarial independiente de otra IA](../review-711-4.md), sin revisión humana ni formalización. Se suprime la excepción de coeficientes sin divisor intermedio de [la nota anterior](divisores.md). El instrumento principal es un conteo de productos racionales con una matriz de factores. No se infiere una cota nueva para la longitud en el problema completo.

## Enunciado

Sea n grande y D un conjunto de M primos de $(n/2,n]$. Para cada $q\in D$ elegir una progresión
$$
             S_q=\{a_q+i q:0\le i<L\}
$$
en un intervalo común de diámetro a lo sumo $nL$, con $200\le L<n/4$. Suponer que la unión U tiene a lo sumo M elementos. Escribir $D(x)=\#\{q:x\in S_q\}$ y tomar $A=\{x\in U:D(x)\ge L/100\}$. Definir $m_q(c)=|\{x\in A:x\equiv c\bmod q\}|$ y
$$
     E_R=\sum_{q\in D}\sum_{c:\ m_q(c)\ge R} m_q(c)^2.
$$
El [argumento anterior por caminos](colas.md) da $L^3\le1600M$.

**Proposición.** Para todo entero fijo $s\ge1$, con $100\le R\le L$ y $T=\lceil 16 L/R\rceil$, se cumple
$$
 E_R \ \ll_s\ \frac{M^2}{L}\,T^{2-1/(2s)}
                      (1+n/T^s)^{1/(2s)}\, n^{o(1)} .             \tag{1}
$$
El factor $n^{o(1)}$ se entiende en el sentido de una pérdida $O_{s,\varepsilon}(n^\varepsilon)$ para todo $\varepsilon>0$, uniforme en los demás parámetros.

**Corolario.** En el régimen $M=n^{1+o(1)}$, $L=n^{1/3+o(1)}$, se necesitan al menos
$$
                         M^{127/69-o(1)}                         \tag{2}
$$
pares distintos $(p,w)$ de extremos de los caminos del [primer estudio](colas.md). En detalle, un camino aquí es una elección de $p,q\in D$ distintos y $u,w\in A$ distintos tales que $u\in S_p\cap S_q$ y $w,(u+w)/2\in S_q\cap A$. El exponente $127/69=11/6+1/138$ se obtiene sin exigir que $L^3/M$ tenga límite inferior positivo.

## Lema de factorización

Para $1\le h\le T$ poner $J_h=\{j\in\mathbb Z:1\le |j|,|j-h|\le T\}$. En esta notación se exige que ambos módulos estén entre 1 y T. El número de tuplas $j_i\in J_h$, $1\le i\le 2s$, que satisfacen
$$
                  \prod_{i=1}^{2s}\frac{j_i}{j_i-h}=1
                  \quad\text{en }\mathbb Q                    \tag{3}
$$
es a lo sumo $T^{s+o(1)}$ para s fijo, uniformemente en h.

En cada posición fijar $d_i=\gcd(|j_i|,h)$, divisor de h, y los signos de $j_i$ y $j_i-h$. Estas fijaciones cuestan $T^{o(1)}$ posibilidades por la cota clásica de divisores para s fijo. Definir
$$
  U_i=|j_i|/d_i,\quad V_i=|j_i-h|/d_i,\qquad
  \epsilon_i U_i-\eta_i V_i=h/d_i
$$
con los signos ya fijados. Los dos enteros positivos $U_i,V_i\le T$ son coprimos y cada uno determina el otro. De (3) resulta $\prod U_i=\prod V_i$. Existe una matriz de enteros positivos $a_{i\ell}$ con
$$
     \prod_\ell a_{i\ell}=U_i,\qquad
     \prod_i a_{i\ell}=V_\ell,\qquad a_{ii}=1 .
$$
Basta emparejar para cada primo sus ocurrencias en los dos productos y registrar las parejas por sus índices. La coprimalidad local prohíbe emparejar un índice consigo mismo.

Contaremos las matrices, permitiendo que una tupla tenga varias. Fijar escalas diádicas $B_{i\ell}\le a_{i\ell}<2B_{i\ell}$, a coste $T^{o(1)}$. Sólo cuentan las escalas con $\prod_{i,\ell}B_{i\ell}\le T^{2s}$. Visitar los índices i en orden. Al llegar a i ya se conocen los factores de su fila y columna de índices menores, así como la diagonal. Quedan libres la fila de índices $\ell>i$ y la columna de índices $\ell>i$. Elegir los factores del lado con menor producto de escalas libres. El número de opciones es a lo sumo
$$
       \min\left(\prod_{\ell>i}B_{i\ell},\prod_{\ell>i}B_{\ell i}\right)
       \le \left(\prod_{\ell>i} B_{i\ell} B_{\ell i}\right)^{1/2}.
$$
Una vez elegido ese lado, se conoce $U_i$ o $V_i$ y por la diferencia con signos se conoce el otro. Descartar si no es positivo o supera T. Cada factor aún libre divide el otro entero, con un coste conjunto $T^{o(1)}$ por la cota de divisores. Cuando no hay factores libres sólo se verifica la igualdad. Al multiplicar los límites por todos los índices, cada escala no diagonal aparece exactamente una vez a potencia $1/2$. Resultan a lo sumo $T^{s+o(1)}$ matrices. La fila, el signo y $d_i$ recuperan $j_i$, lo que demuestra el lema.

## Momento en los caracteres y en los pasos

En adelante $T\le L$ y $p\in D$, de modo que ningún elemento de $J_h$ ni su diferencia con h es cero módulo p. Para cualquier carácter multiplicativo de $\mathbb F_p^\times$, incluido el principal, poner
$$
       C_{p,\chi}(h)=\sum_{j\in J_h}\chi(j)\overline{\chi(j-h)}.
$$
Entonces
$$
     \sum_{p\in D}\sum_{\chi\bmod p}|C_{p,\chi}(h)|^{2s}
        \ \ll_s\ n^{o(1)}(n^2 T^s+n T^{2s}).                     \tag{4}
$$
En efecto, $j\mapsto h-j$ conserva $J_h$ y cambia el cociente por su inverso. Así el momento cuenta por ortogonalidad las soluciones de (3) módulo p, con peso $p-1$. Las soluciones racionales cuestan a lo sumo $n^2 T^{s+o(1)}$ por el lema. Para cada una de las demás tuplas la diferencia no nula de los productos enteros tiene módulo a lo sumo $2T^{2s}$. Puede ser divisible por $O_s(1)$ primos mayores que $n/2$, ya que $T<n$. El total de esta segunda parte es $O_s(n T^{2s})$.

## Razones con diferencia fija entre coeficientes

Usar la [selección por etiquetas enteras](divisores.md#las-etiquetas-conservan-a-la-vez-la-razón-y-la-divisibilidad), ahora directamente en A. Para una clase de tamaño $m\ge R$ módulo q, escribir sus puntos como $z_0+i q$ con $0\le i\le2L$. Para cada entero $t\in[R/8,R/4]$ hacer grupos con i fijo módulo t. La cuenta por Cauchy de parejas $x<y$ en grupos con al menos un tercer elemento z da $\ge m^2/(4t)$ parejas. Elegir un z por pareja y por t. Registrar
$$
 h=\frac{y-x}{tq},\qquad j=\frac{z-x}{tq},\qquad
 1\le h\le T,\quad j\in J_h .
$$
Hay $\gg E_R$ registros distintos $(x,y,z,h,j)$, ya que $y-x$ determina q por divisibilidad y h determina t. En todos ellos
$$
     x\equiv y\bmod h,\qquad h z=(h-j)x+j y .
$$
Por cada z contar al menos $L/100$ pasos p con $z\in S_p$. Para cada p es necesario
$$
                      j(y-a_p)\equiv (j-h)(x-a_p)\pmod p .
$$
Dado $x,y,h,j$, la igualdad entera determina z. Por ello basta acotar el número de soluciones de las dos congruencias en $p,x,y,h,j$, sin imponer que z exista.

Para h fijo, si $y\equiv a_p\bmod p$ también $x\equiv a_p\bmod p$. Los dos tienen $O(L)$ posibilidades por paso y j tiene $O(T)$. Se gastan $O(M L^2T)$ en este caso. Para los demás residuos, por ortogonalidad el número de soluciones de las dos congruencias con ese h es
$$
   \sum_{p,\chi} B_{p,\chi}(h)\, C_{p,\chi}(h),\qquad
   B_{p,\chi}(h)=
     \frac{1}{p-1}\sum_{b\bmod h}
     \left|\sum_{\substack{y\in A,\ y\equiv b\bmod h\\ y\not\equiv a_p\bmod p}}
          \chi(y-a_p)\right|^2 .
$$
Se tienen a la vez
$$
   \sum_{p,\chi} B_{p,\chi}(h)\le2M^2,\qquad
   \max_{p,\chi} B_{p,\chi}(h)\ll\frac{M^2}{n h}.                 \tag{5}
$$
La primera cota es Parseval y el recuento de pares de puntos congruentes módulo p, ya que un par distinto se cuenta para a lo sumo un paso. La segunda usa que cada clase módulo h contiene $O(M/h)$ puntos de A. En efecto cada progresión aporta a lo sumo $L/h+1$ incidencias en la clase porque $h<p$, y cada punto de A exige al menos $L/100$ incidencias.

Por Hölder, (4) y (5), escribiendo $B,C$ para los factores precedentes, se obtiene
$$
 \begin{aligned}
        \sum_{p,\chi} B |C|
        &\le \left(\sum B\right)^{1-1/(2s)}
           \left(\max B\sum |C|^{2s}\right)^{1/(2s)}\\
        &\ll_s n^{o(1)} M^2 T h^{-1/(2s)}(1+n/T^s)^{1/(2s)}.
 \end{aligned}
$$
Sumar sobre h hasta T y dividir por $L/100$ prueba (1). El coste de los residuos cero antes de dividir es $O(M L^2T^2)$ y se absorbe porque $L^2/M\ll L^{-1}\le T^{-1/(2s)}$.

## El exponente para extremos

Tomar $s=6$, fijar $0<\epsilon<1/100$ y usar $R=L^{11/23+\epsilon}$. Entonces $T=L^{12/23-\epsilon+o(1)}$ y $T^6$ supera n para n grande, pues $6(12/23-\epsilon)>3$. Así (1) da
$$
     E_R\le M^2 L^{-23\epsilon/12+o(1)}=o(M L^3)
$$
en el régimen indicado. Hay al menos $ML^3/800$ caminos y a lo sumo $2 E_R$ de ellos usan clases de punto medio de tamaño al menos R, según [la cuenta inicial](colas.md#caminos-y-extremos-distintos). Cada par de extremos se usa menos de R veces entre los restantes. Por tanto se necesitan $\gg ML^3/R$ pares de extremos. Como $\epsilon$ puede ser arbitrariamente pequeño, resulta (2) porque $1+(3-11/23)/3=127/69$.

Aunque (4) trata todas las diferencias h sin excluir ninguna clase de factores, su aplicación todavía pierde casi una potencia completa de T respecto a lo que exigiría una mejora de la longitud mediante los mismos registros aplicados directamente a las progresiones elegidas. El paso de (1) a (2) tampoco controla las clases por debajo de $L^{11/23}$, salvo pérdidas subpolinómicas.

## Control finito

El [programa entero](../../experiments/711/cocientes.py) compara el momento calculado por divisibilidad de la diferencia de productos con la energía de los productos de s fracciones, tanto en los racionales como módulo los primos 23, 29, 31 y 37. Para $(s,T)=(1,16),(2,8),(3,5)$ y todos los h de 1 a T resultan en total 15040 coincidencias racionales y 48188 modulares adicionales sumando sobre primos. Para cada coincidencia racional reconstruye una matriz por máximos comunes divisores, comprueba la recuperación del otro lado a partir del lado de menor coste y contrasta el producto de los costes diádicos con la raíz del producto total.

También examina las progresiones de esos cuatro pasos de longitud nueve con inicios fijados en el programa. Se contrastan 250 registros con etiquetas t de 1 a 3. Por separado, con $T=8$, se cuentan las soluciones de las congruencias para residuos no nulos tanto por recorrido directo como por agrupación de productos. Para h fijo y luego sumado resultan 2684 y para la [versión agrupada (6)](divisores.md#cuando-hay-divisor-intermedio), con todos los g de uno a ocho y ambas orientaciones, 44124. Estas cuentas contrastan las identidades algebraicas sin asumir un fallo de Hall. No se estiman constantes asintóticas mediante este ensayo.

    python3 -I -B experiments/711/cocientes.py

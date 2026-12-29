# Cuatro imágenes unitarias y un coeficiente cúbico

29 de diciembre de 2026 UTC. Se continúa [Singer](singer.md) para $r=2^e\ge8$. Conservamos $F,E,K,L,H,B,P$. Para $x\in L$ escribimos $H(x,v)$ como forma lineal sobre E. La conjugación de una forma, evaluada en x, significa conjugar el valor.

## Lema

Sean l y k formas E-lineales sobre L tales que
$$
         l=H(\cdot,v),\qquad k=H(\cdot,w),\qquad
         v\ne0,\qquad B(v)=H(v,w)=0,\qquad B(w)\ne0.
$$
Entonces existen cuatro aplicaciones unitarias $g_i$ de H para las que, en todo x,
$$
                 \sum_{i=1}^4 P(g_i x)
                  =l(x)^2\overline{l(x)k(x)}
                     +\overline{l(x)}^2 l(x)k(x).                    \tag{1}
$$

## Prueba

Partir de un vector isotrópico no nulo $v_0$. Existe porque la traza de K a F tiene núcleo de dimensión dos y la norma de L a K es sobreyectiva en los elementos no nulos. Poner $l_0(x)=H(x,v_0)$ y $w_0=v_0Nv_0$, donde el producto se toma en L. Si $t_i=(Nv_0)^{r^{2i}}$ se cumple $\sum t_i=0$, así que
$$
         H(v_0,w_0)=\sum t_i^2=0,\qquad
         B(w_0)=\sum t_i^3=t_0t_1t_2\ne0.
$$
Poner $k_0=H(\cdot,w_0)$. Para $a\in F$ la transformación
$$
                      T_a x=x+a l_0(x)v_0
$$
es unitaria. En efecto, los términos cruzados del producto hermitiano se cancelan y el cuadrático es nulo por isotropía.

El valor $P(T_a x)$ es polinómico de grado a lo sumo cuatro en a. Para comprobar el coeficiente cúbico escribir $x_i=x^{r^{2i}}$ y $v_i=v_0^{r^{2i}}$. Cada factor $z_i$ de [Singer](singer.md#cuenta-de-intersecciones) pasa a
$$
      z_i+a(l_0v_i\overline{x_i}+\overline{l_0}\bar v_i x_i)
           +a^2 l_0\overline{l_0}t_i.
$$
Al tomar los productos de dos factores distintos, el término lineal de uno se multiplica en el cúbico por la suma de los cuadráticos de los otros dos. Como $t_j+t_k=t_i$ resulta
$$
 [a^3]P(T_a x)
    =l_0\overline{l_0}
       \sum_i t_i(l_0v_i\overline{x_i}+\overline{l_0}\bar v_i x_i)
    =l_0^2\overline{l_0 k_0}+\overline{l_0}^2l_0k_0 .
$$
Para $a,b\in F$ la suma de los valores en $0,a,b,a+b$ anula los grados $0,1,2,4$ y multiplica el coeficiente cúbico por $ab(a+b)$.

Toda constante $c\in F^*$ se puede escribir $ab(a+b)$. La cúbica proyectiva $UV(U+V)=cW^3$ es lisa, como se ve por las tres derivadas, y posee exactamente tres puntos en el infinito. Por Hasse–Weil hay al menos $r+1-2\sqrt r>3$ puntos racionales, y por tanto una solución afín.

Elegir c por $c^2=B(w)/B(w_0)$. Existe una isometría unitaria g que envía $v_0,w_0$ a $v,w/c$, respectivamente. Para verlo, completar cada par a una base tomando un tercer vector isotrópico ortogonal al segundo, con producto hermitiano uno con el primero. En efecto el complemento ortogonal del segundo es no degenerado, por lo que se puede imponer el producto uno y luego sumar un múltiplo del primero para anular la norma mediante la traza sobre F. Las dos bases tienen la misma matriz de Gram. Aplicar la suma de cuatro transformaciones a $g^{-1}x$. En la expresión cúbica $l_0$ pasa a l y $k_0$ a $k/c$. El factor c produce (1). $\square$

En particular se permite variar k sumándole cualquier múltiplo de l. La norma del vector que la representa queda intacta. En (1), al sustituir k por $k+\delta l$, se añade $(\delta+\bar\delta)(l\bar l)^2$, con coeficiente arbitrario en F. Esta libertad se usará para ajustar todos los coeficientes de una matriz hermitiana salvo su traza.

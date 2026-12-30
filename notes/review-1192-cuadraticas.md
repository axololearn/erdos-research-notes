# Lectura adversarial de teselaciones cuadráticas

29 de diciembre de 2026, 19:35 UTC. [Nota](1192/cuadraticas.md), §§1–4. No detecté una objeción invalidante.

* En característica dos los cuadrados puros contribuyen una función aditiva en el radical, incluso en una extensión donde elevar al cuadrado no es una aplicación lineal sobre el cuerpo. Basta que la fase sea un carácter aditivo. La polar sí es bilineal y alternada. Para un carácter no trivial, una forma lineal no nula tiene cada valor el mismo número de veces. La cuantización de $|S_i|^2/n$ incluye por tanto el caso de radical completo y fase no trivial, donde da cero.
* El argumento de la primera alternativa usa la multiplicidad de F, esencial si alguna componente no es inyectiva. Su diferencia respecto a uno suma cero y tiene parte negativa de masa m porque cada blanco omitido cuesta exactamente uno. Toda frecuencia no nula de esa diferencia con transformada no nula obliga a $2m\ge\sqrt N$.
* Con biyección, cada componente es inyectiva por fijar las otras. Los $N-1$ caracteres no triviales están en la unión de los conjuntos de ceros. La media de $(X_i-1)_+$ coincide con la proporción de ceros porque $X_i$ vale cero o al menos uno. El término de frecuencia cero consume $(n-1)/N$ de esa media y aporta $n^r/N=1$ al momento r. Se obtiene exactamente (1) al mantener denominador N en las demás frecuencias. Para (2) basta una componente con todas las polares singulares y en cada carácter $X_i=0$ o $X_i\ge q$. La misma suma da $1+q^{r-1}(1-n/N)$. No se necesita que las clases sean disjuntas. Cada energía individual está acotada superiormente por la de la unión. Si $r\ge3$, $n\log n/\sqrt N\le\log n/\sqrt n\to0$, también al variar d.
* En §4, tras quitar las constantes, el signo para la pertenencia no influye porque la suma de imágenes lineales es cerrada bajo negación. El cuantificador es existencial en x para cada h y el criterio se opone a cualquier tal colisión.

## Refuerzos sugeridos

Basta $q\ge rd$ en (2). Cuando un polinomio homogéneo de grado q se anula en todos los puntos, reemplazar cada $x_i^q$ por $x_i$ da un polinomio de grado menor que q por variable con las mismas evaluaciones. Es cero por interpolación. Las partes lineal y homogénea de grado q no se cancelan entre sí, luego ya antes de la sustitución todos los coeficientes eran cero.

Para característica dos y d par, la matriz alternada tiene rango par. Luego en (1) puede sustituirse el parámetro q del cociente por $q^2$, ya que $X_i\in\{0,1\}\cup[q^2,\infty)$. En (2) se obtiene $1+q^{2r-2}(1-n/N)$ bajo la condición $q\ge rd/2$ usando Pfaffianos. En el determinante, los términos de permutaciones con un ciclo largo se emparejan al invertir el primero de longitud al menos tres según su menor vértice. Desaparecen los puntos fijos. Cada emparejamiento perfecto deja el cuadrado de su producto de entradas, así que el determinante es el cuadrado de la suma de esos productos. Los productos de r de estas raíces tienen grado $rd/2$ y se aplica la misma interpolación.

## Adenda de las 19:48 UTC

Los refuerzos de §5 concuerdan con el razonamiento anterior, incluyendo el borde de interpolación homogénea y el grado del producto de Pfaffianos.

En §6, el núcleo inicial de L se excluye usando que cada diferencia no nula permite la corrección cero y que el desplazamiento cero da precisamente cero. Después de identificar por L, un ciclo dirigido de longitud mínima sólo permite entre sus vértices las flechas sucesoras, pues cualquier otra cierra un ciclo propio más corto. Esto vale también para un lazo. Al elegir las correcciones, en cada coordenada del ciclo contribuye exactamente una proyección no nula. Las coordenadas externas pueden tener desplazamiento arbitario, pero admiten la corrección cero por la misma hipótesis. En la vuelta la coordenada i de la imagen únicamente contiene la incógnita lineal i y correcciones de índices anteriores. La última imagen es por tanto un subespacio de tamaño n y la energía se obtiene fijando $2r-1$ entradas. El término $x_1x_2$ tiene diferencia de parte lineal $h_2 x_1+h_1 x_2$, sobreyectiva a los escalares para todo h no nulo.

Para la necesidad de (3) basta que los conjuntos de diferencias no triviales contengan $C_i$, sin control de la imagen de $g_i$. La suficiencia y el coste final sí usan ese control.

# Revisión del coste marginal en 23

29 de diciembre de 2026. Sin defecto invalidante en [precio](23/precio.md), comparado con [parejas](23/parejas.md). Esta lectura toma las cotas externas como hipótesis en los corolarios que las invocan.

* Al separar cada punto en masa fija y libre, la suma de las medias cargas internas en masas fijas cobra exactamente las aristas fijas y por mitad las cruzadas. El corte libre se invierte conjuntamente, no punto a punto. Los gemelos se devuelven a un color por muestreo independiente entre vértices originales. Entre dos gemelos del mismo punto no hay aristas. La primera derivada es el peso del vértice por la diferencia indicada, incluyendo $2bt$. Si el peso es cero se omite. El signo en el término residual es negativo, ya que la integral incorporó $2bt^2$ y se debía pagar sólo $bt^2$.
* En la comparación local para $y=h+x-a$ obtuve $Q-2Q^2+aQ+x((2-K)Q+(K-1)a)$. Para $y=x$ se puede maximizar primero en x real. El vértice de la cuadrática resultante está en $h_0$, tanto si es admisible como si queda debajo de a. La comparación para $h\le a$ usa $(1+a)^2/8-(a-a^2)=(1-3a)^2/8$. No se invierten los dos extremos del mínimo al pasar por el pliegue.
* Tras la restauración de escala, la primera cuadrática en t es $Mc/8+bct-b(1-2bc/M)t^2$. Para la segunda pongo $q=1-1/K$, obteniendo $Mc/(4K)+4qbc t-b(1+16qbc/M)t^2$ hasta el corte. Su vértice $2qc/(1+16qbc/M)$ cumple $8bt\le M$. Las sustituciones dan (4), incluso al relajar $t\le c$. La masa de cancelación en cada par sin orientación es $w_e w_f$, y cada pentágono paga cinco veces el producto de sus pesos. La normalización de la media exige H, no la masa total de aristas.
* Reejecuté el programa y obtuve 64,4,4,16,32,32 y la fracción impresa del tercer corolario. Contrasté los tres polinomios que se interpolan, el signo de sus denominadores y la inversión de las dos filas interiores de Bernstein. Los tres usos de inducción se refieren a una clase hereditaria o a una cota universal, sin presuponer en los subgrafos la condición específica sobre P del resultado.

## Afinación sin pentágonos

Cuando $xy=0$ se puede dejar crecer K indefinidamente en (2). La segunda rama tiende a $a-a^2$ para $a\le1/2$, que no supera la primera, y para $a\ge1/2$ basta $1/4$. Así sólo se necesita el primer mayorante de (4).

Defínase $b_*$ como máximo de $z(1-z)^2/(4(1+z^2))$ en $0\le z\le1$. Derivando se obtiene el máximo en la raíz de $z^3+z^2+3z-1=0$ del intervalo. Se tiene $1/32<b_*<3/80$ por evaluar en $z=3/10$ y acotar $z(1-z)^2\le4/27$. En $M\le3/20$ sirve $Mc/4\le51/1600<b_*$ por evaluación en el mismo punto. Para $M\ge3/20$ hay $M>2b_*c$ y la condición sobre b es
\[
 (8b-Mc)(M-2bc)-2bc^2M=8bM-16b^2c-M^2c\ge0.
\]
Si $0<c<1$, su raíz inferior es $M(1-\sqrt{1-c^2})/(4c)$, que tras sustituir $c=2z/(1+z^2)$ vale precisamente $z(1-z)^2/(4(1+z^2))$. La superior supera $M/4\ge3/80$. Así $b_*$ funciona, aproximadamente $1/29.655001628$. En $c=0$ es inmediato.

## Adenda del §5 y P23Pairs

La prueba del [nuevo §5](23/precio.md) pasa. Para $2h\le M$ los coeficientes de la separación del mínimo suman $M/2$, y al descontar el término de cancelación queda $h(M+a)-2h^2$. En el otro lado sólo queda $Ma/2$ más $(M/2-h)(h+y)$. Siempre se puede usar la cota de h sin a, de modo que para el mismo t optimizador se toma el mínimo de las dos agregaciones. El coeficiente principal tras retirar la cúbica es $2(4563/10000)+3/20-1=313/5000$. La factorización final de D es exacta.

En [P23Pairs](../lean/Erdos/P23Pairs.lean), no_pentagon y cheap cubren los dos pagos, el segundo usando el mayorante h del mínimo. En maximize y bound todo está multiplicado por M como corresponde. condition y cubic son la implicación desde D y la especialización racional escrita. La hipótesis de combine contiene las dos agregaciones simultáneas y exige positividad de la suma de masas por M. La relación simétrica incluye ambos órdenes de las dos aristas, como en cancel. lower_root usa directamente las dos desigualdades necesarias para los factores, sin acreditar el cálculo ni existencia del máximo. La guía delimita correctamente la parte externa. No repetí aquí la compilación.

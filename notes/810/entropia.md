# Protocolos de duración variable para la presencia de una arista

29 de diciembre de 2026 UTC. Variante de [comunicación](comunicacion.md) en el mismo modelo con entrada uniforme. Permitir una longitud no acotada con parada casi segura. Escribir Z para todas las monedas, P para el evento de presente aceptada, T para su probabilidad positiva y F para la de ausente aceptada. Sea W la transcripción de los mensajes, sin contar la decisión final. Con logaritmos binarios se cumple
$$
  \mathbb E[|W|\mid P]\ \ge\ H(W\mid Z,P)\
         \ge \log T-2\log(n^{-1/2}+2F/T).
$$
En particular con F nulo y T acotado inferiormente por una constante positiva, incluso revelar todas las monedas a un observador deja al menos $\log n-O(1)$ bits de incertidumbre sobre la transcripción de los aciertos. Para la esperanza incondicional puede multiplicarse la cota por T.

Fijar las monedas z. Salvo un conjunto nulo todas las entradas terminan, pues son un conjunto finito. Como la parada la determina la historia pública, las transcripciones son un código prefijo y su longitud media, incluso al restringir a P, es al menos su entropía. La decisión de Bob recorta las columnas como antes. En una hoja afirmativa con e aciertos y f errores se tiene por [la cota rectangular](comunicacion.md#2-un-rectángulo-con-errores)
$$
 e\sqrt e\le \sqrt n\,e+2nf.
$$
Para $e\le n$ es inmediato. Si $e>n$, se usa $(e-n)\sqrt e\le2nf$ y $n\sqrt e\le\sqrt n\,e$. Sumar sobre las hojas y promediar en z demuestra
$$
            \mathbb E[\sqrt{e(W,Z)}/n\mid P]\le n^{-1/2}+2F/T.
$$
En efecto, cada hoja aporta una masa de aciertos $e/n^2$ para esas monedas. Dado Z y un acierto, la probabilidad de esa hoja es $e/(n^2 T_Z)$ con $T_Z=\Pr(P\mid Z)$. La entropía es, por tanto,
$$
       \mathbb E[\log T_Z\mid P]-2\mathbb E[\log(\sqrt e/n)\mid P].
$$
El primer término es al menos $\log T$ por convexidad de $s\log s$, promediado con la distribución original de Z antes de dividir por T. El segundo se estima por concavidad del logaritmo y la cota anterior. Esto prueba el enunciado.

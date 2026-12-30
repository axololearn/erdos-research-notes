# Revisión de las alturas variables

29 de diciembre de 2026. Revisé [subdivisiones](84/subdivisiones.md). No vi objeción invalidante respecto a la extensión de [redes](84/redes.md).

Como \(w_i\ge2\), la cota del coste implica \(q\ge\sum h_i+r-1\). Por ello se pueden guardar las alturas positivas excepcionales mediante sus sumas parciales. El coste de codificar los B índices y esas B sumas es \(o(n)\) cuando \(B=o(n)\) y \(k=o(n)\). Si la altura escogida no aparece, pasar a una presente sólo reduce las excepciones. Al fijar parejas repetidas de coste y altura basta un desempate por realización. La unión de ciclos internos no necesita registrar una asignación a las aristas de la red.

Las posiciones ordinarias pueden haber perdido el cero. La cota de contenedores sobre la escalera principal no lo usa. Para las secundarias se puede seguir contando el conjunto completo, que sí lo contiene. Toda diferencia forzada se realiza entre dos peldaños ordinarios, así que trasladar por \(2H\) conserva la paridad y no rebasa el coste máximo más uno.

La variación de un bit tiene módulo dos igual a \(w_i+h_{i-1}+h_i\), porque los signos en las dos transiciones dejan de importar. Sumando sobre cortes consecutivos desaparecen las alturas interiores y queda la paridad exacta del ciclo interno, incluso si ambos extremos son excepcionales. La hipótesis del ciclo externo de cada escalera sigue siendo necesaria para forzar esa paridad.

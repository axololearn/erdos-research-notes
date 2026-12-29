# Coste exacto de la segunda variación en el ejemplo de sobrecarga

29 de diciembre de 2026 UTC. Complemento a [sobrecarga](sobrecarga.md) para Erdős 600. Fijar $r\ge3$, $t=r-1$, $h=t+2$ y tomar G como allí. Sea $0\le\theta\le1$ con $\theta n$ entero. Dar a cada vértice una o dos posiciones, duplicando exactamente $\theta n$ vértices cualesquiera. Escribir E para el número máximo de aristas de un grafo sobre las posiciones con todas sus aristas proyectables a G y en entre uno y $t+1$ triángulos. Valen las mismas estimaciones si se permite conservar aristas sin testigo.

**Proposición.** Uniformemente en los vértices duplicados, con $\epsilon=\exp(-\sqrt{\log n}/16)$,
$$
     \frac{E}{e(G)}
        =(1+\theta)^2-\lfloor t/2\rfloor\theta^2
                 +O_r(\theta^3+\epsilon).
$$
Si $t=2$ la fórmula se precisa en todo el intervalo con
$$
      \frac{E}{e(G)}
          =(1+\theta)^2-\theta^2+\tfrac23\theta^3-\tfrac16\theta^4
                  +O(\epsilon).
$$
La conclusión atañe al máximo sobre los grafos con la proyección indicada. No se trata de una cota superior para el máximo libre de Erdős.

## Argumento

Cada arista levantada se proyecta a una pareja de un único bloque, y todo triángulo levantado a tres puntos de ese mismo bloque. Así se pueden optimizar los bloques independientemente. Antes de borrar aristas la razón es $(1+\theta)^2+O_r(\epsilon)$ por (2) de sobrecarga. La fracción de bloques con j duplicaciones es
$$
                  \binom hj\theta^j(1-\theta)^{h-j}+O_r(\epsilon)
$$
por la misma estimación de productos, tomando el conjunto de duplicados o su complemento en cada coordenada. Con cero o una duplicaciones no hay exceso sobre $t+1$.

Con dos duplicaciones hay t vértices sencillos. Cada par de éstos tiene $t+2$ testigos antes de borrar. Si dos sencillos conservan todas sus aristas incidentes, el par sigue unido y mantiene todos esos testigos. Por ello al menos $t-1$ sencillos deben perder alguna arista, lo que cuesta al menos $\lceil(t-1)/2\rceil=\lfloor t/2\rfloor$ borrados. Basta quitar un emparejamiento máximo entre los sencillos. Cada pareja sencilla que sobrevive pierde uno o dos testigos, pues al menos un extremo está emparejado con un tercer vértice. Las demás aristas ya cumplían la cota superior y pierden a lo sumo un testigo. Todas conservan alguno. Al cobrar esta cantidad exacta en los bloques de dos duplicaciones se obtiene la primera fórmula. Los bloques con tres o más tienen fracción $O_r(\theta^3+\epsilon)$ y en ellos basta la cota trivial de todas sus aristas.

Para $t=2$ quedan dos casos. En tamaños $2,2,2,1$ las seis aristas incidentes en el sencillo tienen cuatro testigos. Quitar una arista no incidente afecta a lo sumo dos de las seis. Quitar una incidente deja sin cambio la otra hacia la misma parte. Por tanto hacen falta dos borrados y basta quitar dos aristas del sencillo a partes distintas. Queda al menos un testigo y a lo sumo tres en toda arista.

En tamaños $2,2,2,2$ hay 24 aristas con cuatro testigos cada una. Cada borrado puede cubrir a lo sumo nueve de las exigencias iniciales, la propia y las ocho aristas que estaban en triángulos con ella. Hacen falta tres borrados. En tres partes A, B y C quitar un emparejamiento de tres aristas que use una de cada par de partes. Cualquier arista desde la cuarta parte pierde un testigo, el compañero de su otro extremo. Una arista superviviente entre A y B tiene un extremo emparejado con C, pues sólo un extremo de A se ha emparejado con B y viceversa y su arista se quitó. Lo mismo vale para los otros dos pares de partes. Se pierden a lo sumo dos testigos por arista.

En consecuencia el número de borrados por bloque promediado vale
$$
  6\theta^2(1-\theta)^2+8\theta^3(1-\theta)+3\theta^4
      +O(\epsilon)=6\theta^2-4\theta^3+\theta^4+O(\epsilon).
$$
Dividir por seis prueba la segunda fórmula. El [control exacto](../../experiments/600/check_overload.py) enumera los conjuntos de borrado hasta encontrar el óptimo para cada una de las cinco configuraciones de $t=2$, contrasta los coeficientes y comprueba la reparación con dos duplicaciones para t desde 2 hasta 100.

    python3 -I -B experiments/600/check_overload.py

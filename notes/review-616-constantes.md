# Parámetros iniciales del argumento de Osorio Oviedo

30 de diciembre UTC. Inspeccioné las líneas 105–523 de la copia osvo.tex. Desde la reducción finita hasta el lema de compleción inclusive basta incluso $t\ge1700u$, con la correspondiente premisa $r\le(5+1/1700)t$ para llegar a ella. Las cifras que **no** deben arrastrarse literalmente a $t\ge3000u$ son 1598, 3197 y la retención 0.998 si se usa sólo el cociente $6/(N_i-1)$ con $N_i\ge2997$. En cambio pueden usarse las siguientes.

* La cota para $j\ge3$ utiliza sólo $r\le(11t+1)/2$. En listas generales $s+x\le2u$ da $N\ge848$, y en las tres listas iniciales $s+x_i\le u$ da $N_i\ge1697$. Las dos estimaciones de momentos con 3.02 sobreviven, pues $(3t+3u)/(t-3u)\le5103/1697<3.02$. Esto incluye $r-M_i=3t+3s+x_i-2$.
* El descarte afecta a lo sumo seis compañeros para cada E fijado. Por tanto la retención marginal supera $1-6/1696-10^{-7}>0.9964$ y la corrección de diagonales $\alpha_i$ supera 0.9994. Para obtener la esperanza condicionada se divide por retención **en cada lista**, sumando luego y dejando intactos los cargos fijos. Los coeficientes resultantes son a lo sumo
$$
90+(59.06+4\cdot19.02/0.9994)/0.9964<226,\qquad
24+(66.32+4\cdot24.12/0.9994)/0.9964<188 .
$$
* En comparación de soportes grandes se tiene $6(t+1)-75\Delta>r$. Si ningún testigo es bajo, cada bueno aporta más de d puntos del soporte opuesto fuera del soporte propio sin cobrar de nuevo los defectos del testigo. En la compleción se conserva $t+s+5\Delta<2t$. Las cifras de pérdida media quedan iguales y $7\cdot226/848<1.96$ permite descartar hasta siete entradas. Las dos respuestas que se recortan cubren en conjunto al menos $2(t-a-\Delta)$ puntos de R y no se solapan allí. Si se usa $(M\cap A)\le m+\Delta$, sale de la cota de triples en A junto con H y M y la exclusión del listado sobre $A\cap H$.

### Versión escrita y Lean

El [§1 de dobles](616/dobles.md) usa $t\ge3000u$, longitud 1498 en general, 2997 en la terna inicial y factores .9996 y .9979. Son válidos y el presupuesto sigue holgado. Con esas cifras comprobé además la sustitución del término $3u$ en la cota común de los cocientes de momentos.

Leí [P616Double](../lean/Erdos/P616Double.lean) frente a [su alcance](616/lean.md), sin repetir compilación. En diagonal los dos tamaños a,b corresponden a lo que toman los J disjuntos de un mismo defecto. En array las variables j,p,w,q son $j_1,\rho,\sigma,\rho'$ y sus tres desigualdades en naturales incluyen los redondeos de h. En share las variables y, y' corresponden a los dos aciertos en el defecto y g,h a las dos intersecciones exteriores. El lado elegido por disyunción queda bajo (7) al restar la intersección. En close se conserva sin redondeo intermedio el doble del lado derecho para el límite de b, y se compara con dos veces el piso. Sin objeción al alcance, que excluye la prueba geométrica de existencia y las dependencias de O.

Adenda §5. En root y margin, escribir t como 3000(D+s)+v y multiplicar la raíz por cuatro, lo que da cota superior 740D+800s+v. El segundo lema aplica el margen con p a lo sumo 154D+128s y conserva el uno adicional. Ambos coinciden con los pasos numéricos.

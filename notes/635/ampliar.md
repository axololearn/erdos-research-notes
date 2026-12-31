# Reservas y progresiones de potencias arbitrarias

31 de diciembre UTC. [Antecedentes](frontera.md). Combinamos [mínimo](minimo.md) y [reservas](reservas.md). Se dobla el desplazamiento en la progresión cuyo módulo puede ser grande y se deja parte del presupuesto de cada testigo sin utilizar.

**Teorema.** En la proposición de reservas reducir el límite superior de A a $N^{1/100}$. Suprimir en S la restricción sobre potencias de primo. Mantener $w\ge TP$. Para $V=\Gamma_N(S)\setminus B$ vale
$$
    (|S|-|V|)\log N\ \le\
       \sum_{y\in S\ \text{señalado según mínimo (1)}}
                 \log \frac{pT^2N}{w(y)^2}.                        \tag{1}
$$
En particular se obtiene la inyección para $S\cup R$ cuando esa suma es menor que $\log N$. Sólo se suman los señalados de S, aunque los de R puedan ser numerosos.

## 1. Qué pueden quitar las reservas

Seguimos la notación de [reservas §1](reservas.md). Escribir $L=\log N$. Una marca inferior $x-w(x)$ de S nunca coincide con $z=(A-1)p$ de B. Como $D(x)-1<p$, tal coincidencia implica $p\mid w(x)$, y $x=z+w(x)\le N<z+2p$ implica $w(x)=p$ y $x=Ap\in R$, imposible. Se entiende la partición en S y R disjunta.

Si un paso ordinario $d=\ell^i\ge t$ desde Y llega a z, necesariamente $d\mid A-1$ o $d=p$. En el segundo caso uno de los dos posibles pares sería $Ap$ y el otro $(A-2)p$, que si es positivo está en conflicto con $Ap$ por diferencia $2p$. Por tanto sólo hay pérdidas en las progresiones de módulo $d\le N^{0.01}$. En éstas se mantiene la prueba anterior con coste por pérdida a lo sumo $L/100$. Se parte de $2|S_d|$ antes de quitar las reservas por el mínimo de la progresión.

Para cada Y que pierde con $F>N^{2/5}$, el caso de b compuesto se trata sin cambio. En el caso de b primo se tiene ahora $N^{0.49}\le b<N^{0.6}$ y se usan **los dos** vecinos $Y\pm db$ en la cuenta de b. Ninguno pertenece a B por tamaño del primo. Si al menos uno aparece entre los pasos ordinarios de b desde algún $Y'\in S_b$, transferir el único cargo a uno de tales puntos. Se sigue teniendo $D(Y')\le d+1$ por $Y'=Y+(\pm d\pm1)b$.

Si ninguno aparece, marcar los dos vecinos para la cuenta de b. Todas las marcas producidas en esa cuenta son distintas porque los centros divididos por b distan más de $N^{2/5}$ y cada uno se ha movido a lo sumo $N^{0.01}$. En una cuenta con $m>0$ pares de nuevas marcas hay al menos $2|S_b|-1+2m\ge 2|S_b|+m$ vecinos sin contar la compensación en el mínimo. Por tanto esas cuentas ya permiten recuperar el coste de sus m cargos incluso si falta un paso superior.

Los cargos restantes recaen sobre puntos $Y'\ge N/4$ con $D(Y')\le N^{2/5}$ situados dentro de algún intervalo ampliado. El argumento de [reservas §3](reservas.md) da un coste a lo sumo $8L/100$ por punto. Sea $c(Y')$ este coste, cero en los demás puntos. Se tiene $c(v)\le C(v)=2\log(w(v)/(TP))$ siempre.

## 2. Las pérdidas que no vienen de reservas

Para $d>N^{0.01}$ llamar malo a d si $|V_d|<2|S_d|$. El argumento del mínimo sigue siendo válido por el §1. Cada d malo es al menos TP y para el último múltiplo $y=Abd$ (A diádico, b impar, nueva notación), el vecino $y-bd$ sigue en V y debe aparecer entre los pasos ordinarios. Sumando como en [mínimo §2](minimo.md) queda
$$
   L(|S|-|V|)\le\sum_{d=\ell^i\ {\rm malo}}\log\ell
                     -\sum_{v\in S}(C(v)-c(v)).
$$

Tomar para cada base prima la mayor potencia mala $d=\ell^i$. Como en [mínimo §3](minimo.md) los grupos de múltiplos usados para pagar son disjuntos entre bases. Para $b>1$, además de y se dispone del otro testigo Y. En los dos casos de aquel argumento
$$
      \frac{w(y)w(Y)}{T^2 N}
             \ge\frac{d^{2/3}}{32T^2}.
$$
Así $C(y)+C(Y)\ge\log d+L/6-2\log(32T^2)$. Incluso descontando $16L/100$ queda al menos $\log d$ para N suficientemente grande, suficiente para todos los niveles de la base.

Si $b=1$ sin cargo en y, aplicar directamente el argumento del mínimo con la tolerancia de (1). Si $b=1$ y $c(y)>0$, el intervalo ampliado asegura $N-y\ge N^{0.99}-3N^{0.7}>N^{0.98}$, de modo que $d>N^{0.98}$ pues $y$ es terminal. El caso i igual a uno es imposible. Todos los cargos de §1 recaen en múltiplos de un entero impar entre 3 y $N^{0.6}$, y aquí $w(y)=d$. Para $i\ge2$ sólo hay niveles malos desde $\lceil i/2\rceil$ en adelante, pues $d<N$ y todas las potencias malas son al menos P. Para i par también se excluye el nivel $i/2$. El coste es a lo sumo $\lceil i/2\rceil\log\ell\le(2/3)L$. Pero $C(y)-c(y)\ge (0.96-0.08)L-2\log T$ basta para ello. Esto prueba (1). Por integridad y Hall se obtiene la conclusión, siempre dejando fijas las reservas.

Quedan entre otros los últimos múltiplos primos de coeficiente diádico mayor que $N^{1/100}$, las potencias puras señaladas y los pares de parte impar inferior a TP.

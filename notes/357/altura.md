# Sumas de longitud hasta una constante por la raíz de log N en toda escala

31 de diciembre UTC. [Comparación de antecedentes](retomar.md). Para todo N suficientemente grande hay una lista estrictamente creciente de enteros positivos hasta N, de longitud al menos $cN$, cuyas sumas de intervalos de longitudes de 1 a $c\sqrt{\log N}$ son todas distintas. Se incluyen comparaciones de longitudes distintas. Aquí c es una constante absoluta positiva.

Usamos la construcción de [Cinna Davis con Codex §§1–2](https://itsdavis.com/solved-conjectures/results/erdos-357-distinct-consecutive-sums/short-lengths/). El cambio está en §3 de ese antecedente, para pasar a **todos** los N. No mejoramos la cota en infinitos N ni se da aquí una cota para todas las longitudes.

## 1. Ventanas de frecuencias logarítmicas

Para entero H grande, d el número de primos hasta H y
$$
                  \epsilon_p=\frac{\log p}{1000 H\log H},
$$
hay T en todo intervalo de longitud $\exp(CH^2)$, C absoluto suficientemente grande, con
$$
                        \|T\log p\|<\epsilon_p \quad(p\le H).      \tag{1}
$$
La distancia es al entero más próximo. Tomamos la función periódica $f_p$ dada por la convolución de ocho probabilidades uniformes sobre $[-\epsilon_p/8,\epsilon_p/8]$ módulo uno. Es continua, nula fuera de la vecindad abierta de radio $\epsilon_p$ y su coeficiente de orden j es
$$
               w_p(j)=\left(\frac{\sin(\pi j\epsilon_p/4)}
                                      {\pi j\epsilon_p/4}\right)^8
              \le \min(1,(2/|j\epsilon_p|)^8)
$$
con valor uno en cero. La función $\prod_p f_p(T\log p)$ tiene serie absolutamente convergente con frecuencias $\omega_z=\sum_p z_p\log p$ para $z\in\mathbb Z^d$, y coeficientes $w(z)=\prod_p w_p(z_p)$. Sólo el origen tiene frecuencia cero.

Fijamos A una constante grande, y
$$
                    \Delta=\exp(-50000 A H^2).
$$
En cualquier intervalo de frecuencias de longitud $\Delta$, los vectores $x(z)=(\epsilon_p z_p)_p$ correspondientes a índices distintos están separados en norma uno por más de $10Ad$. Si no, la diferencia de frecuencias es $\log(r/s)$ para enteros distintos de logaritmos a lo sumo
$$
       \sum_p |z_p-z'_p|\log p
       \le 10000A d H\log H\le 20000 A H^2
$$
por la cota de primos. La desigualdad $|\log(r/s)|\ge1/\max(r,s)$ lo impide.

## 2. Peso total en una ventana

En cada vector ordenamos los módulos de las coordenadas $u_1\ge\dots\ge u_d$, desempatando por primo creciente. Sea j el último índice con $u_j\ge A\sqrt{d/j}$, o cero si ninguno. Guardamos sólo el conjunto de los j primos iniciales de este orden y para cada uno su coordenada redondeada al entero más cercano. El error de redondeo suma a lo sumo $d/2$ y poner a cero las coordenadas restantes cuesta como mucho $A\sqrt d\sum_{i>j}i^{-1/2}\le 2Ad$. Por separación, dos índices de una ventana nunca tienen el mismo registro.

El registro vacío pesa a lo sumo uno. En cada coordenada guardada, su valor redondeado m cumple $|m|\ge(A/2)\sqrt{d/j}$ y el módulo de la coordenada es al menos $|m|/2$. Sumando sobre registros posibles y usando factores a lo sumo uno en las coordenadas omitidas, el peso total de los registros no vacíos es a lo sumo
$$
 \sum_{j=1}^d {d\choose j}
       \left(\sum_{|m|\ge(A/2)\sqrt{d/j}} (4/|m|)^8\right)^j
 \le\sum_{j=1}^d \left(C_0 A^{-7}(j/d)^{5/2}\right)^j\le 1/10.
$$
En efecto la suma de la cola de octavas potencias desde M es $O(M^{-7})$, el coeficiente binomial a lo sumo $(ed/j)^j$, y basta tomar A grande absoluto.

Promediamos la función de §1 contra la trasladada de la convolución de dos probabilidades uniformes en $[-L/2,L/2]$, con $L=100/\Delta$. Por convergencia absoluta cada sumando aporta su coeficiente por una fase de módulo uno por $(\sin(\pi L\omega_z)/(\pi L\omega_z))^2$. En la ventana central $[-\Delta/2,\Delta/2)$ el término constante aporta uno y ocupa el registro vacío. El error de los demás términos centrales es a lo sumo $1/10$. En las otras ventanas de longitud $\Delta$ centradas en $r\Delta$, para $r\in\mathbb Z\setminus\{0\}$, el error total es a lo sumo
$$
 \frac{1.1}{\pi^2 L^2\Delta^2}\sum_{r\ne0} (|r|-1/2)^{-2}<1/100 .
$$
El promedio es positivo sea cual sea la traslación. Como el soporte de la probabilidad tiene longitud $2L\le\exp(CH^2)$, queda probado (1).

## 3. Aplicación

Tomamos $H=\lfloor c_0\sqrt{\log N}\rfloor$ con $Cc_0^2<1/2$. Por (1) podemos tomar $T=K-1/2$, con
$$
       K\in\frac N{4\sqrt e}[1-1/H,1-1/(2H)],\qquad T>H^4 .
$$
Esto cumple literalmente la hipótesis del §1 de Davis. Recordamos el paso que da la densidad. Para $0\le i\le\lfloor K/2\rfloor$ se usan las marcas $\lfloor4K^2 e^{i/K}\rfloor$. Sus incrementos son positivos, crecientes estrictamente y a lo sumo $4\sqrt e\,K+1\le N$, por las cotas de derivada primera y segunda antes de redondear.

Si colisionan intervalos de longitudes $h<k\le H$, las diferencias antes de redondear distan menos de dos, y son al menos $4Kh$. Sus logaritmos multiplicados por K distan por ello menos de $1/(2h)$. A longitud h desde la marca i la diferencia sin redondear es
$$
             4Kh \exp((i+h/2)/K)\ U(h/(2K)),\qquad U(v)=\sinh(v)/v .
$$
La función U es creciente para v positivo y $0\le\log U(v)\le v^2/2$ por sus series. Por el margen $K/2$ de los índices se sigue $\log(k/h)<0.51$, y en particular $h\ge 2$. Además (1) y factorización dan $\|T\log h\|\le 1/(1000H)$, e igual para k. En consecuencia
$$
  \left\|\frac{k-h}2+\frac{\log(k/h)}2\right\|<
     \frac1{2h}+\frac1{500H}+\frac{H^2}{8K}<\frac{0.52}h.
$$
Para $k-h$ par esto es imposible pues $h\ge3$ y $\log(k/h)/2\ge 1/(h+2)\ge 0.6/h$. En el caso impar la distancia es al menos $0.245$ si $h\ge3$ y es mayor que $0.29$ si $h=2$ (sólo $k=3$). Longitudes iguales se separan por crecimiento estricto. Quedan así $(1/(8\sqrt e)-o(1))N$ términos en cada escala.

[Control del empaquetamiento](../review-357-peso.md) y [lectura de la aplicación](../review-357-horizonte.md).

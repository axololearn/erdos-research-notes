# Coste de reconocer las celdas presentes con errores en ambas direcciones

29 de diciembre de 2026 UTC. Consecuencia para matrices de [Erdős 810](fuentes.md). Se usa el [modelo de comunicación por rectángulos](https://cs-people.bu.edu/mbun/courses/591_F19/notes/lec2.pdf) y se permite una decisión probabilística.

## 1. Enunciado

Sea A una matriz de n filas y n columnas con coloración propia de sus unos en a lo sumo n colores y con cada rectángulo lleno multicolor. Alice conoce la fila, Bob la columna. Conocen la matriz y pueden intercambiar bits antes de decidir si la entrada es uno. La regla para el siguiente emisor y la parada se fija por la transcripción pública y los bits aleatorios públicos. Se permite que la respuesta final la produzca sólo Bob usando su entrada y la transcripción. Se admite aleatoriedad privada adicional independiente de las entradas. Suponer como máximo a bits enviados por Alice y b por Bob en cada ejecución.

Para una celda uniforme independiente de las monedas, sean
$$
 T=\Pr(\text{entrada uno y se acepta}),\qquad
 F=\Pr(\text{entrada cero y se acepta}),\qquad
 D=(T-2^{a+b}/n)_+.
$$
Entonces
$$
                  2F\ge\max\left\{2^{-\min(a,b)}D^2,\
                                       2^{-(a+b)/2} D^{3/2}\right\}.      \tag{1}
$$
Estas probabilidades se miden respecto de todas las celdas. Así, si se requiere aceptar al menos la mitad de las entradas presentes de una matriz de densidad $\delta$, y $F<\delta^2 2^{-\min(a,b)}/32$, se necesita $a+b>\log_2(\delta n/4)$. En particular, en un protocolo de un solo sentido con esa cobertura y $F<\delta^2/32$, la cota para el número de bits perdidos frente a enviar el índice de la fila es a lo sumo $\log_2(4/\delta)$ más el redondeo. El resultado conserva contenido para densidades que decrecen, como las de [las tres coronas](coronas.md).

## 2. Un rectángulo con errores

Para un rectángulo de u filas y v columnas positivas escribir e para sus unos y $f=uv-e$ para sus ceros. La [cuenta de ausencias](anchas.md#1-dos-cuentas-de-ausencias) en esas filas y columnas y los n posibles colores da
$$
                   2e^2/v+e^2/n\le(2u+1)e.
$$
En efecto cada suma de cuadrados se acota por el cuadrado del total dividido por la cantidad de sumandos. Si $e>0$, al dividir se obtiene $(e-n)v\le 2nf$. Aplicar también la versión traspuesta. En consecuencia para $x=(e-n)_+$ se tiene
$$
                     2nf\ge x\max(u,v).                               \tag{2}
$$
Esto incluye $e=0$ y recupera el límite de n unos en cualquier rectángulo sin ceros.

## 3. Reparto de los bits

Fijar todas las monedas. Cada transcripción final determina un rectángulo de entradas por inducción a lo largo del protocolo. Si Bob decide al final, limitar las columnas de ese rectángulo a las de respuesta afirmativa. Conservar los rectángulos aceptados no vacíos, disjuntos entre sí. Denotar por $u_i,v_i,e_i,f_i,x_i$ sus parámetros. Hay a lo sumo $K=2^{a+b}$ rectángulos. Además
$$
                    \sum_i v_i\le n2^a,\qquad \sum_i u_i\le n2^b .
$$
Fijada una columna, los mensajes de Bob son deterministas al conocer la transcripción parcial. El árbol restante sólo ramifica en las elecciones de Alice y tiene a lo sumo $2^a$ hojas. Análogamente para una fila fija, incluso después de recortar las hojas por la decisión final.

Poner $X=\sum_i x_i$. Resulta de (2) y Cauchy–Schwarz que
$$
    2n\sum_i f_i\ge\sum_i x_i u_i\ge \sum_i x_i^2/v_i
                                    \ge X^2/(n2^a).
$$
Intercambiar filas y columnas da el otro exponente individual. Además $\max(u_i,v_i)\ge\sqrt{x_i}$, luego por convexidad
$$
             2n\sum_i f_i\ge\sum_i x_i^{3/2}\ge X^{3/2}/\sqrt K .
$$
Todas las cuentas valen también para la lista vacía. Como $X\ge\sum_i e_i-nK$, se tiene $\mathbb E X\ge n^2 D$ al volver a promediar las monedas, y $\mathbb E\sum_i f_i=n^2F$. Una última aplicación de convexidad a los dos miembros derechos da (1).


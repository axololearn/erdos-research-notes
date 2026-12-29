# Un límite de la estrategia de correlaciones locales

29 de diciembre de 2026 UTC. Observación metodológica para [Erdős 153](https://erdosproblemaday.com/problem/153). La [cota por primitivas](cota.md) emplea las correlaciones a desplazamiento fijo de las sumas y diferencias, como en [mrm-vdb](https://github.com/mrm-vdb/sidon-gap-bounds/blob/main/proof.md). Es natural ampliar el número de desplazamientos y las desigualdades locales. Hay una barrera incluso si se admiten a la vez todos los desplazamientos fijos no nulos y todas las desigualdades válidas para cada ley estacionaria local.

## Relajación precisa

Fijar una función no negativa u en $[0,1]$, extendida por cero, con $0<v=\int u$ y $\int u^2\le1$. En la notación de la prueba de 30.5841 se tiene $u=p/\sqrt L$ y $v^2=1/L$. Las densidades por sitio para las sumas y diferencias son
$$
 q(s)=(u*u)(s)/2,\qquad r(z)=(u*\widetilde u)(z),\qquad \widetilde u(t)=u(-t).
$$
Estas funciones toman valores entre cero y uno por Cauchy. Asignar por cada s de $[0,2]$ una ley estacionaria binaria X sobre los enteros con media q(s), y por cada z de $[-1,1]$ otra ley Y de media r(z). Las esperanzas siguientes se toman en la ley de su posición macroscópica. Imponer, para cada entero j distinto de cero,
$$
 4\int_0^2 \mathbb E_s X_0X_j\,ds=\int_{-1}^1 \mathbb E_z Y_0Y_j\,dz.
$$
Es la igualdad asintótica de pares tras dividir por el diámetro. La función objetivo local es
$$
 \frac{2}{v^2}\int_0^2\mathbb E_s[X_0 G^2]ds,
$$
donde G es la distancia al siguiente uno si $X_0=1$, y cero en otro caso. El denominador de normalización viene de $\int q=v^2/2$. La relajación no impone que las leyes procedan de sumas y diferencias de un mismo conjunto.

## Leyes que satisfacen todas las condiciones

En cada posición tomar una sucesión independiente de Bernoulli de la media prescrita. Sólo se requieren las leyes individuales, sin elegir un acoplamiento por posiciones distintas. Para j no nulo las dos correlaciones son $q(s)^2$ y $r(z)^2$. Por Plancherel,
$$
 4\int q^2=\int |\widehat u|^4=\int r^2.
$$
Luego todas las restricciones se cumplen simultáneamente. Condicionada a $X_0=1$, la espera G tiene distribución geométrica de parámetro q. En los puntos donde q es positivo,
$$
 \mathbb E_s[X_0 G^2]=(2-q)/q.
$$

Tomar $u(x)=c(1-\log x-\log(1-x))$ para $0<x<1$, con c positivo bastante pequeño para que $\int u^2\le1$, posible por integrabilidad de los cuadrados de los logaritmos. Para $0<s\le1$ los dos argumentos de la convolución están entre cero y s a lo largo de un intervalo de longitud s. Así $q(s)\ge c^2s(1-\log s)^2/2$. Por simetría se tiene la misma cota a distancia s del otro extremo. En consecuencia $\int_0^2 1/q<\infty$ y el coste es finito.

Las leyes satisfacen por definición cualquier desigualdad válida para todas las leyes estacionarias consideradas separadamente, incluidas las provenientes de potenciales de estado finito. Esto sigue siendo cierto si se cambia el número finito de pasos o se toman pesos de ambos signos. La barrera corresponde a esas restricciones globales de dos puntos y a la relajación exacta descrita. No excluye argumentos con información conjunta de varias posiciones macroscópicas, identidades adicionales con pesos que dependen de las cuatro marcas, o escalas que varíen con el cardinal. No ofrece un contraejemplo entero.

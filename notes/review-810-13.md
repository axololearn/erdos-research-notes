# Revisión de la norma real y de la cota para potencias

29 de diciembre de 2026 UTC. Lectura de [norma](810/norma.md), [multiplicadores](810/multiplicadores.md) y la parte de determinantes de [impares](810/impares.md). No veo un fallo invalidante.

1. Para una cantidad impar b de ciclos de longitud múltiplo de L la métrica bilineal en el autoespacio tiene determinante de clase $(-1)^b$. El determinante del operador antisimétrico tiene clase $(4q-a^2)^b$, por pares de autovalores opuestos. El producto cuadrado da la raíz y de $a^2-4q$ en el cuerpo ciclotómico. El cociente del texto es fijo por conjugación y se puede tomar su norma en el subcuerpo real. Cada par de residuos $j,-j$ contribuye $(1-\zeta^{2j})(1-\zeta^{-2j})$ al producto de la norma del factor restante. Dos permuta las unidades y se obtiene $\Phi_L(1)$ una sola vez. La hipótesis de dos primos impares proporciona tanto valor uno para ese factor como grado real par.
2. Los cuadrados de los conjugados son distintos. Una colisión con signo contrario, trasladada por una potencia primitiva que lleve el primero a un valor mayor que uno, obligaría al segundo a caer bajo menos uno. El polinomio mónico es entero y tiene raíces simples.
3. El factor $4^i$ limpia todos los denominadores del coeficiente de índice i. El radio elegido está dentro del disco de convergencia. La cola multiplicada por $4^h$ es a lo sumo $18\cdot144^h/(T-18)$, menor que uno bajo la hipótesis usada. El límite de coeficientes de E corresponde a $16\cdot8\cdot18^2=41472$. La división por la potencia máxima de X deja entero el polinomio y no elimina la raíz T. Es lícito usar el límite del término independiente aunque éste no fuera el inicial.
4. En el caso primo la L escogida por multiplicadores sí tiene la condición de paridad, por su elección en impares. Como $L\mid p-1$ y L es impar, incluso $L\le(p-1)/2$. Se sigue la conclusión ya para $e\ge(p-1)/2$ mediante $50000<31^4$.

## Ajuste de la constante a 1600

Usar $U=T-4$ y repetir la expansión con raíces $a_j^2-4$ de valor absoluto a lo sumo cinco. Para una inmersión de argumento $2\pi/L$ se tiene $|a_j|\le1$ y la raíz correspondiente tiene módulo a lo sumo cuatro. En un círculo de radio $r<1/5$ el cuadrado del módulo de la raíz analítica está acotado por $(9/5)2^{2h-1}$. Integrando y dejando subir r a un quinto resulta
$$
          \sum_{i\ge0}|b_i|^2 5^{-2i}\le0.9\cdot4^h .
$$
Se conservan los denominadores anteriores. Si $T>1600^h$, entonces $U>1600^h-4$ y la cola de la raíz positiva multiplicada por $4^h$ no supera $5\cdot40^h/(U-5)<1$ para $h\ge2$. Se fuerza de nuevo la igualdad con el polinomio truncado Q.

El coeficiente de grado $2h-j$ en $P(U+4)-Q(U)^2$ suma los productos $b_i b_k$ con $i+k=j$ y $\max(i,k)>h$. Por Cauchy–Schwarz su módulo no supera $5^j\cdot0.9\cdot4^h$ usando la suma anterior. Tras multiplicar por $16^h$, todos los coeficientes están acotados por $0.9\cdot1600^h$. Esto impide la raíz entera $U>1600^h-4$. La mejora vale para la misma hipótesis de L con dos primos.

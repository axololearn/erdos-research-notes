# Una cota óptima en la primera semirrecta de dos colas binarias

29 de diciembre de 2026 UTC. Pregunta [195 de Erdős](https://erdosproblemaday.com/problem/195). El antecedente es la [prueba de compatibilidad de dos semirrectas de Davis](https://github.com/1337isnot1337/solved-conjectures/blob/675654f67f240d08a3d9f348ec715cf3192c9b31/research/erdos-195-signed-monotone-progressions/SPLIT-TAILS.md). Estudiamos una condición auxiliar sobre un orden lineal. **El argumento no decide el caso de una enumeración arbitraria de los enteros.**

## Enunciado

Sea P una palabra finita de enteros distintos, seguida de los enteros todavía libres de $[0,\infty)$ en un orden binario T y, a continuación, los enteros libres de $(-\infty,0)$ en T invertido. Suponemos que el orden total evita toda progresión aritmética de cuatro términos con paso no nulo en el orden indicado, para ambos signos del paso.

En un nodo $r\bmod q$ del árbol binario, con q potencia de dos y $0\le r<q$, sustituir $r+qj$ por j. T elige qué paridad de j va primero al comparar las dos ramas. Llamamos X a la primera e Y a la segunda. Estas elecciones son independientes en los distintos nodos. La normalización conserva los signos en el sentido $r+qj\ge0\iff j\ge0$, así que la hipótesis se hereda en cada nodo.

En las coordenadas de cualquier nodo, sea L la mayor magnitud de un término negativo de P en el nodo, con L igual a cero si no hay ninguno.

1. **Cota elemental.** Todo término no negativo y de P en Y cumple $y\le L+14$.
2. **Cota óptima si L es cero.** En ese caso $y\le8$. Es posible alcanzar 8. Además es imposible que P contenga todos los enteros del 0 al 9 en el nodo. Sí es posible que contenga del 0 al 8.

Se deduce una condición entre los dos lados del corte. Si P contiene $0,\ldots,10q-1$, debe contener al menos un negativo en cada clase módulo q. En efecto, en cada nodo de ese nivel aparecen todas las coordenadas $0,\ldots,9$. En particular se requieren al menos q negativos. Si el primer lado se toma a la izquierda de un corte, se puede reflejar y trasladar antes de aplicar el enunciado.

## Prueba elemental

Tomemos en Y el mayor y no negativo que figure en P. Todo $x\in X$ con $0\le x<(y-L)/2$ debe figurar antes de y. De lo contrario la progresión

$$
y,\quad x,\quad 2x-y,\quad 3x-2y
$$

quedaría ordenada. Los dos últimos términos están por debajo de $-L$ y son libres. En la segunda semirrecta la paridad de y precede a la de x. Cualquier x no negativo, incluso libre, aparece antes que ambos. Para estos x se deduce además

$$
2y-x\in P.
$$

En efecto, $3y-2x$ está en Y y es mayor que y, luego está libre. Si también quedara libre $2y-x$, la progresión que empieza por x,y quedaría ordenada, pues en la primera semirrecta X va antes que Y.

Supongamos $y\ge L+15$. Para $e\in\{0,1\}$ igual a la paridad de X se pueden usar $x=e,e+2,e+4,e+6$. Los cuatro reflejos, en las coordenadas del nodo X, dan cuatro enteros consecutivos de $y-e-3$ a $y-e$. Todos son al menos $y-4$.

Sea B la segunda rama del nodo X. Dos de esos cuatro valores están en B. En las coordenadas del nodo B son consecutivos y al menos $(y-5)/2$. Uno pertenece a su segunda rama. El máximo z de esa rama entre los términos no negativos puestos es por tanto al menos $(y-5)/2$. La magnitud negativa máxima dentro de B es a lo sumo $\lceil L/4\rceil$. En particular $z\ge\lceil L/4\rceil+3$. Aplicando el argumento inicial en B con el representante 0 o 1 de su primera rama, encontramos en B un término de coordenada al menos $2z-1$.

De vuelta en las coordenadas de X, ese término está en su segunda rama B y vale como mínimo $4z-2\ge 2y-12$. Esta cantidad supera y. La magnitud negativa máxima en X es a lo sumo $\lceil L/2\rceil\le L$. Podemos repetir el argumento en X y producir una cadena de máximos estrictamente crecientes en coordenadas normalizadas. Cada coordenada no negativa está acotada por el máximo de P en las coordenadas originales. Es una contradicción. ∎

## Reducción del caso L igual a cero a siete verificaciones finitas

Consideremos P sin ningún negativo. Si alguna segunda rama tiene un término de coordenada al menos 9, tomemos el máximo m de todas esas coordenadas en todos los nodos. Existe porque todas están acotadas por el máximo de P. La primera parte da $9\le m\le14$. Restringir al nodo donde se alcanza m y normalizar. En la raíz resultante m está puesto y pertenece a Y. En todos los nodos sigue vigente la cota m.

Para cada m entre 9 y 14 se examinan únicamente los enteros de 0 a $5m$. En la séptima verificación se usa la cota 8 ya demostrada por las seis anteriores y se exige la presencia de 0 a 9 en la raíz, en lugar de exigir que 8 esté en Y. Las variables son la presencia en P, las preferencias de cada nodo consultado y las comparaciones de cada pareja de enteros en la ventana. Se imponen las condiciones necesarias siguientes.

* Una presencia precede a toda ausencia. Dos ausencias se comparan según T.
* En cada nodo, una presencia de coordenada mayor que m debe estar en su primera rama.
* Si $0\le x<y$ y $h=y-x$, considerar $y,x,x-h,x-2h$. Si $x-h<0$, la preferencia de x sobre y en T exige x antes de y en el orden total. Ambos términos negativos irían de otro modo en orden, por la inversión de T. Si $x-h\ge0>x-2h$, se impide y antes de x antes de $x-h$, porque el último término negativo seguiría necesariamente a los tres.
* Se excluyen las dos orientaciones de toda progresión de cuatro en la ventana. Se excluyen los ciclos de tres comparaciones para las ternas de diámetro a lo sumo 20. Bastan estas condiciones necesarias, aunque se omitan otras condiciones de transitividad.

El [generador de cláusulas](../../experiments/apex_cnf195.py) usa un literal positivo de preferencia para el bit cero y un literal de orden positivo si el menor valor numérico va primero. El [verificador](../../experiments/apex_check195.py) elimina las cláusulas satisfechas por los literales unitarios y borra en las restantes las negaciones de éstos. Una cláusula vacía o dos unidades opuestas cierran la rama. Si nada se fuerza se prueban ambos valores de una variable. No se acepta una asignación parcial sin contradicción ni se considera prueba agotar un límite de búsqueda.

| m | Supuesto | Hojas que terminan en contradicción |
| --- | --- | --- |
| 9 | máximo | 33 |
| 10 | máximo | 27 |
| 11 | máximo | 27 |
| 12 | máximo | 15 |
| 13 | máximo | 17 |
| 14 | máximo | 21 |
| 8 | están puestos 0 a 9 | 4 |

Cada fila es un árbol binario completo de casos. La parte no acotada del argumento está en la primera prueba y en la elección de un máximo global. Las siete contradicciones prueban la segunda parte salvo los ejemplos.

## Alcance de las dos cotas

Para alcanzar 8 en Y tomar

$$
P=(3,23,13,1,7,15,9,5,11,8)
$$

con preferencia impar en la raíz. Para cubrir del 0 al 8 tomar

$$
P=(0,2,22,12,10,6,3,14,8,7,5,1,4)
$$

con preferencia par en la raíz. El [comprobador de los ejemplos](../../experiments/split_exact195.py) imprime las preferencias requeridas. Las demás pueden elegirse libremente.

Para verificar los ejemplos, si a,b ya están en orden en P, se exige que $d=3b-2a$ preceda a $c=2b-a$ cuando ambos están libres. Si c ya aparece después de b se exige que d ya aparezca antes de c. Si sólo a está puesto y los otros tres son libres, un fallo exige que b sea no negativo y d negativo. Se prueban todos los pasos $-h$ con $1\le h\le a$. Si c es no negativo hay que situarlo antes de b, y si es negativo hay que situar d antes de c. Esas obligaciones y sólo ésas se añaden al árbol. Por alternancia en el primer bit distinto, tres términos seguidos dentro de la misma semirrecta son imposibles. Cuando los cuatro están libres y hay dos en cada lado, la comparación del primer par es la opuesta de la del segundo. Esto justifica que el test cubra la totalidad de los enteros. La comprobación directa adicional en $[-600,600]$ es sólo un control.

Desde la raíz del proyecto, ejecutar `python3 -B experiments/apex_check195.py` y `python3 -B experiments/split_exact195.py`. No se necesita un solucionador externo. La búsqueda inicial empleó Z3. Los resultados se vuelven a deducir con la biblioteca estándar de Python.

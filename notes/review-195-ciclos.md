# Revisión de la plantilla cíclica y cadenas de residuos prescritos

29 de diciembre de 2026 UTC. Revisé [ciclos](195/ciclos.md) y [gris.py](../experiments/195/gris.py). No hallé defecto invalidante. El segundo apartado extiende el uso de la plantilla en papel.

## Revisión

La comprobación finita cubre los dos signos y los 156 pares de inicio y paso no nulo por signo. La transformación negativa usa enteros entre 2 y 5 en las cuatro clases de anclas. En las otras clases basta reducir módulo 13. Ejecuté el archivo con `python3 -I -B experiments/195/gris.py 12` y, de modo adicional, comprobé para ambos signos hasta altura siete la ausencia de ternas en la palabra entera P, la pertenencia de cada distancia vecina al conjunto de potencias de 13 indicado y el tamaño exacto de cada subpalabra de anclas. La comprobación sólo abarca alturas finitas.

Al levantar, un paso no nulo módulo 13 da cuatro clases distintas, y uno divisible por 13 sitúa todos los elementos en un mismo hijo. Lo mismo vale para las condiciones de ancla simple y doble. Si se quitan anclas, no basta con restringir un orden de la cola anterior. La prueba usa T en **todos** los enteros y por eso puede reinsertar las anclas omitidas en sus posiciones según T. Las parejas necesarias para la cadena están fuera de P en sus dos términos finales y sus dos términos iniciales son disjuntos de los de cualquier otra pareja por la clase de la unión respectiva.

En los órdenes terminales el primer bit en que las tres etiquetas de una progresión difieren es el de la valoración dos de su paso. Las dos exteriores están de un mismo lado y la central del opuesto. La alternancia de preferencias asegura que en la expansión de cualquier entero quedan infinitas elecciones preferidas y no preferidas. Esto permite interponer una etiqueta estrictamente intermedia y evitar extremos. Quitar una palabra finita y concatenar clases sin extremos y densas conserva esas propiedades en la cola.

## Refuerzo mediante transformaciones afines

**Proposición.** Para todo m positivo coprimo con 13 y toda palabra de n residuos módulo m, se pueden escoger etiquetas distintas en esas clases que se vean forzosamente en el orden dado en toda prolongación lineal sin cuaternas de una palabra de $2(n-1)$ anclas. Existe al menos una de esas prolongaciones, con cola densa y sin extremos.

Más precisamente, sirve cualquier cadena de enteros $z_0,\ldots,z_{n-1}$ con
$$
                 v_{13}(z_{i+1}-z_i)=i\qquad(0\le i<n-1).
$$
Tal cadena se obtiene eligiendo $z_0$ en el primer residuo y, para cada i, un salto $13^i u_i$ que dé el siguiente residuo, con $u_i\equiv1\pmod {13}$. El teorema chino del resto lo permite. Cualquier suma de saltos consecutivos es no nula por la valoración mínima única.

Inducir sobre n conservando todas las condiciones suficientes de [ciclos §1](195/ciclos.md), la ausencia de ternas en P, la cadena fuera de P y la disjunción de sus parejas de anclas. Para una sola etiqueta basta el orden binario. Para dos o más poner $x=z_0,y=z_1$ y
$$
           a=3y-2x,\quad f(d)=a+(x-y)d.
$$
Entonces $f(0)=a$, $f(1)=2y-x$, $f(2)=y$, $f(3)=x$, y f es invertible módulo 13. Aplicar f a la plantilla de clases. En la clase y usar el hijo correspondiente a la cadena $(z_i-y)/13$ para $1\le i<n$, cuyas valoraciones consecutivas vuelven a empezar en cero. Usar en las demás clases órdenes terminales. La palabra P concatena la palabra de ese hijo levantada por $u\mapsto y+13u$ y las dos etiquetas $f(0),f(1)$ en ese orden. La clase $f(3)$ aporta la primera etiqueta libre x y ninguna ancla. El orden entre clases de la palabra es una subpalabra de $f(\mathcal A)$ y el orden de clases de T es $f(\mathcal B)$.

Los pasos no divisibles por 13 se resuelven por la plantilla afín, y los restantes por la inducción o por el orden terminal. La pareja nueva fuerza x antes de y, las anteriores comparaciones dentro del hijo se conservan y las dos nuevas anclas son disjuntas de las demás por residuos. Hay $2(n-2)+2$ anclas y la cola tiene la descripción requerida.

La misma inducción admite una cadena donde cada subintervalo no vacío de saltos tenga valoración mínima alcanzada una sola vez. Si el mínimo global es positivo, todos los términos están en una clase. Levantar por esa clase la construcción normalizada al dividir las diferencias por 13, y usar una plantilla con esa única clase de anclas y terminales en las demás. Este paso reduce el mínimo. Si vale cero, separar la cadena en la unión que da ese mínimo único. Los dos lados caben en las clases x e y, respectivamente, y se aplica la inducción a cada lado en sus propias coordenadas. En el orden de P va primero el hijo y, después el hijo x y al final las dos anclas de la unión. Esta versión permite la profundidad logarítmica del código de la nota con residuos prescritos, escogiendo las valoraciones del árbol equilibrado y usando el mismo argumento del resto chino.

El enunciado sigue tratando órdenes lineales auxiliares. No se deduce que esas palabras inicien enumeraciones por los naturales.

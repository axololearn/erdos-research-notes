# Por qué sería falso exigir un solo tamaño macroscópico

Usar el cuerpo F de orden q igual a una potencia de dos mayor que dos. Fijar una forma lineal no nula l de F al cuerpo de dos elementos. Sobre los puntos $(x,z)$ de $F^2$, tomar los siguientes bloques.

* Las q filas verticales.
* Para cada pendiente s nula o con $l(s)=1$, todas las rectas $z=sx+c$.
* Para cada $t\ne0$ y cada c, partir $z=tx^2+c$ en las dos clases de $l(tx)$.

Dos puntos en filas distintas determinan la pendiente $s=(z+z')/(x+x')$ y el parámetro $t=s/(x+x')$ de la parábola. Si $s\ne0$, pertenecen al mismo fragmento de esa parábola exactamente cuando $l(t(x+x'))=l(s)=0$. Si s es cero, se usa la recta horizontal. Así se cubre cada pareja exactamente una vez.

Hay $q(q/2+2)$ bloques de tamaño q y $2q(q-1)$ de tamaño $q/2$. Ambos tamaños aportan una fracción positiva de todos los pares. Por tanto sería falso que con un número lineal de bloques todos salvo una fracción despreciable de los pares deban usar un único tamaño asintótico. El ejemplo es compatible con la [concentración cerca de tamaños recíprocos](frobenius.md). Como sistema de clases laterales de subespacios afines, su simetría impide de antemano la multiplicidad buscada, por [Davis](https://itsdavis.com/solved-conjectures/results/erdos-block-size-multiplicity/regularity/). No se afirma novedad de la construcción.

El [programa](../../experiments/734/mixta.py) verifica todos los pares y el recuento para q igual a 4, 8, 16 y 32. Se ejecuta mediante `python3 -B experiments/734/mixta.py`.

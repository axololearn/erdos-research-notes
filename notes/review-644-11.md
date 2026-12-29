# Lectura adversarial de la cota de 77/100 para ocho filas

29 de diciembre de 2026 UTC. Revisión de IA de [limite77.md](644/limite77.md), [band77.py](../experiments/644/band77.py) y [band77_masks.json](../experiments/644/band77_masks.json), con SHA-256 de prefijos 67f92dda, 5c423dfe y 0ea0516b. No hallé una objeción invalidante. Reproduje el verificador y repetí tanto las pruebas fijas como las adaptativas con un recálculo aparte. La segunda verificación de la parte adaptativa usa el mismo decisor racional de Z3 para otras fórmulas. Sin revisión humana ni formalización.

## 1. Primeras tres filas y elección desigual

La negación estricta con $Tk+7$ equivale a negar la cota con parte entera. Cada petición de ausencia se justifica por esa negación, sin compacidad ni finitud de H. Con siete o menos filas la cota sería inmediata. Con ocho o más, una lista repetida de longitud a lo sumo ocho se reduce a sus filas distintas y se amplía a ocho. En particular, no se necesitan restricciones de desigualdad entre las filas elegidas sucesivamente.

En el paso simétrico cada extremo pedido tiene tamaño a lo sumo la capacidad entera de la diferencia. La doble intersección inicial más los dos techos no supera $Tk+2$ y la cota superior para la mayor de las otras dos es $(1.23-d)/2$. En el paso desigual con $d\in[0.39,0.45]$ las cantidades de las dos diferencias son $0.61-d\in[0.16,0.22]$ y $0.16$. Ambas caben, incluidos sus techos. En unidades de k y sin redondear, la suma con d es exactamente $0.77$. Las intersecciones resultantes son de tamaños como máximo $0.39$ y $0.84-d\in[0.39,0.45]$ respectivamente. Por ello ordenar ambas conserva la cota de $0.39$ para la menor y $0.84-d$ para la mayor. El código en el paso de índice 1 usa B igual a $390/1000$ y exactamente esas restricciones. Deja abierta la posibilidad de igualdad en el extremo $0.39$ aunque antes se haya excluido. Esto debilita las hipótesis y no falsea el resultado.

La triple intersección vacía da las seis clases disjuntas y el dominio ordenado del texto. Toda pareja transversal ha de usar una clase doble en uno de sus puntos. El otro debe cortar la fila restante. Los productos entre clases dobles distintas y los productos de cada doble con la simple correspondiente agotan así las posibilidades.

## 2. Máscaras, prioridades y redondeo

Las máscaras se leen como ausencias requeridas, sin imponer presencia cuando falta un bit. La intersección de dos máscaras enfrentadas basta para descartar la pareja transversal. Las exteriores admiten o no el cero y las interiores lo excluyen. El cero sólo se usa en una exterior que efectivamente ya se sabe ausente en la cuarta fila. La eliminación de superconjuntos al formar listas no crea un certificado incorrecto. El recálculo de abajo admite también máscaras dominadas.

Un reparto extremo puede elegirse porque las masas son fijas y las variables no negativas, con cada coordenada acotada por su masa. Si hay más de $a+b$ entradas positivas se puede perturbar el soporte preservando las a masas y todas las b cargas. El déficit entero tras truncar una subclase con h variables positivas es a lo sumo $h-1$. En total se reasignan a lo sumo b puntos y cada carga crece a lo sumo en b puntos. No hay que sumar a la carga el gasto de la elección anterior de D. Cada petición se hace respecto de una fila nueva y puede repetirse una fila anterior.

Cada prioridad contiene la fila correspondiente a la simple final. La prioridad 1, añadida en esta verificación, acaba en $Q_2$ y contiene $P_1,P_3$. La condición de prefijo permite traza cero aun si el resto del prefijo supera el umbral. Si el corte cae antes de la clase en cuestión, la cota por el excedente se debilita y la cota por el tamaño de la clase permanece. Se exige una sola respuesta por prioridad y se obliga a fallar todas sus pruebas para esa misma respuesta. No se enlazan prioridades diferentes.

Para el tope final, $d\ge0.54$ obliga a $u\le0.345$, y la ausencia previa de $(0.15,0.54)$ impone $y,z\le0.15$. La petición de $Q_1$ está entre $0.77-0.595+0.245-0.30=0.12$ y su capacidad $1-y-z$. Su techo cabe y el remanente acota la traza por $1+x-0.245-0.77=x-0.015$. La petición en $P_1$ también cabe y deja traza a lo sumo $0.245$. Estas cantidades dan los mismos signos que el programa.

## 3. Sistema finito y comprobaciones

Los vértices de las regiones fijas tienen normales activas de rango tres aun en dimensión inferior. Orientar el núcleo homogéneo por el primer coeficiente no nulo positivo no pierde vértices con coordenadas todas no negativas y denominador positivo. La factibilidad se interpola por convexidad dentro de una región con un único esquema de máscaras, ya que todas las masas son funciones afines. En los tests adaptativos, al sumar el ortante al conjunto compacto de cargas factibles se obtiene un convexo cerrado con separadores de mínimo finito necesariamente no negativos. Cada expresión de coste mínimo es lineal en una celda del arreglo por precios de subconjuntos. Un vértice normalizado necesita tres paredes linealmente independientes, incluyendo en su caso caras de la frontera del ortante. Una clase positiva sin máscara permitida hace fallar el reparto. Las clases vacías se pueden suprimir. En los demás casos el fracaso exige estricta separación.

Las seis etapas usan en orden los mismos intervalos cerrados y brechas abiertas que en la tabla. En la segunda etapa no hay tests adaptativos ni restricciones de respuesta. Los esquemas fijos bastan después de la elección desigual. Reproduje 26 celdas, 291 vértices con multiplicidades, 101 rayos y seis devoluciones `unsat` con 5, 0, 6, 7, 4 y 2 tests.

Como cotejo adicional usé el código de recálculo dual de una versión anterior sustituyendo el archivo por `band77_masks.json` y la comparación final por `100*sum(a*b for a,b in zip(sizes,coeff))<=77*den`. Los 8806 rayos de cinco posiciones comprobaron los 291 vértices obtenidos por eliminación racional. Para la parte adaptativa usé sólo las definiciones auxiliares del mismo código anteriores a `R=list(rays(5,16))` y añadí el siguiente bloque. Se trabajan milésimas en todas las variables, se recorren las seis permutaciones de las intersecciones originales y se usa directamente la asimetría en el par original, sin ordenar esas dos cotas. Las 36 instancias resultaron incompatibles. Se incluye el [código completo de ambos recálculos para este certificado](../experiments/644/permutations77.py).

```python
import z3 as z3
with open('experiments/644/band77_masks.json') as inp:
    rules=load(inp)
R=list(rays(4,5))
for sid,((lo,hi,a,b),tests) in enumerate(zip([(250,390,0,0),(390,450,250,390),(190,250,250,450),(450,540,250,450),(150,190,190,540),(540,595,150,540)],rules['adaptive'],strict=True)):
    S=z3.Solver()
    x,y,z=z3.Reals('X Y Z')
    P=[x,y,z]
    S.add(z>=0,y>=z,x>=y,x+y<=1000)
    for t in P:S.add(z3.Or(t<=a,t>=b))
    for _,cs in rules['static']:
        S.add(z3.Not(z3.And(*[i*x+j*y+k*z+1000*l<=0 for i,j,k,l in cs])))
    M=P+[1000-y-z,1000-x-z,1000-x-y]
    ans={}
    for u,p in tests:
        if u not in ans:
            r=[z3.Real('r%d_%d'%(u,j)) for j in range(6)]
            S.add(sum(r)<=1000)
            for A,B in zip(M,r): S.add(B>=0,B<=A)
            for j in range(3):
                hit=r[3+j]+r[(j+1)%3]+r[(j+2)%3]
                S.add(z3.Or(hit<=a,hit>=b))
            if u==3:S.add(r[1]+r[2]==0,r[0]<=245,r[3]<=x-15)
            else:
                cnt=770
                for h in ([1,2,0,3],[0,2,1,4],[0,1,2,5])[u]:
                    f=M[h]-cnt
                    S.add(r[h]<=z3.If(f<=0,0,f))
                    cnt-=M[h]
            ans[u]=r
        r=ans[u]
        assert all(i&j for A,B in combinations(p,2) for i in A for j in B)
        C=p+[[i for i in range(1,32) if all(i&j for j in cls)] for cls in p]
        D=C+[[i for i in A if i%2==0] for A in C]
        mass=[m-t for m,t in zip(M,r)]+r
        fs=[m>0 for m,cls in zip(mass,D) if not cls]
        for w in R:
            def val(mask): return sum(v for j,v in enumerate(w,1) if mask & (1<<j))
            fs.append(sum(m*min(map(val,cls)) for m,cls in zip(mass,D) if cls)>770*sum(w))
        S.add(z3.Or(*fs))
    for d,u,v in permutations(P):
        S.push()
        S.add(lo<=d,d<=hi)
        if sid==1:S.add(u<=390,v<=840-d)
        else:S.add(2*u<=1230-d,2*v<=1230-d)
        assert S.check()==z3.unsat
        S.pop()
    print(lo,hi,'OK',flush=True)

```

## 4. Del hueco a una transversal

Si hubiera un triple pequeño de intersección común vacía, las clases dobles ocupan menos de $0.45k$. D las evita y los cuatro cuartos redondeados de D cuestan con la unión menos de $0.70k+1$ por petición. Son ocho filas exactamente, incluidas las tres primeras. Toda pareja debe tener un punto en la unión doble y el otro en D. La petición correspondiente al cuarto de este último evita ambos. Si una intersección pequeña alcanzara $0.04k$, la elección simétrica produciría dos más de medida a lo sumo $0.595$. Al estar excluido el extremo, ambas serían pequeñas. Las dos intersecciones grandes incidentes fuerzan otra mayor que $0.19$, necesariamente grande.

El conjunto de $\lfloor0.405k\rfloor+1$ puntos ampliado en B alcanza toda la clase de B y las demás clases ajenas a la de A. Si la intersección inicial es vacía no cabe tercera clase. Se deduce estrictamente más de $0.365k+6$ para la transversal mínima de la clase restante. Basta para evitar cada tercio redondeado de una fila e impedir un punto común en las cuatro. Para cortar las cuatro, una pareja necesita sus dos puntos en la unión V. Cada traza en V de una fila de la otra clase tiene tamaño menor que $0.16k$, de modo que la unión de las dos primeras cuesta menos de $0.32k$. Las tres trazas disjuntas son imposibles de cortar con dos puntos en V, incluso si alguna es vacía. Las siete últimas filas están cubiertas por la regla inicial de ampliación. La ganancia en el coeficiente respecto de $7/9$ es $7/900$ y el término aditivo desaparece en el límite superior.

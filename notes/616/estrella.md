# Núcleo con una estrella de excepciones

30 diciembre 2026 UTC. [Fuentes](frontera.md). El teorema 2 de López cubre un núcleo de $3t+1$ puntos con al menos $2t+1$ de ellos en cada arista, y más generalmente cualquier núcleo finito J con
$$
        3|E\cap J|\ge |J|+3t+2 \quad\text{para toda arista E}.       \tag{1}
$$
En el tamaño particular anterior podemos dejar una estrella de aristas sin ninguna cota de traza.

## 1. Teorema

Sea una familia r-uniforme con la condición local del 616 y $\tau>t\ge1$. Si existe un conjunto K con $3t+1$ puntos y un punto $x\in K$ tal que
$$
               x\notin E \implies |K\cap E|\ge2t+1 ,
$$
entonces $3r\ge16t$.

Suponer lo contrario. Por [cadena §1](cadena.md), escribimos $r=5t+k$ con $k\ge1$ y $3k<t$. Tomar los prefijos de cualquier lista de k puntos distintos de K que comience en x. En cada prefijo no vacío de talla i, dos aristas E,F que lo eviten cumplen
$$
             |E\cap F|\ge 4t+2-(3t+1-i)=t+i+1 .
$$
Esto es precisamente la cadena prohibida. Como el caso sin excepciones ya admite la construcción de Erdős, Hajnal y Tuza, el umbral es óptimo.

En la franja hipotética $r=5t+k$ con $1\le k<t/3$, la prueba admite cualquier $|K|\ge k$ si para toda pareja con $x\notin E\cup F$, manteniendo $x\in K$, se tiene
$$
           |K\cap E|+|K\cap F|+|(E\cap F)\setminus K|\ge |K|+t+1 .
$$
En efecto al restar $|K|-i$ se obtiene la misma cota. También basta que todas las excepciones estén cubiertas por h puntos de K si el mínimo inicial de intersección de dos aristas es al menos t+h. Se ponen esos h puntos primero en la lista, usando el mínimo inicial en los prefijos de talla menor que h. Si $h>k$ basta ese mínimo.

## 2. Una familia fuera de (1)

Para $t\ge2$ tomar $r=\lceil16t/3\rceil+2$, K de talla $3t+1$, cuatro puntos distintos $x,y,z,v$ en K y un punto w externo. Escribir $B=K\setminus\{y,z,v\}$. Fijar un t-subconjunto $U_0$ con y,z y otros $t-2$ puntos de B distintos de x.

* Para cada t-subconjunto U de K salvo $U_0$ tomar $K\setminus U$, y agregar w si $U\subseteq B$.
* Para cada subconjunto de B de tamaño $2t$ que contenga x, tomar dicho conjunto y agregar w.

Completar cada arista a r con puntos privados, distintos entre sí y de $K\cup\{w\}$. Las aristas del segundo tipo son las únicas excepcionales y hay $\binom{3t-3}{2t-1}$.

El número transversal es $t+1$. Sirven cualesquiera $t+1$ puntos de K que contengan x. Ante una propuesta de t puntos, si están en K se omiten con la arista ordinaria correspondiente salvo para $U_0$, que se evita usando la excepcional de traza $B\setminus U_0$. Si h de ellos son externos, $1\le h\le t$, consideremos todos los U que contienen los $t-h$ propuestos en K e incluyen al menos uno de los tres puntos fuera de B. Para $h=1$ hay al menos tres maneras, y para $h\ge2$ hay al menos $\binom{2t+h}{h-1}>h+1$ fijando primero un punto extra que garantice la condición. En ambos casos, al descontar la posible pérdida de $U_0$ quedan más de h maneras. Las aristas ordinarias correspondientes no llevan w y un punto externo toca a lo sumo una.

Tres aristas ordinarias se cortan en K. Tres excepcionales contienen x. Dos excepcionales se cortan en B en al menos $4t-(3t-2)=t+2$ puntos, así que las encuentra simultáneamente cualquier ordinaria. Una excepcional y dos ordinarias sólo pueden no tener punto común de K si las dos omisiones cubren exactamente los $2t$ puntos de B de la excepcional. Ambas omisiones quedan dentro de B y entonces w es común.

Para cuatro distintas de intersección vacía, a lo sumo tres tienen w. Hay a lo sumo $8t+7$ incidencias sobre $K\cup\{w\}$, y cada punto allí interviene a lo sumo tres veces. El exceso de las aristas es por tanto a lo sumo
$$
            \lfloor(16t+14)/3\rfloor=\lceil16t/3\rceil+4=r+2 .
$$
Para $l\ge5$ el exceso es a lo sumo $(l-1)(2t+2)\le(l-3)r+2$, comprobando en cinco y usando $r>2t+2$. Esto prueba la condición local.

Por último, ninguna subfamilia con transversal mayor que t puede satisfacer (1). Cualquier subfamilia así debe incluir la excepcional de traza $B\setminus U_0$, única arista que evita $U_0$. También requiere cada ordinaria cuya omisión U contenga exactamente uno de los tres puntos de $K\setminus B$. En efecto, ninguna excepcional evita ese U porque $|B\setminus U|=2t-1$, y la única ordinaria que lo evita es la indicada.

Promediar $3|E\cap J|-|J|$ sobre estas últimas ordinarias. Cada punto de $K\setminus B$ permanece con probabilidad $2/3$, y uno de B con probabilidad $1-(t-1)/(3t-2)>1/3$. Fuera de K la probabilidad es menor que $1/3$, pues hay más de tres aristas en el promedio y sólo tienen puntos privados fuera. Así el único máximo de la esperanza se da en $J=K$ y vale $3t+2$. Un J de (1) tendría que ser K, pero allí la excepcional obligatoria da sólo $3t-1$.

# Sucesos en dos partes de una partición equilibrada

31 diciembre UTC. Lema para [capa](capa.md). Sean T,U dos t-partes disjuntas uniformes de un universo de talla $3t$. Sean A,B dos familias en esa capa, de densidades p,q. Para ciertas constantes absolutas $C>0$ y $3/4<a<1$ se tiene
$$
             \Pr(T\in A,\ U\in B)\le C p^a q^{1/2}.          \tag{1}
$$
La estricta desigualdad $a>3/4$ importa en la aplicación. No se busca el par óptimo de exponentes.

## 1. Una posición

Para una ley R en los colores 1,2,3 escribir $R_i$ para su imagen binaria por el indicador del color i. Escribir $D(P\Vert Q)=\sum_jP(j)\log(P(j)/Q(j))$ con términos nulos omitidos. Para Q en un entorno de la uniforme, con constantes $a_0>3/4,b_0>1/2$ y toda R,
$$
           D(R\Vert Q)\ge a_0D(R_1\Vert Q_1)+b_0D(R_2\Vert Q_2).  \tag{2}
$$

Para Q uniforme y los coeficientes iniciales $3/4,1/2$ basta la desigualdad
$$
     \mathbb E_Q f(1_{1})g(1_{2})
       \le \|f\|_{4/3}\|g\|_2
$$
para f,g no negativas en los indicadores. En efecto con $f=(R_1/Q_1)^{3/4}$ y $g=(R_2/Q_2)^{1/2}$ las normas son uno. Bajo R tomar la esperanza del logaritmo de $fgQ/R$ y usar Jensen.

Por Cauchy basta acotar la norma dos de f promediada condicionando en el segundo indicador. Normalizar los valores de f a $1,z^3$ con $z\ge0$. Se pide
$$
 \frac{3+2z^3+z^6}{6}\le\left(\frac{2+z^4}3\right)^{3/2}.
$$
Al cuadrar, la diferencia $4(2+z^4)^3-3(3+2z^3+z^6)^2$ es $(z-1)^2$ por el polinomio con coeficientes ascendentes
$$
      5,10,15,-16,1,18,5,-8,3,2,1.
$$
Este último es positivo pues $12z^2+6z^5\ge18z^3$ y $5z^6+z^8+2z^9\ge8z^7$. El extremo con valor inicial cero se comprueba por los coeficientes líderes. Para funciones de norma uno la igualdad sólo es posible con ambas constantes, pues tras fijar f constante se precisa igualdad de Cauchy para g. En consecuencia la desigualdad de entropías es estricta para toda R distinta de Q.

En la diagonal, para el incremento $(x,y,-x-y)$ de R en torno a Q uniforme, el término de segundo orden del lado izquierdo de (2) menos los términos derechos con sus coeficientes iniciales es
$$
    3(x^2+xy+y^2)-\tfrac94(3x^2/4+y^2/2).
$$
Es definido positivo, con coeficientes diagonales $21/16,15/8$ y determinante $27/128$. Así por continuidad de las segundas derivadas se conserva el signo cerca de la diagonal para Q cercano y coeficientes algo mayores. Fuera de ese entorno se usa compacidad y la desigualdad estricta para Q uniforme. Queda (2).

## 2. Revelar los colores en orden

Sea Q la ley uniforme de las palabras con t apariciones de cada uno de los tres colores. Tomar R igual a Q condicionada por el suceso de (1), de probabilidad positiva, con T las posiciones de color 1 y U las de color 2. Escribir $D=D(R\Vert Q)$, el logaritmo de la inversa de esa probabilidad. Los dos costes marginales $D_i$ de los vectores indicadores son al menos $\log(1/p)$ y $\log(1/q)$ respectivamente, pues p,q son las probabilidades de los conjuntos que ahora los soportan.

Abrir las posiciones una a una. Con m posiciones por leer, la ley condicional $Q'$ del color siguiente es el vector de proporciones restantes. Para las probabilidades binarias de cada indicador bajo Q es igual de preciso conocer todo el prefijo que sólo el prefijo de ese indicador. Escribir $R'$ para la ley condicional al prefijo completo bajo R. La regla de la cadena da D como suma de las esperanzas bajo R de $D(R'\Vert Q')$, factorizando las probabilidades. La suma correspondiente para los indicadores usando también los prefijos completos es **al menos** $D_i$, por convexidad en la primera ley al promediar sobre el dato olvidado.

Aplicar (2) en los pasos con $m>m_0=\min(3t,\lceil K(D+1)\rceil)$, para K constante grande. El gasto al omitir los pasos de ese tramo con $Q'$ fuera del entorno es acotado absolutamente. En efecto cada coste binario es a lo sumo $\log m$ por soporte y cuantización, y la probabilidad de tal excepción bajo R es a lo sumo $6\exp(D-cm)$ por Hoeffding sin reemplazo aplicado a las m posiciones finales bajo Q. Tomar $K>2/c$.

Al llegar al sufijo final de talla $m_0$, tratarlo como **un paso conjunto** en las reglas de la cadena. Fijado un prefijo, la ley condicional de Q es uniforme con recuentos dados en el sufijo. También aquí su proyección binaria sólo depende del prefijo binario correspondiente. Si las proporciones $Q'$ del sufijo están fuera del entorno, los costes binarios completos son a lo sumo $m_0\log 2$ y su gasto esperado es acotado por la misma estimación. Si $m_0=3t$ no hay excepción.

En los demás casos comparar esta ley condicional con el producto de $m_0$ copias de $Q'$. El coste conjunto respecto al producto excede el original en $O(\log(m_0+1))$, pues la probabilidad de los recuentos prescritos bajo el producto es al menos una potencia inversa de $m_0+1$ por Stirling. Los dos costes binarios respecto de sus productos son por lo menos los originales por el mismo condicionamiento. Frente al producto rige (2) en todo el sufijo, aplicando la regla de la cadena y convexidad de nuevo, porque sus probabilidades de referencia son siempre $Q'$. En suma
$$
               D\ge a_0D_1+b_0D_2-O(\log(D+2)).
$$
La pérdida es a lo sumo $\epsilon D+O_\epsilon(1)$. Tomar $\epsilon$ lo bastante pequeño para conservar ambos exponentes estrictamente por encima de sus valores iniciales después de dividir por $1+\epsilon$. Esto prueba (1).

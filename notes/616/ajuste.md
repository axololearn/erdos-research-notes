# El recorte de un soporte grande

30 de diciembre UTC. Usamos el [equilibrio](equilibrio.md) y los resultados de [Osorio Oviedo](https://github.com/osvo/erdos-616-adaptive-exclusions/blob/790892853f6f9a91509de9512ac6f86b430af9a3/improve616.tex), en adelante O. Todas las letras de esta nota siguen su sección *Completing a split by adaptive exclusions*.

## 1. Coste menor

El lema de compleción de O vale para los soportes de (5) de equilibrio con
$$
                  C=j+4a+24\Delta+7s,\qquad t\ge2700u .
$$
Damos los ajustes en su demostración. La cota (moment) original sigue válida en todas las listas de parámetros $x\le2\Delta$, pues $N\ge(t-3u)/(s+x)\ge1348$ y $(3t+2s)/(t-3u)<3.02$. También $6(t+1)-75\Delta>r$ en Comparison of targets y choices de O.

Usar las mismas dos respuestas H y H' y la misma fila A que en la tabla (choices) de O. Para el soporte sin recorte, $R^*=R$, el primer caso de (recover) es
$$
          t-\mathbb E|M\cap L_0|\le2a+5.02s+15.03\Delta
$$
y vale también con N en vez de M. Se puede usar tal cual. Se pierden además $2a+s+3\Delta+\max(\alpha,\beta)$ para la parte correspondiente de R y $j+2\Delta$ al pasar por (passL) y (passR). Se obtiene pérdida media a lo sumo $j+4a+6.02s+22.03\Delta$ para cada propuesta.

## 2. Reponer los puntos recortados al contar

Si $R^*\ne R$ escribir $R^*=R+W$, $a=0$, $|W|\le\Delta$. Las respuestas H y H' evitan respectivamente las dos mitades complementarias de R. Sean
$$
     |R\cap H|=t-l,\quad |R\cap H'|=t-l',
       \qquad 0\le l,l'\le\Delta .
$$
Si $\alpha>\Delta$ se tiene $|H\cap W|>l$. Si no, H cortaría $R^*$ en a lo sumo t puntos. La desigualdad (tri) en A aplicada a las dos filas originales y H daría
$$
        2t+|W|+(m+\alpha)-|H\cap R^*|
               \le2t+s+\Delta,
$$
imposible. Análogamente $\beta>\Delta$ fuerza $|H'\cap W|>l'$.

Para cualquiera de los elementos M de lista sobre A,H, se tiene
$$
              |M\cap R^*|\ge t+|W|-\Delta
$$
por (hit) de O. De esos puntos a lo sumo $s+\alpha$ están en H. A lo sumo $l+l'+|W|-|W\cap H|$ no están en H ni en $R\cap H'$. Por ello
$$
     |M\cap R\cap H'|\ge t-\Delta-s-\alpha-l-l'+|W\cap H|
                         \ge t-s-4\Delta.
$$
Para la última cota separar $\alpha\le\Delta$ y el caso anterior, con $\alpha\le2\Delta$. Se obtiene lo mismo para $N\cap R\cap H$ por simetría.

## 3. Recuperar la parte común

Supongamos aún $R^*\ne R$. Escribamos $\lambda_M,\lambda_N$ para los costes de las entradas en (sizes) de O. Repetir la prueba de (recover), descontando ahora $\lambda_M+\lambda_N$ del coste $2(c+\Delta-\gamma)$ de los cruces en $A\cap(H\cup H')$ y los privados de H y H'. En efecto se resta
$$
           |M\cap(A\cup H)|=2t+s-\alpha+\lambda_M
$$
en las coincidencias privadas de H', y análogamente con N en las de H.

En la parte privada de A usar $|M\cap A|\le m+\lambda_M$ y contar en $R^*$ como en §2. El coste de las coincidencias allí es a lo sumo
$$
     s+\lambda_M+\Delta+l+l'-|W\cap(H\cup H')| .
$$
Los términos en $\lambda$ se cancelan o favorecen. Lo que queda es a lo sumo $s+2\Delta$ si alguno de $\alpha,\beta$ supera $\Delta$, y a lo sumo $s+3\Delta$ en otro caso. En el exterior de $U'=A\cup H\cup H'$ se paga como en O la media de $v(\alpha),v(\beta)$, a lo sumo $3.02s+9.04\Delta$ o $3.02s+5.02\Delta$ respectivamente.

En (passL) sustituir la pérdida $\Delta$ por $(s+\gamma-c)_+$ porque $|L_0|=t+s+\gamma-c$. En (passR) no hace falta pérdida $\Delta$ para ninguna de las dos propuestas, pues $R\cap H'\subseteq T$. Las partes de j siguen sumando j. Usando $c\le s+3\Delta$ se tiene
$$
 2(c+\Delta-\gamma)+(s+\gamma-c)_+\le2s+8\Delta.
$$
Dado que $|M\cap N|\ge t+s$, el déficit medio en $L_0$ para cualquiera de los dos, más esa pérdida positiva de (passL), es a lo sumo
$$
             2s+8\Delta+s+2\Delta+3.02s+9.04\Delta-s
               =5.02s+19.04\Delta
$$
y el caso con $\alpha,\beta\le\Delta$ cuesta aún menos. Añadir $s+4\Delta$ del §2 y j. Concluimos **en los dos tipos de soporte** que la pérdida media para cada propuesta de O es a lo sumo
$$
                        j+4a+6.02s+23.04\Delta .
$$

## 4. Elegir los pares definitivos

Si hay menos de ocho entradas grandes en una propuesta, retirar a lo sumo siete. Como $C_i\le150\Delta+171s\le171u$ por (5) al descontar los términos constantes de las otras dos direcciones, se cumple $7\cdot171/1348<.96$. Dividir la pérdida media por la proporción retenida no supera por tanto C.

Si hay al menos ocho, repetir el argumento final de O con $B_0$. Las entradas grandes de la primera propuesta contienen en H' y fuera de $B_0$ a lo sumo
$$
      w'-s+\alpha=c-s+\Delta-\beta-\gamma\le2\Delta
$$
puntos, y análogamente para la segunda. Para el soporte sin recorte basta $c\le s+\Delta$. Para el recortado usar $c\le s+\beta+l'$ por $H\cap H'\cap R=\varnothing$, y simétricamente $c\le s+\alpha+l$. Así cada entrada grande pierde a lo sumo $s+3\Delta$ puntos de $B_0$. Se conserva la estimación de O de $j+a+6\Delta$ para la parte del blanco fuera de $B_0$. Eligiendo dos entradas grandes como en O resulta un soporte de coste a lo sumo
$$
            j+a+6\Delta+2(s+3\Delta)+10\Delta\le C .
$$
No cambia ninguna elección previa a las propuestas, en particular la condición adicional sobre H si $P\subseteq R$.

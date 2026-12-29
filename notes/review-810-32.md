# Controles alternativos de los prefijos en grado 32

29 de diciembre de 2026 UTC. Revisé el paso a 32 de [ciclos](810/ciclos.md) y la compilación de [blocks.cpp](../experiments/810/blocks.cpp) con `-DPREFIX_CHECK`. Sin objeción. El [dictamen 31](review-810-31.md), de otro revisor, ya cubre el razonamiento de las listas y las dos podas. Registro por separado las comprobaciones adicionales.

Al llegar a una fila ordinaria completa los valores de sus columnas en los ciclos posteriores ya están materializados. Por tanto la prueba de extensibilidad puede comparar columnas futuras en dos de las filas del prefijo completado. El color normalizado Q tiene columna uno en la fila cero, y los tres índices adicionales que se comprueban son distintos de cero y uno. En las demás filas han de excluirse la identidad y la posición de Q con la vuelta modular en su ciclo. El cierre con signo negativo de un ciclo par no altera la columna que se debe excluir.

## Variar los filtros sin tocar el programa original

* La versión original reproduce [blocks32.txt](../experiments/810/blocks32.txt) por comparación íntegra. Con `-Wall -Wextra` observé sólo una variable local no utilizada, `seg`, que no interviene en las decisiones. Como control positivo, en grado 16 se obtienen dos soluciones con longitudes $6,6,2,2$ y ocho con $4,4,4,4$ entre las matrices que pasan los filtros.
* Al eliminar en una copia únicamente la línea `if(redundant(i,j,opt.bits))continue;`, la exploración en 32 sigue agotando las seis listas sin solución. Sólo llegan al final los ocho ciclos de cuatro, con 48 matrices en vez de dos, todas con cinco permutaciones adicionales. Por tanto la pérdida de la poda de orden no cambia el dictamen.
* En otra copia conservé la poda de orden y cambié la inclusión de [prefix.hpp](../experiments/810/prefix.hpp) por la implementación de abajo. Ésta no usa máscaras para los dominios de columnas ni para la propagación de compatibilidad. Recorre las columnas individualmente, recomputa las listas desde las filas seleccionadas y compara los cuatro signos numéricos. El registro íntegro de 32 es idéntico al original. El generador de matrices y la prueba terminal son los mismos. La independencia de esta variante concierne sólo al filtro de prefijos.

Para reproducir cada cambio se puede escribir una copia temporal de blocks.cpp sustituyendo la línea indicada y compilar desde la raíz con `c++ -std=c++17 -O3 -DPREFIX_CHECK -Iexperiments/810` seguido de la copia y el nombre de salida deseado. Ejecutar con argumento 32.

~~~cpp
static bool extendSign(const int known, vector<int> &selected, int *column, const vector<int> &skip){
  if ((int)selected.size()==known) return true;
  vector<int> best(n+1); int bestRow=-1;
  for (int r=1;r<known;r++){
      if (column[r]>=0) continue;
      vector<int> trial;
      for(int y=0;y<n;y++){
          if(y==r || y==skip[r]) continue;
          bool ok=true;
          for(int i:selected){
               int j=column[i];
               if(j==y || signH(i,j)*signH(r,j)==signH(i,y)*signH(r,y)){ ok=false;break; }
          }
          if(ok)trial.push_back(y);
      }
      if(trial.empty())return false;
      if(trial.size()<best.size()){best=trial;bestRow=r;if(best.size()==1)break;}
  }
  selected.push_back(bestRow);
  for(int y:best){
       column[bestRow]=y;
       if(extendSign(known,selected,column,skip))return true;
  }
  selected.pop_back();column[bestRow]=-1;return false;
}
bool possible(int depth){
   int known=pos[depth];
   if(known<11) return true;
   vector<int> skip;
   for(int i=0;i<depth;i++){
      int z=skip.size();
      for(int x=1;x<len[i];x++)skip.push_back(z+x);
      skip.push_back(z);
   }
   for(int y:{2,len[0],n-1}){
       int column[N];fill(column,column+N,-1);column[0]=y;
       vector<int> selected{0};
       if(!extendSign(known,selected,column,skip))return false;
   }
   return true;
}
bool redundant(int i,int j,int b){
    if(j<=i+1||len[j-1]!=len[j]||b>=chosen[i][j-1])return false;
    for(int t=0;t<i;t++)if(chosen[t][j-1]!=chosen[t][j])return false;
    return true;
}


~~~

# Práctica 6: *Árboles Binarios*

---
## Objetivo

---
## Tiempo requerido

El tiempo requerido para realizar esta práctica fue de aproximadamente _ horas

---
## Árboles binarios

### Árbol propio 1.

AB 5 (AB 6 (AB 4 Vacio Vacio) (AB 8 Vacio Vacio)) (AB 2 (AB 1 Vacio Vacio) (AB 3 Vacio Vacio))  

``` mermaid
%%{init: {'flowchart': {'curve': 'linear'}}}%%
graph TB
A((5))-->B((6))
A-->C((2));
B-->E((4))
B-->F((8))
C-->H((1))
C-->I((3))
```

### Árbol propio 2

AB 8 (AB 4 (AB 2 Vacio Vacio) Vacio) (AB 12 (AB 10 (AB 9 Vacio Vacio) Vacio) (AB 14 Vacio Vacio))

``` mermaid
%%{init: {'flowchart': {'curve': 'linear'}}}%%
graph TB
A((8))-->B((4))
A-->C((12));
B-->E((2))
B-->F((Vacio))
C-->H((10))
C-->I((14))
H-->J((9))
H-->k((Vacio))
```

### Árbol 1

AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio))

``` mermaid
%%{init: {'flowchart': {'curve': 'linear'}}}%%
graph TB
A((4))-->B((Vacio))
A-->C((3));
C-->H((Vacio))
C-->I((5))
```

### Árbol 2

AB 3 (AB 7 (AB 12 Vacio Vacio) Vacio) (AB 6 (AB 11 Vacio Vacio) (AB 10 Vacio Vacio))

``` mermaid
%%{init: {'flowchart': {'curve': 'linear'}}}%%
graph TB
A((3))-->B((7))
A-->C((6));
B-->E((12))
B-->F((Vacio))
C-->H((11))
C-->I((10))
```

### Árbol 3

AB 8 (AB 6 (AB 1 Vacio (AB 4 (AB 2 Vacio Vacio) Vacio)) (AB 7 Vacio Vacio)) (AB 15 Vacio Vacio)

``` mermaid
%%{init: {'flowchart': {'curve': 'linear'}}}%%
graph TB
A((8))-->B((6))
A-->C((15));
B-->E((1))
B-->F((7))
E-->J((Vacio))
E-->K((4))
K-->M((2))
K-->N((Vacio))
```

---
## Funciones 

---
## Uso del archivo en GHCi 

---
## Comentarios 


# Práctica 5: *Listas por Recursión*

---
## Objetivo

El objetivo de esta práctica es practicar la recursión en Haskell con la implementación de diferentes funciones que permitan trabajar con listas en su mayoria. Además, conocer el concepto de recursión de cola (tail recursion) y su relación con las funciones de orden superior foldr y foldl. Finalmente, usando pruebas unitarias con HUnit, se quiere comprobar el correcto funcionamiento de las funciones que se implementarán.

---
## Tiempo requerido

El tiempo requerido para realizar esta práctica fue de aproximadamente 2 horas

---
## Preguntas

### ¿Qué es la Recursión de cola (tail recursion)?

La recursión de cola es un tipo de recursión en la que la llamada recursiva es la última operación que realiza una función antes de terminar, es decir que, después de hacer esa llamada, no quedan operaciones por ejecutar.

Una de sus principales ventajas es que optimiza el uso de memoria, ya que algunos compiladores pueden reutilizar el espacio de ejecución de la función en lugar de generar un nuevo marco de llamada en cada repetición. 

### ¿Cuál es la relación entre las funciones de orden superior foldr y foldl con este tipo de recursión?

Las funciones ```foldr``` y ```foldl``` son funciones de orden superior que recorren una lista y combinan sus elementos para obtener un resultado, aplicando una función sobre cada elemento y un valor acumulado.

La principal diferencia entre estas funciones es la dirección en la que recorren las listas:
- ```foldl``` -> fold left (plegado a la izquierda): Trabaja de izquierda a derecha.
- ```foldr``` -> fold right (plegado a la derecha): Trabaja de derecha a izquierda.

Estas funciones estan relacionadas con la recursión de cola de la siguiente manera:
- ```foldl```: Tiene una estructura que permite realizar llamadas recursivas de cola, ya que continúa procesando los elementos actualizando un acumulador en cada paso y no necesita realizar operaciones adicionales después de la llamada recursiva. 
- ```foldr```: Generalmente necesita esperar a que termine la recursión para completar las operaciones pendientes, por lo que no es recursiva de cola.

---

## Funciones 

En el archivo ***Practica5.hs*** se implementaron las siguientes funciones:

- hollerBack: Convierte una cadena de minúsculas a mayúsculas
- decimalBinario: Recibe un entero en decimal y regresa una lista de enteros en notación binaria
- replica: Genera una lista con n apariciones de un número x
- recuperaElemento: Devuelve el elemento de una lista que esta en la posición indicada
- rota: Mueve el primer elemento de una lista al final n veces
- extranio: Devuelve una lista con la secuencia de Collatz hasta llegar a 1.
- extranio2: Realiza lo mismo que extranio, pero con funciones propias.

En el modulo ***Auxiliar.hs*** se implementaron las siguientes funciones:

- esPar: Determina si un número es par.
- sucesor: Devuelve el número siguiente.
- predecesor: Devuelve el número anterior.
- suma: Suma dos enteros positivos.
- multiplicacion: Multiplica dos enteros positivos.
- division: Divide dos enteros positivos.
- longitud: Devuelve la longitud de una lista.

Todas las funciones estan comentadas dentro del mismo archivo

---
## Uso del archivo en GHCi 

Para usar las funciones se debe de abrir GHCi desde la terminal, usando:

```
ghci
```

y cargar el archivo:

```
:l Practica5.hs
```

Después se pueden ejecutar las funciones desde el prompt de GHCi, por ejemplo:

```
ghci> hollerBack "comida"
"COMIDA"

ghci> rota [1,1,3,4,8] 6
[1,3,4,8,1]

ghci> extranio2 6
[6,3,10,5,16,8,4,2,1]
```
---
## Comentarios 

Se implementaron funciones auxiliares en el módulo Auxiliar.hs para definir operaciones aritméticas por recursión y asi evitar el uso de div, +, * y even. Estas funciones se usaron en la implementación de ***extranio2*** para cumplir con el punto extra de la práctica. Además se implemento la función ***longitud***, usada para que ***rota*** pueda hacer rotaciones negativas.

También se utilizó HUnit para hacer pruebas unitarias y comprobar el funcionamiento de las funciones implementadas:

![PU](HUnit.png)
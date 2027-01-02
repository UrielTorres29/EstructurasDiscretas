module Practica6 where
import Auxiliar

-- Tipo de dato Recorrido
data Recorrido = InOrden | PreOrden | PostOrden deriving (Eq, Show)

{-
    Función: nVacios 
    Descripción: Devuelve el total de nodos vacíos en un árbol
    Uso: nVacios (AB 5 (AB 6 (AB 4 Vacio Vacio) (AB 8 Vacio Vacio)) (AB 2 (AB 1 Vacio Vacio) (AB 3 Vacio Vacio))) = 8  
-}

nVacios :: Arbol a -> Int
nVacios Vacio = 1
nVacios (AB r t1 t2) = nVacios t1 + nVacios t2

{-
    Función: refleja 
    Descripción: Convierte los subárboles izquierdos en subárboles derechos y viceversa
    Uso: refleja (AB 1 (AB 2 Vacio Vacio) (AB 3 Vacio Vacio)) = AB 1 (AB 3 Vacio Vacio) (AB 2 Vacio Vacio) 
-}

refleja :: Arbol a -> Arbol a
refleja Vacio = Vacio
refleja (AB r t1 t2) = AB r (refleja t2) (refleja t1)

{-
    Función: minimo 
    Descripción: Devuelve el elemento minimo de un árbol
    Uso: minimo (AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio))) = 3
-}

minimo :: Ord a => Arbol a -> a
minimo Vacio = error "El arbol esta vacio"
minimo (AB r Vacio Vacio) = r
minimo (AB r Vacio t2) = menor r (minimo t2)
minimo (AB r t1 Vacio) = menor r (minimo t1)
minimo (AB r t1 t2) = menor r (menor (minimo t1) (minimo t2))

{-
    Función: recorrido 
    Descripción: Devuelve una lista con los elementos de un árbol de acuerdo con alguno de los tres recorridos: InOrden / PreOrden / PostOrden
    Uso: recorrido AB 3 (AB 7 (AB 12 Vacio Vacio) Vacio) (AB 6 (AB 11 Vacio Vacio) (AB 10 Vacio Vacio)) InOrden = [12,7,3,11,6,10]
    Uso2: recorrido AB 3 (AB 7 (AB 12 Vacio Vacio) Vacio) (AB 6 (AB 11 Vacio Vacio) (AB 10 Vacio Vacio)) PreOrden = [3,7,12,6,11,10]
    Uso3: recorrido AB 3 (AB 7 (AB 12 Vacio Vacio) Vacio) (AB 6 (AB 11 Vacio Vacio) (AB 10 Vacio Vacio)) PostOrden = [12,7,11,10,6,3]
-}

recorrido :: Arbol a -> Recorrido -> [a]
recorrido Vacio _ = []
recorrido (AB r t1 t2) InOrden = recorrido t1 InOrden ++ [r] ++ recorrido t2 InOrden
recorrido (AB r t1 t2) PreOrden = [r] ++ recorrido t1 PreOrden ++ recorrido t2 PreOrden
recorrido (AB r t1 t2) PostOrden = recorrido t1 PostOrden ++ recorrido t2 PostOrden ++ [r]

{-
    Función: esBalanceado
    Descripción: Verifica si un árbol está balanceado
    Uso: esBalanceado (AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio))) = False
    Uso2: esBalanceado (AB 5 (AB 6 (AB 4 Vacio Vacio) (AB 8 Vacio Vacio)) (AB 2 (AB 1 Vacio Vacio) (AB 3 Vacio Vacio))) = True
-}

esBalanceado :: Arbol a -> Bool
esBalanceado Vacio = True
esBalanceado (AB r t1 t2)
    | diferencia > 1 = False
    | otherwise = esBalanceado t1 && esBalanceado t2
    where diferencia = valorAbsoluto (alturaAb t1 - alturaAb t2)

{-
    Función: listaArbol
    Descripción: Recibe una lista de elementos y regresa un árbol binario de búsqueda
    Uso: listaArbol [10,5,8,9,11] = AB 10 (AB 5 Vacio (AB 8 Vacio (AB 9 Vacio Vacio))) (AB 11 Vacio Vacio)
-}

listaArbol :: Ord a => [a] -> Arbol a
listaArbol [] = Vacio
listaArbol (x:xs) = construir (x:xs) Vacio
module Auxiliar (Arbol(..), menor, alturaAb, valorAbsoluto, inserta, construir) where 

data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Ord, Show)

{-
    Función: menor 
    Descripción: Compara dos elementos y devuelve el menor
    Uso: menor 35 10 = 10
-}

menor :: Ord a => a -> a -> a
menor x y
    | x <= y = x
    | otherwise = y

{- 
    Función: alturaAb
    Descripción: Recibe un arbol binario ab y devuelve su altura.
    Uso: alturaAb (AB 7 (AB 1 Vacio Vacio ) (AB 8 Vacio Vacio)) = 2 
-}

alturaAb :: Arbol a -> Int
alturaAb  Vacio = 0
alturaAb (AB r Vacio Vacio) = 1
alturaAb (AB r t1 t2) 
    | alturaAb t1 > alturaAb t2 = 1 + alturaAb t1
    | otherwise = 1 + alturaAb t2

{- 
    Función: valorAbsoluto
    Descripción: Devuelve el valor absoluto de un número
    Uso: valorAbsoluto 1 = 1
    Uso2: valorAbsoluto (-1) = 1
-}

valorAbsoluto :: (Num a, Ord a) => a -> a
valorAbsoluto x
    | x < 0 = -x
    | otherwise = x

{- 
    Función: inserta
    Descripción: Inserta un elemento a un arbol binario de busqueda
    Uso: inserta 1 (AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio))) = AB 4 (AB 1 Vacio Vacio) (AB 3 Vacio (AB 5 Vacio Vacio))
-}

inserta :: Ord a => a -> Arbol a -> Arbol a
inserta n Vacio = AB n Vacio Vacio
inserta n (AB r t1 t2)
    | n == r = AB r t1 t2
    | n < r  = AB r (inserta n t1) t2
    | n > r  = AB r t1 (inserta n t2)

{- 
    Función: construir
    Descripción: Recorre una lista de izquierda a derecha e inserta cada elemento en el arbol
    Uso: construir [9,3,6] (AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio))) = AB 4 (AB 3 Vacio Vacio) (AB 3 Vacio (AB 5 Vacio (AB 9 (AB 6 Vacio Vacio) Vacio)))
-}

construir :: Ord a => [a] -> Arbol a -> Arbol a
construir [] (AB r t1 t2) = (AB r t1 t2)
construir (x:xs) Vacio = construir xs (inserta x Vacio)
construir (x:xs) (AB r t1 t2) = construir xs (inserta x (AB r t1 t2))
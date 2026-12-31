module Auxiliar (menor) where 

{-
    Función: menor 
    Descripción: Compara dos elementos y devuelve el menor
    Uso: menor 35 10 = 10
-}

menor :: Ord a => a -> a -> a
menor x y
    | x <= y = x
    | otherwise = y
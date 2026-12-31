module Auxiliar where

{-
    Función: esPar 
    Descripción: Determina si un número es par
    Uso: esPar 7 = False
-}

esPar :: Int -> Bool
esPar 0 = True
esPar 1 = False
esPar n
    | n < 0 = esPar (n * (-1))
    | otherwise = esPar (n-2)

{-
    Función: suma 
    Descripción: Suma dos enteros positivos
    Uso: suma 5 8 = 13
-}

suma :: Int -> Int -> Int
suma 0 y = y
suma x y = suma (pred x) (succ y)

{-
    Función: multiplicacion
    Descripción: Multiplica dos enteros positivos
    Uso: multiplicacion 5 8 = 40
-}

multiplicacion :: Int -> Int -> Int
multiplicacion 0 y = 0
multiplicacion x y = suma y (multiplicacion (pred x) y)

{-
    Función: division
    Descripción: Divide dos enteros positivos
    Uso: division 4 2 = 2
-}

division :: Int -> Int -> Int
division x y 
    | y == 0 = error "No existe la división entre 0"
    | x < y = 0
    | otherwise = succ (division (x-y) y)
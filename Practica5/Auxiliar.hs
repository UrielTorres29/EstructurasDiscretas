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
    Función: sucesor 
    Descripción: Devuelve el número siguiente
    Uso: sucesor 6 = 7
-}

sucesor :: Int -> Int
sucesor x = x - (-1)

{-
    Función: predecesor 
    Descripción: Devuelve el número anterior
    Uso: predecesor 6 = 5
-}

predecesor :: Int -> Int
predecesor x = x - 1

{-
    Función: suma 
    Descripción: Suma dos enteros positivos
    Uso: suma 5 8 = 13
-}

suma :: Int -> Int -> Int
suma 0 y = y
suma x y = suma (predecesor x) (sucesor y)

{-
    Función: multiplicacion
    Descripción: Multiplica dos enteros positivos
    Uso: multiplicacion 5 8 = 40
-}

multiplicacion :: Int -> Int -> Int
multiplicacion 0 y = 0
multiplicacion x y = suma y (multiplicacion (predecesor x) y)

{-
    Función: division
    Descripción: Divide dos enteros positivos
    Uso: division 4 2 = 2
-}

division :: Int -> Int -> Int
division x y 
    | y == 0 = error "No existe la división entre 0"
    | x < y = 0
    | otherwise = sucesor (division (x-y) y)

{-
    Función: longitud
    Descripción: Devuelve la longitud de una lista
    Uso: longitud [1,5,5,2,2,6,5] = 7
-}

longitud :: [a] -> Int
longitud [] = 0
longitud (x:xs) = 1 + longitud xs
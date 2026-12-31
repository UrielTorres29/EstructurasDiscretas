import Data.Char (toUpper)
import Auxiliar (esPar, suma, multiplicacion, division)

{-
    Función: hollerBack
    Descripción: Convierte una cadena de minúsculas a mayúsculas
    Uso: hollerBack "computacion" = "COMPUTACION"
-}

hollerBack :: String -> String
hollerBack [] = []
hollerBack (x:xs) = toUpper x : hollerBack xs

{-
    Función: decimalBinario
    Descripción: Recibe un entero en decimal y regresa una lista de enteros en notación binaria
    Uso: decimalBinario 26 = [1,1,0,1,0]
-}

decimalBinario :: Int -> [Int]
decimalBinario 0 = [0]
decimalBinario 1 = [1]
decimalBinario x = decimalBinario (div x 2) ++ [mod x 2]

{-
    Función: replica
    Descripción: Genera una lista con n apariciones de un número x
    Uso: replica 7 6 = [7,7,7,7,7,7]
-}

replica :: Int -> Int -> [Int]
replica _ 0 = []
replica x n = x : replica x (n-1)

{-
    Función: recuperaElemento
    Descripción: Devuelve el elemento de una lista que esta en la posición indicada
    Uso: recuperaElemento [1,5,2,6,5] 3 = 6
    Uso_2: recuperaElemento "aghjy" 3 = 'j'    -- Para haskell, una cadena es una lista de caracteres
-}

recuperaElemento :: [a] -> Int -> a 
recuperaElemento [] _ = error "Indice fuera de rango"
recuperaElemento _ n 
    | n < 0 = error "Indice fuera de rango"
recuperaElemento (x:xs) 0 = x 
recuperaElemento (x:xs) n = recuperaElemento xs (n-1)

{-
    Función: rota
    Descripción: Mueve el primer elemento de una lista al final n veces
    Uso: rota [1,2,5,6,5,4] 7 = [2,5,6,5,4,1]
    Uso_2: rota "afhuy" 3 = "uyafh"
-}

rota :: [a] -> Int -> [a]
rota (x:xs) n
    | n <= 0 = x:xs       -- Si el número es negativo, se toma como cero rotaciones
rota [] _ = []
rota (x:xs) n = rota (xs ++ [x]) (n-1)

{-
    Función: extranio -- conjetura de Collatz
    Descripción: Devuelve una lista con la secuencia de Collatz hasta llegar a 1.
    Uso: extranio 7 = [7,22,11,34,17,52,26,13,40,20,10,5,16,8,4,2,1]
-}

extranio :: Int -> [Int]
extranio 1 = [1]
extranio n 
    | n < 0 = error "Número no valido"
    | even n = n : extranio (div n 2)
    | otherwise = n : extranio (n * 3 + 1)

-- Punto Extra

{-
    Función: extranio2 
    Descripción: Devuelve una lista con la secuencia de Collatz hasta llegar a 1.
    Uso: extranio2 5 = [5,16,8,4,2,1]
-}

extranio2 :: Int -> [Int]
extranio2 1 = [1]
extranio2 n 
    | n < 0 = error "Número no valido"
    | esPar n == True = n : extranio (division n 2)
    | otherwise = n : extranio (suma (multiplicacion n 3) 1)
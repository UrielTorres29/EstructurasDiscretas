import Data.Char (toUpper)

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
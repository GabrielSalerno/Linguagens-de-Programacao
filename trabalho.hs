import qualified Data.Map as Map
import Data.List as List

removeSeparaveis :: String -> String -> String
removeSeparaveis codigo sep = [if c `elem` sep || c `elem` " \n" then ' ' else c | c <- codigo]

criaMapa :: [String] -> [String] -> Map.Map String Int
criaMapa lista res = Map.fromListWith (+) [(palavra,if palavra `elem` res then 2 else 1)| palavra <- lista]

comparaFrequencia :: Map.Map String Int -> Map.Map String Int -> Float
comparaFrequencia mapaC1 mapaC2 = 
    let mapaIntersecao = Map.intersectionWith regra10 mapaC1 mapaC2    
    in 
        sum (Map.elems mapaIntersecao)

regra10 :: Int -> Int -> Float
regra10 f1 f2 = 
    let f1Float = fromIntegral f1 :: Float
        f2Float = fromIntegral f2 :: Float
        base = max f1Float f2Float 
        diferenca = abs (f1Float - f2Float)
    in if (diferenca / base) <= 0.10 
       then f1Float 
       else 0.0

ordenaFrequencias :: Map.Map String Int -> [(String, Int)]
ordenaFrequencias mapaC1 = 
    let listaTuplas = Map.toList mapaC1
    in List.sortBy comparaTuplas listaTuplas

comparaTuplas :: (String, Int) -> (String, Int) -> Ordering
comparaTuplas (p1, f1) (p2, f2) =
    case compare f2 f1 of
        EQ -> compare p1 p2
        outraOrdem -> outraOrdem

imprimeLista :: (String, Int) -> IO ()
imprimeLista tupla = putStrLn (fst tupla ++ ": " ++ show (snd tupla))

main :: IO()
main = do
    putStrLn "Digite o nome do primeiro arquivo de código:"
    arqC1 <- getLine
    
    putStrLn "Digite o nome do segundo arquivo de código:"
    arqC2 <- getLine

    putStrLn "Digite o nome do arquivo de separadores:"
    arqSep <- getLine
    
    putStrLn "Digite o nome do arquivo de palavras reservadas:"
    arqRes <- getLine

    c1 <- readFile arqC1
    c2 <- readFile arqC2
    sep <- readFile arqSep
    res <- readFile arqRes

    let c1Sep = removeSeparaveis c1 sep
    let c2Sep = removeSeparaveis c2 sep

    let lsC1 = words c1Sep
    let lsC2 = words c2Sep
    let lsRes = words res

    let mapaC1 = criaMapa lsC1 lsRes
    let mapaC2 = criaMapa lsC2 lsRes

    let m = comparaFrequencia mapaC1 mapaC2
    let totalf1 = sum (Map.elems mapaC1)
    let indiceFinal = m/fromIntegral totalf1 :: Float

    let listaOrdenadaC1 = ordenaFrequencias mapaC1

    putStrLn "Relátorio final:"
    mapM_ imprimeLista listaOrdenadaC1
    putStrLn ("Pontuacao M: " ++ show indiceFinal)
    
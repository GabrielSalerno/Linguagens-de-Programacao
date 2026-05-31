module FuncoesTrabalho 
(
    removeSeparaveis,
    criaMapa,
    comparaFrequencia,
    ordenaFrequencias,
    imprimeLista
)where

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
imprimeLista (palavra, frequencia) = putStrLn (palavra ++ ": " ++ show frequencia)
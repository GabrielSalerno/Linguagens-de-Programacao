import FuncoesTrabalho
import qualified Data.Map as Map

main :: IO()
main = do
    c1 <- readFile "c1.py"
    c2 <- readFile "c2.py"
    sep <- readFile "sep.txt"
    res <- readFile "res.txt"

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
    putStrLn ("Pontuacao M: " ++ show m)
    
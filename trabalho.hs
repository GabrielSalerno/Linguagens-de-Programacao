import FuncoesTrabalho
import qualified Data.Map as Map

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
    
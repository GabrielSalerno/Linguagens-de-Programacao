import FuncoesTrabalho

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

    putStrLn "Relátorio final:"
    putStrLn  c1Sep
    putStrLn  c2Sep
    print lsC1
    print lsC2
    print lsRes
    print mapaC1
    print mapaC2
module FuncoesTrabalho 
(
    removeSeparaveis,
    criaMapa
)where

import qualified Data.Map as Map

removeSeparaveis :: String -> String -> String
removeSeparaveis codigo sep = [if c `elem` sep || c `elem` " \n" then ' ' else c | c <- codigo]

criaMapa :: [String] -> [String] -> Map.Map String Int
criaMapa lista res = Map.fromListWith (+) [(palavra,if palavra `elem` res then 2 else 1)| palavra <- lista]
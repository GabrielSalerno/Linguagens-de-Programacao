def verificar_numeros():
    lista = [1, 2, 3, 4]
    
    for numero in lista:
        if numero % 2 == 0:
            print("Par")
        else:
            print("Impar")
            
    return True

verificar_numeros()
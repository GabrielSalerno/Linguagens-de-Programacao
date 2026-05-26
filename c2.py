def carregar_produtos():
    inventario = {
        "notebook": 3500.00,
        "smartphone": 1500.00,
        "fone": 200.00,
        "teclado": 120.00
    }
    return inventario

def somar_pedido(lista_compras, voucher):
    tabela_precos = carregar_produtos()
    total_pagar = 0.0
    
    for item in lista_compras:
        if item in tabela_precos:
            total_pagar = total_pagar + tabela_precos[item]
        else:
            print("Produto indisponivel no momento")
            
    if voucher == "PROMO10":
        print("Desconto de dez porcento ativado")
        total_pagar = total_pagar * 0.90
    else:
        print("Nenhum cupom valido inserido")
        
    return total_pagar

def executar_fluxo():
    meus_itens = ["notebook", "mouse", "teclado"]
    cupom_usuario = "PROMO10"
    
    print("Calculando totais do carrinho...")
    fechamento = somar_pedido(meus_itens, cupom_usuario)
    
    while fechamento > 4000.00:
        print("Aviso: Limite de crédito excedido!")
        fechamento = fechamento - 50.00
        
    print("Preco final calculado:")
    print(fechamento)

executar_fluxo()
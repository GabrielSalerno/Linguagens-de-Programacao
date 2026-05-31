def inicializar_sistema():
    catalogo = {
        "notebook": 3500.00,
        "smartphone": 1500.00,
        "fone": 200.00,
        "mouse": 90.00
    }
    return catalogo

def calcular_compra(itens_desejados, cupom_desconto):
    produtos_disponiveis = inicializar_sistema()
    valor_total = 0.0
    
    for produto in itens_desejados:
        if produto in produtos_disponiveis:
            valor_total = valor_total + produtos_disponiveis[produto]
        else:
            print("Item nao encontrado no catalogo")
            
    if cupom_desconto == "QUERO10":
        print("Aplicando dez porcento de desconto")
        valor_total = valor_total * 0.90
    else:
        print("Sem descontos adicionais")
        
    return valor_total

def rodar_simulacao():
    carrinho_usuario = ["notebook", "mouse", "teclado"]
    codigo_promocional = "QUERO10"
    
    print("Iniciando processamento do pedido...")
    resultado_final = calcular_compra(carrinho_usuario, codigo_promocional)
    
    while resultado_final > 4000.00:
        print("Alerta: Valor da compra muito alto!")
        resultado_final = resultado_final - 100.00
        
    print("Valor final a pagar:")
    print(resultado_final)

rodar_simulacao()
programa {

  cadeia lista[100]
  real precos[100]
  inteiro quantidade = 0

  funcao inicio() {
    
    inteiro opcao

    faca{
      escreva("\nMENU LISTA DE COMPRAS\n")
      escreva("Escolha uma opção:\n")
      escreva("1 - inserir item na lista\n")
      escreva("2 - Remover um item\n")
      escreva("3 - Ver lista completa\n")
      escreva("4 - Sair\n")
      leia(opcao)
      limpa()

      escolha(opcao){
        caso 1: 
        inserirItem()
        pare
        caso 2: 
        escreva("\n") removerItem()
        pare
        caso 3:
        escreva("\n") mostrarLista()
        pare
        caso 4:
        escreva("Lista fechada!")
        caso contrario:
        escreva("Opção inválida!\n")
        limpa()
      }
    } enquanto(opcao != 4)
  }

  funcao inserirItem(){
    se(quantidade < 100){
      escreva("Digite o item: ")
      leia(lista[quantidade])
      escreva("Digite o preço do item R$: ")
      leia(precos[quantidade])
      quantidade++
      limpa()
      escreva("Item adicionado com sucesso!!\n\n")
    } senao{
      escreva("A lista está cheia\n")
    }
  }
  funcao mostrarLista(){
    real total = 0
    escreva("Itens da lista de compras: \n")
    se(quantidade == 0){
      escreva("Você não tem nada na sua lista de compras\n")
    } senao{
      para(inteiro i = 0; i < quantidade; i++){
        escreva((i+1), " - ", lista[i], " ", "Preço: R$ ", precos[i], "\n")
        total += precos[i]
      }
      escreva("Total R$: ", total, "\n")
    }
  }
  funcao removerItem(){
    se(quantidade == 0){
      escreva("Lista vazia, não tem nada para remover!\n")
    } senao{
      mostrarLista()
      inteiro posicao
      escreva("\nDigite o número do item que deseja remover: ")
      leia(posicao)

      se(posicao >= 1 e posicao <= quantidade){
        para( inteiro i = posicao -1; i < quantidade - 1; i++ ){
        lista[i] = lista[i + 1]
        precos[i] = precos [i + 1]
        }
        quantidade--
        escreva("Item removido!\n")
    } senao{
      escreva("Número inválido")
      }
    }
  } 
}


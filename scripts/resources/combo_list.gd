## Combina vários combos (sequencias de input) em uma lista que
## percorre em cada input certo e filtrando qual o combo final a
## ser realizado.
## Ex:
##  Combos disponíveis:
##      Combo 1 = l_atk, s_atk, l_atk
##      Combo 2 = l_atk, l_atk, l_atk
##      Combo 3 = s_atk, l_atk, special1
##  
##  Filtragem de combos:
##      Sequência de Input: l_atk [...] (aguardando input, aqui dispara um timer para cancelar o combo)
##      Lista de combos atual: Combo 1, Combo 2
##
##  Filtragem de combos:
##      Sequência de Input: l_atk, l_atk [...] (aguardando input, aqui dispara um timer para cancelar o combo)
##      Lista de combos atual: Combo 2
##
## Nesse caso, ele mantém a opção até o usuário apertar o último botão do combo.
## Assim que finalizar a animação, o combinador de input (Sequência de Input) é limpo,
## permitindo, então, que um novo combo seja realizado.
## Podemos também adicionar alguma opção de cancelar o combo, para
## conectar outro combo após um ataque especial.
##
## Legenda: l_atk = light attack
##          s_atk = strong attack
##          special1 = alocated special attack 1
##          special2 = alocated special attack 2
class_name ComboList extends Resource

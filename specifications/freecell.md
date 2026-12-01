# Objetivo e objetos

O mundo contém cartas de baralho, colunas de cartas, células livres e pilhas de destino. O jogo possui 8 colunas, 4 células livres e 4 pilhas de destino (uma para cada naipe). Uma carta é movimentada por vez.

Cada carta possui um naipe (paus, ouros, copas ou espadas) e um valor numérico (de 1 a 13, sendo o ás igual a 1, o valete 11, a dama 12 e o rei 13). Os valores são representados por números inteiros de 0 a 13, e é possível saber qual número vem imediatamente depois de outro (sucessor). O número 0 não possui antecessor.

Existem também cartas especiais de valor 0, uma para cada naipe, que representam uma pilha de destino vazia daquele naipe. Elas não fazem parte das cartas movimentadas durante o jogo.

Cada carta ocupa uma única posição: está sobre exatamente outra carta em uma coluna, está sozinha no fundo de uma coluna, está em uma célula livre ou está no topo de uma pilha de destino. Não é permitido que uma carta esteja sobre si mesma.

Uma carta pode ser colocada sobre outra carta de uma coluna somente se for permitido empilhá-las, ou seja, se as duas cartas tiverem cores de naipe opostas e a carta que será colocada tiver valor exatamente uma unidade menor que o da carta que ficará embaixo. Essa permissão é fixa e não muda durante o jogo.

O objetivo é levar todas as cartas para as pilhas de destino.

# Relações possíveis

É possível verificar:

- se uma carta x está sobre uma carta y.
- se uma carta x está no fundo de uma coluna, ou seja, se está diretamente sobre a base da coluna e não sobre outra carta.
- se uma carta x está livre, ou seja, se está no topo de uma coluna e não há outra carta sobre ela.
- se uma carta x está em uma célula livre.
- se uma carta x é a carta do topo de uma pilha de destino. As cartas especiais de valor 0 indicam pilhas de destino vazias.
- quantas células livres estão desocupadas (de 0 a 4).
- quantas colunas estão vazias (de 0 a 8).
- se uma carta x pode ser empilhada sobre uma carta y (cores de naipe opostas e valor de x uma unidade menor que o de y).
- qual é o naipe de uma carta x.
- qual é o valor de uma carta x.
- se um número n é o sucessor de um número m, ou seja, se n é igual a m mais um.

# Ações

Cada ação possui condições que precisam ser verdadeiras antes de sua execução e efeitos que descrevem as mudanças no mundo.

Em várias ações existem duas versões: uma em que a carta movimentada está sobre outra carta e outra em que a carta está sozinha no fundo de uma coluna. Nesta segunda versão, a coluna fica vazia após o movimento.

## Mover uma carta x de uma carta y para uma carta z

Condições:
- a carta x está livre;
- a carta x está sobre a carta y;
- a carta z está livre;
- é permitido empilhar a carta x sobre a carta z.

Efeitos:
- a carta x deixa de estar sobre a carta y;
- a carta x passa a estar sobre a carta z;
- a carta y passa a estar livre;
- a carta z deixa de estar livre;
- a carta x continua livre.

## Mover para outra carta uma carta x que está no fundo de uma coluna

Condições:
- a carta x está livre;
- a carta x está no fundo de uma coluna;
- a carta z está livre;
- é permitido empilhar a carta x sobre a carta z.

Efeitos:
- a carta x deixa de estar no fundo de uma coluna;
- a carta x passa a estar sobre a carta z;
- a carta z deixa de estar livre;
- o número de colunas vazias aumenta em um;
- a carta x continua livre.

## Enviar uma carta x de uma carta y para uma célula livre

Condições:
- a carta x está livre;
- a carta x está sobre a carta y;
- há pelo menos uma célula livre desocupada.

Efeitos:
- a carta x deixa de estar sobre a carta y;
- a carta x deixa de estar livre;
- a carta x passa a estar em uma célula livre;
- a carta y passa a estar livre;
- o número de células livres desocupadas diminui em um.

## Enviar para uma célula livre uma carta x que está no fundo de uma coluna

Condições:
- a carta x está livre;
- a carta x está no fundo de uma coluna;
- há pelo menos uma célula livre desocupada.

Efeitos:
- a carta x deixa de estar no fundo de uma coluna;
- a carta x deixa de estar livre;
- a carta x passa a estar em uma célula livre;
- o número de células livres desocupadas diminui em um;
- o número de colunas vazias aumenta em um.

## Enviar uma carta x de uma carta y para uma nova coluna

Condições:
- a carta x está livre;
- a carta x está sobre a carta y;
- há pelo menos uma coluna vazia.

Efeitos:
- a carta x deixa de estar sobre a carta y;
- a carta x passa a estar no fundo de uma coluna;
- a carta y passa a estar livre;
- o número de colunas vazias diminui em um;
- a carta x continua livre.

## Enviar uma carta x de uma carta y para a pilha de destino

Condições:
- a carta x está livre;
- a carta x está sobre a carta y;
- a carta h está no topo da pilha de destino do mesmo naipe da carta x;
- o valor da carta x é o sucessor do valor da carta h.

Efeitos:
- a carta x deixa de estar sobre a carta y;
- a carta x passa a ser o topo da pilha de destino do seu naipe;
- a carta h deixa de ser o topo da pilha de destino;
- a carta y passa a estar livre;
- a carta x deixa de estar livre.

## Enviar para a pilha de destino uma carta x que está no fundo de uma coluna

Condições:
- a carta x está livre;
- a carta x está no fundo de uma coluna;
- a carta h está no topo da pilha de destino do mesmo naipe da carta x;
- o valor da carta x é o sucessor do valor da carta h.

Efeitos:
- a carta x deixa de estar no fundo de uma coluna;
- a carta x passa a ser o topo da pilha de destino do seu naipe;
- a carta h deixa de ser o topo da pilha de destino;
- a carta x deixa de estar livre;
- o número de colunas vazias aumenta em um.

## Enviar para a pilha de destino uma carta x que está em uma célula livre

Condições:
- a carta x está em uma célula livre;
- a carta h está no topo da pilha de destino do mesmo naipe da carta x;
- o valor da carta x é o sucessor do valor da carta h.

Efeitos:
- a carta x deixa de estar em uma célula livre;
- a carta x passa a ser o topo da pilha de destino do seu naipe;
- a carta h deixa de ser o topo da pilha de destino;
- o número de células livres desocupadas aumenta em um.

## Mover uma carta x de uma célula livre para uma carta z

Condições:
- a carta x está em uma célula livre;
- a carta z está livre;
- é permitido empilhar a carta x sobre a carta z.

Efeitos:
- a carta x deixa de estar em uma célula livre;
- a carta x passa a estar sobre a carta z;
- a carta x passa a estar livre;
- a carta z deixa de estar livre;
- o número de células livres desocupadas aumenta em um.

## Mover uma carta x de uma célula livre para uma nova coluna

Condições:
- a carta x está em uma célula livre;
- há pelo menos uma coluna vazia.

Efeitos:
- a carta x deixa de estar em uma célula livre;
- a carta x passa a estar no fundo de uma coluna;
- a carta x passa a estar livre;
- o número de células livres desocupadas aumenta em um;
- o número de colunas vazias diminui em um.

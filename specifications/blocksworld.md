# Objetivo e objetos

O mundo contém blocos e uma garra mecânica capaz de movimentar um bloco por vez. Os blocos podem estar sobre a mesa ou empilhados sobre outros blocos.

Cada bloco ocupa uma única posição: está sobre a mesa ou sobre exatamente outro bloco. Não é permitido que um bloco esteja sobre si mesmo.

# Relações possíveis

É possível verificar:

- se um bloco x está sobre um bloco y.
- se um bloco x está sobre a mesa.
- se um bloco x está livre, ou seja se não há outro bloco sobre ele.
- se uma garra está vazia, ou seja, não está segurando um bloco.
- se a garra está segurando um bloco x.

# Ações

Cada ação possui condições que precisam ser verdadeiras antes de sua execução e efeitos que descrevem as mudanças no mundo.

## Pegar um bloco x

Condições:
- o bloco x está sobre a mesa;
- o bloco x está livre;
- a garra está vazia.

Efeitos:
- o bloco x deixa de estar sobre a mesa;
- o bloco x deixa de estar livre;
- a garra passa a segurar o bloco x;
- a garra deixa de estar vazia.

## Soltar um bloco x

Condição:
- a garra está segurando o bloco x.

Efeitos:
- a garra deixa de segurar o bloco x;
- o bloco x passa a estar sobre a mesa;
- o bloco x passa a estar livre;
- a garra fica vazia.

## Empilhar um bloco x sobre um bloco y

Condições:
- a garra está segurando o bloco x;
- o bloco y está livre;
- os blocos x e y são diferentes.

Efeitos:
- a garra deixa de segurar o bloco x;
- o bloco x passa a estar sobre o bloco y;
- o bloco x passa a estar livre;
- o bloco y deixa de estar livre;
- a garra fica vazia.

## Desempilhar um bloco x de um bloco y

Condições:
- a garra está vazia;
- o bloco x está sobre o bloco y;
- o bloco x está livre.

Efeitos:
- o bloco x deixa de estar sobre o bloco y;
- a garra passa a segurar o bloco x;
- a garra deixa de estar vazia;
- o bloco y passa a estar livre;
- o bloco x deixa de estar livre.
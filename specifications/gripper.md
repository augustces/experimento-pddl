# Objetivo e objetos

O mundo contém salas, bolas, garras e um robô. O robô se encontra em uma única sala por vez e possui garras, cada uma capaz de segurar uma bola por vez. As bolas podem estar em uma sala ou sendo seguradas por uma garra.

Cada bola ocupa uma única posição: está em exatamente uma sala ou está sendo segurada por exatamente uma garra. Cada garra segura no máximo uma bola.

# Relações possíveis

É possível verificar:

- se um objeto é uma sala.
- se um objeto é uma bola.
- se um objeto é uma garra.
- se o robô está em uma sala r.
- se uma bola b está em uma sala r.
- se uma garra g está livre, ou seja, se não está segurando uma bola.
- se uma garra g está segurando uma bola b.

# Ações

Cada ação possui condições que precisam ser verdadeiras antes de sua execução e efeitos que descrevem as mudanças no mundo.

## Mover o robô de uma sala x para uma sala y

Condições:
- x é uma sala;
- y é uma sala;
- o robô está na sala x.

Efeitos:
- o robô passa a estar na sala y;
- o robô deixa de estar na sala x.

## Pegar uma bola b na sala r com uma garra g

Condições:
- b é uma bola;
- r é uma sala;
- g é uma garra;
- a bola b está na sala r;
- o robô está na sala r;
- a garra g está livre.

Efeitos:
- a garra g passa a segurar a bola b;
- a bola b deixa de estar na sala r;
- a garra g deixa de estar livre.

## Soltar uma bola b na sala r com uma garra g

Condições:
- b é uma bola;
- r é uma sala;
- g é uma garra;
- a garra g está segurando a bola b;
- o robô está na sala r.

Efeitos:
- a bola b passa a estar na sala r;
- a garra g passa a estar livre;
- a garra g deixa de segurar a bola b.

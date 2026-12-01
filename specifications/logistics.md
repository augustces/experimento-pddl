# Objetivo e objetos

O mundo contém cidades, locais, aeroportos, objetos (pacotes), caminhões e aviões. Cada local pertence a uma cidade. Os aeroportos são locais especiais, a partir dos quais os aviões podem decolar e nos quais podem pousar. Os caminhões se deslocam entre locais de uma mesma cidade, e os aviões se deslocam entre aeroportos, que podem estar em cidades diferentes. Os objetos podem ser transportados dentro de caminhões e de aviões.

Cada objeto ocupa uma única posição: está em exatamente um local ou dentro de exatamente um veículo (caminhão ou avião). Cada caminhão e cada avião estão em exatamente um local por vez.

# Relações possíveis

É possível verificar:

- se algo é um objeto.
- se algo é um caminhão.
- se algo é um avião.
- se algo é um local.
- se algo é uma cidade.
- se algo é um aeroporto.
- se um objeto, caminhão ou avião x está em um local y.
- se um objeto x está dentro de um veículo y (caminhão ou avião).
- se um local x pertence a uma cidade y.

# Ações

Cada ação possui condições que precisam ser verdadeiras antes de sua execução e efeitos que descrevem as mudanças no mundo.

## Carregar um objeto x em um caminhão c no local l

Condições:
- x é um objeto;
- c é um caminhão;
- l é um local;
- o caminhão c está no local l;
- o objeto x está no local l.

Efeitos:
- o objeto x deixa de estar no local l;
- o objeto x passa a estar dentro do caminhão c.

## Carregar um objeto x em um avião a no local l

Condições:
- x é um objeto;
- a é um avião;
- l é um local;
- o objeto x está no local l;
- o avião a está no local l.

Efeitos:
- o objeto x deixa de estar no local l;
- o objeto x passa a estar dentro do avião a.

## Descarregar um objeto x de um caminhão c no local l

Condições:
- x é um objeto;
- c é um caminhão;
- l é um local;
- o caminhão c está no local l;
- o objeto x está dentro do caminhão c.

Efeitos:
- o objeto x deixa de estar dentro do caminhão c;
- o objeto x passa a estar no local l.

## Descarregar um objeto x de um avião a no local l

Condições:
- x é um objeto;
- a é um avião;
- l é um local;
- o objeto x está dentro do avião a;
- o avião a está no local l.

Efeitos:
- o objeto x deixa de estar dentro do avião a;
- o objeto x passa a estar no local l.

## Dirigir um caminhão c de um local x para um local y em uma cidade k

Condições:
- c é um caminhão;
- x é um local;
- y é um local;
- k é uma cidade;
- o caminhão c está no local x;
- o local x pertence à cidade k;
- o local y pertence à cidade k.

Efeitos:
- o caminhão c deixa de estar no local x;
- o caminhão c passa a estar no local y.

## Voar um avião a de um aeroporto x para um aeroporto y

Condições:
- a é um avião;
- x é um aeroporto;
- y é um aeroporto;
- o avião a está no aeroporto x.

Efeitos:
- o avião a deixa de estar no aeroporto x;
- o avião a passa a estar no aeroporto y.

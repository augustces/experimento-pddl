(define (domain freecell)
  (:requirements :strips :typing)

  (:types
    card     ; cards do jogo e cards especiais de valor 0
    num    ; inteiros de 0 a 13 (valores) e contadores (células e colunas)
    naipe     ; paus, ouros, copas, espadas
  )

  (:predicates
    ;; posição das cards
    (on ?x - card ?y - card)        ; x está on y em uma coluna
    (fundo-coluna ?x - card)            ; x está sozinha no fundo de uma coluna
    (clear ?x - card)                   ; x está no topo de uma coluna, sem card on ela
    (em-celula ?x - card)               ; x está em uma célula clear
    (topo-destino ?x - card)            ; x é o topo de uma pilha de destino

    ;; contadores
    (celulas-desocupadas ?n - num)    ; há n células clears desocupadas
    (colunas-vazias ?n - num)         ; há n colunas vazias

    ;; relações fixas
    (pode-empilhar ?x - card ?y - card)       ; naipes de cores opostas e valor de x = valor de y - 1
    (naipe-de ?x - card ?s - naipe)            ; naipe da card x
    (valor-de ?x - card ?n - num)           ; valor da card x
    (sucessor ?n - num ?m - num)          ; n = m + 1
  )

  ;; ---------- Mover para outra card ----------

  (:action mover-card-para-card
    :parameters (?x - card ?y - card ?z - card)
    :precondition (and (clear ?x)
                       (on ?x ?y)
                       (clear ?z)
                       (pode-empilhar ?x ?z))
    :effect (and (not (on ?x ?y))
                 (on ?x ?z)
                 (clear ?y)
                 (not (clear ?z)))
  )

  (:action mover-fundo-para-card
    :parameters (?x - card ?z - card ?atual - num ?novo - num)
    :precondition (and (clear ?x)
                       (fundo-coluna ?x)
                       (clear ?z)
                       (pode-empilhar ?x ?z)
                       (colunas-vazias ?atual)
                       (sucessor ?novo ?atual))
    :effect (and (not (fundo-coluna ?x))
                 (on ?x ?z)
                 (not (clear ?z))
                 (not (colunas-vazias ?atual))
                 (colunas-vazias ?novo))
  )

  ;; ---------- Enviar para célula clear ----------

  (:action enviar-card-para-celula
    :parameters (?x - card ?y - card ?atual - num ?novo - num)
    :precondition (and (clear ?x)
                       (on ?x ?y)
                       (celulas-desocupadas ?atual)
                       (sucessor ?atual ?novo))
    :effect (and (not (on ?x ?y))
                 (not (clear ?x))
                 (em-celula ?x)
                 (clear ?y)
                 (not (celulas-desocupadas ?atual))
                 (celulas-desocupadas ?novo))
  )

  (:action enviar-fundo-para-celula
    :parameters (?x - card
                 ?cel-atual - num ?cel-novo - num
                 ?col-atual - num ?col-novo - num)
    :precondition (and (clear ?x)
                       (fundo-coluna ?x)
                       (celulas-desocupadas ?cel-atual)
                       (sucessor ?cel-atual ?cel-novo)
                       (colunas-vazias ?col-atual)
                       (sucessor ?col-novo ?col-atual))
    :effect (and (not (fundo-coluna ?x))
                 (not (clear ?x))
                 (em-celula ?x)
                 (not (celulas-desocupadas ?cel-atual))
                 (celulas-desocupadas ?cel-novo)
                 (not (colunas-vazias ?col-atual))
                 (colunas-vazias ?col-novo))
  )

  ;; ---------- Enviar para nova coluna ----------

  (:action enviar-card-para-nova-coluna
    :parameters (?x - card ?y - card ?atual - num ?novo - num)
    :precondition (and (clear ?x)
                       (on ?x ?y)
                       (colunas-vazias ?atual)
                       (sucessor ?atual ?novo))
    :effect (and (not (on ?x ?y))
                 (fundo-coluna ?x)
                 (clear ?y)
                 (not (colunas-vazias ?atual))
                 (colunas-vazias ?novo))
  )

  ;; ---------- Enviar para pilha de destino ----------

  (:action enviar-card-para-destino
    :parameters (?x - card ?y - card ?h - card
                 ?s - naipe ?vx - num ?vh - num)
    :precondition (and (clear ?x)
                       (on ?x ?y)
                       (topo-destino ?h)
                       (naipe-de ?x ?s)
                       (naipe-de ?h ?s)
                       (valor-de ?x ?vx)
                       (valor-de ?h ?vh)
                       (sucessor ?vx ?vh))
    :effect (and (not (on ?x ?y))
                 (topo-destino ?x)
                 (not (topo-destino ?h))
                 (clear ?y)
                 (not (clear ?x)))
  )

  (:action enviar-fundo-para-destino
    :parameters (?x - card ?h - card
                 ?s - naipe ?vx - num ?vh - num
                 ?atual - num ?novo - num)
    :precondition (and (clear ?x)
                       (fundo-coluna ?x)
                       (topo-destino ?h)
                       (naipe-de ?x ?s)
                       (naipe-de ?h ?s)
                       (valor-de ?x ?vx)
                       (valor-de ?h ?vh)
                       (sucessor ?vx ?vh)
                       (colunas-vazias ?atual)
                       (sucessor ?novo ?atual))
    :effect (and (not (fundo-coluna ?x))
                 (topo-destino ?x)
                 (not (topo-destino ?h))
                 (not (clear ?x))
                 (not (colunas-vazias ?atual))
                 (colunas-vazias ?novo))
  )

  (:action enviar-celula-para-destino
    :parameters (?x - card ?h - card
                 ?s - naipe ?vx - num ?vh - num
                 ?atual - num ?novo - num)
    :precondition (and (em-celula ?x)
                       (topo-destino ?h)
                       (naipe-de ?x ?s)
                       (naipe-de ?h ?s)
                       (valor-de ?x ?vx)
                       (valor-de ?h ?vh)
                       (sucessor ?vx ?vh)
                       (celulas-desocupadas ?atual)
                       (sucessor ?novo ?atual))
    :effect (and (not (em-celula ?x))
                 (topo-destino ?x)
                 (not (topo-destino ?h))
                 (not (celulas-desocupadas ?atual))
                 (celulas-desocupadas ?novo))
  )

  ;; ---------- Mover a partir de célula clear ----------

  (:action mover-celula-para-card
    :parameters (?x - card ?z - card ?atual - num ?novo - num)
    :precondition (and (em-celula ?x)
                       (clear ?z)
                       (pode-empilhar ?x ?z)
                       (celulas-desocupadas ?atual)
                       (sucessor ?novo ?atual))
    :effect (and (not (em-celula ?x))
                 (on ?x ?z)
                 (clear ?x)
                 (not (clear ?z))
                 (not (celulas-desocupadas ?atual))
                 (celulas-desocupadas ?novo))
  )

  (:action mover-celula-para-nova-coluna
    :parameters (?x - card
                 ?cel-atual - num ?cel-novo - num
                 ?col-atual - num ?col-novo - num)
    :precondition (and (em-celula ?x)
                       (celulas-desocupadas ?cel-atual)
                       (sucessor ?cel-novo ?cel-atual)
                       (colunas-vazias ?col-atual)
                       (sucessor ?col-atual ?col-novo))
    :effect (and (not (em-celula ?x))
                 (fundo-coluna ?x)
                 (clear ?x)
                 (not (celulas-desocupadas ?cel-atual))
                 (celulas-desocupadas ?cel-novo)
                 (not (colunas-vazias ?col-atual))
                 (colunas-vazias ?col-novo))
  )
)
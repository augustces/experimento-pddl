(define (domain freecell)
  (:requirements :strips :typing)

  (:types
    card     ; cards do jogo e cards especiais de num 0
    num    ; inteiros de 0 a 13 (numes) e contadores (células e colunas)
    suit     ; paus, ouros, copas, espadas
  )

  (:predicates
    ;; posição das cards
    (on ?x - card ?y - card)        ; x está sobre y em uma coluna
    (bottomcol ?x - card)            ; x está sozinha no fundo de uma coluna
    (clear ?x - card)                   ; x está no topo de uma coluna, sem card sobre ela
    (incell ?x - card)               ; x está em uma célula livre
    (home ?x - card)            ; x é o topo de uma pilha de destino

    ;; contadores
    (cellspace ?n - num)    ; há n células livres desocupadas
    (colspace ?n - num)         ; há n colunas vazias

    ;; relações fixas
    (canstack ?x - card ?y - card)       ; suits de cores opostas e num de x = num de y - 1
    (suit ?x - card ?s - suit)            ; suit da card x
    (value ?x - card ?n - num)           ; num da card x
    (successor ?n - num ?m - num)          ; n = m + 1
  )

  ;; ---------- Mover para outra card ----------

  (:action move
    :parameters (?x - card ?y - card ?z - card)
    :precondition (and (clear ?x)
                       (on ?x ?y)
                       (clear ?z)
                       (canstack ?x ?z))
    :effect (and (not (on ?x ?y))
                 (on ?x ?z)
                 (clear ?y)
                 (not (clear ?z)))
  )

  (:action move-b
    :parameters (?x - card ?z - card ?atual - num ?novo - num)
    :precondition (and (clear ?x)
                       (bottomcol ?x)
                       (clear ?z)
                       (canstack ?x ?z)
                       (colspace ?atual)
                       (successor ?novo ?atual))
    :effect (and (not (bottomcol ?x))
                 (on ?x ?z)
                 (not (clear ?z))
                 (not (colspace ?atual))
                 (colspace ?novo))
  )

  ;; ---------- Enviar para célula livre ----------

  (:action sendtofree
    :parameters (?x - card ?y - card ?atual - num ?novo - num)
    :precondition (and (clear ?x)
                       (on ?x ?y)
                       (cellspace ?atual)
                       (successor ?atual ?novo))
    :effect (and (not (on ?x ?y))
                 (not (clear ?x))
                 (incell ?x)
                 (clear ?y)
                 (not (cellspace ?atual))
                 (cellspace ?novo))
  )

  (:action sendtofree-b
    :parameters (?x - card
                 ?cel-atual - num ?cel-novo - num
                 ?col-atual - num ?col-novo - num)
    :precondition (and (clear ?x)
                       (bottomcol ?x)
                       (cellspace ?cel-atual)
                       (successor ?cel-atual ?cel-novo)
                       (colspace ?col-atual)
                       (successor ?col-novo ?col-atual))
    :effect (and (not (bottomcol ?x))
                 (not (clear ?x))
                 (incell ?x)
                 (not (cellspace ?cel-atual))
                 (cellspace ?cel-novo)
                 (not (colspace ?col-atual))
                 (colspace ?col-novo))
  )

  ;; ---------- Enviar para nova coluna ----------

  (:action sendtonewcol
    :parameters (?x - card ?y - card ?atual - num ?novo - num)
    :precondition (and (clear ?x)
                       (on ?x ?y)
                       (colspace ?atual)
                       (successor ?atual ?novo))
    :effect (and (not (on ?x ?y))
                 (bottomcol ?x)
                 (clear ?y)
                 (not (colspace ?atual))
                 (colspace ?novo))
  )

  ;; ---------- Enviar para pilha de destino ----------

  (:action sendtohome
    :parameters (?x - card ?y - card ?h - card
                 ?s - suit ?vx - num ?vh - num)
    :precondition (and (clear ?x)
                       (on ?x ?y)
                       (home ?h)
                       (suit ?x ?s)
                       (suit ?h ?s)
                       (value ?x ?vx)
                       (value ?h ?vh)
                       (successor ?vx ?vh))
    :effect (and (not (on ?x ?y))
                 (home ?x)
                 (not (home ?h))
                 (clear ?y)
                 (not (clear ?x)))
  )

  (:action sendtohome-b
    :parameters (?x - card ?h - card
                 ?s - suit ?vx - num ?vh - num
                 ?atual - num ?novo - num)
    :precondition (and (clear ?x)
                       (bottomcol ?x)
                       (home ?h)
                       (suit ?x ?s)
                       (suit ?h ?s)
                       (value ?x ?vx)
                       (value ?h ?vh)
                       (successor ?vx ?vh)
                       (colspace ?atual)
                       (successor ?novo ?atual))
    :effect (and (not (bottomcol ?x))
                 (home ?x)
                 (not (home ?h))
                 (not (clear ?x))
                 (not (colspace ?atual))
                 (colspace ?novo))
  )

  (:action homefromfreecell
    :parameters (?x - card ?h - card
                 ?s - suit ?vx - num ?vh - num
                 ?atual - num ?novo - num)
    :precondition (and (incell ?x)
                       (home ?h)
                       (suit ?x ?s)
                       (suit ?h ?s)
                       (value ?x ?vx)
                       (value ?h ?vh)
                       (successor ?vx ?vh)
                       (cellspace ?atual)
                       (successor ?novo ?atual))
    :effect (and (not (incell ?x))
                 (home ?x)
                 (not (home ?h))
                 (not (cellspace ?atual))
                 (cellspace ?novo))
  )

  ;; ---------- Mover a partir de célula livre ----------

  (:action colfromfreecell
    :parameters (?x - card ?z - card ?atual - num ?novo - num)
    :precondition (and (incell ?x)
                       (clear ?z)
                       (canstack ?x ?z)
                       (cellspace ?atual)
                       (successor ?novo ?atual))
    :effect (and (not (incell ?x))
                 (on ?x ?z)
                 (clear ?x)
                 (not (clear ?z))
                 (not (cellspace ?atual))
                 (cellspace ?novo))
  )

  (:action newcolfromfreecell
    :parameters (?x - card
                 ?cel-atual - num ?cel-novo - num
                 ?col-atual - num ?col-novo - num)
    :precondition (and (incell ?x)
                       (cellspace ?cel-atual)
                       (successor ?cel-novo ?cel-atual)
                       (colspace ?col-atual)
                       (successor ?col-atual ?col-novo))
    :effect (and (not (incell ?x))
                 (bottomcol ?x)
                 (clear ?x)
                 (not (cellspace ?cel-atual))
                 (cellspace ?cel-novo)
                 (not (colspace ?col-atual))
                 (colspace ?col-novo))
  )
)
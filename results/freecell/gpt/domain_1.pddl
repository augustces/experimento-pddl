(define (domain freecell)

    (:requirements
        :strips
        :typing
        :equality
    )

    (:types
        card - object
        card-game special-card - card
        suit num - object
    )

    (:predicates

        ; Posicao das cards nas colunas
        (on ?x - card-game ?y - card-game)
        (bottomcol ?x - card-game)
        (clear ?x - card-game)

        ; Posicao das cards nas celulas livres
        (incell ?x - card-game)

        ; Topo das pilhas de destino
        (home ?h - card)

        ; Caracteristicas das cards
        (suit ?x - card ?s - suit)
        (value ?x - card ?v - num)

        ; Relacoes entre cards e numes
        (canstack ?x - card-game ?y - card-game)
        (successor ?n - num ?m - num)
    )

    (:functions
        (cellspace)
        (colspace)
    )

    ; --------------------------------------------------
    ; 1. Mover uma card x de uma card y para uma card z
    ; --------------------------------------------------

    (:action move
        :parameters (
            ?x - card-game
            ?y - card-game
            ?z - card-game
        )

        :precondition (and
            (clear ?x)
            (on ?x ?y)
            (clear ?z)
            (canstack ?x ?z)
            (not (= ?x ?z))
        )

        :effect (and
            (not (on ?x ?y))
            (on ?x ?z)
            (clear ?y)
            (not (clear ?z))
            (clear ?x)
        )
    )

    ; --------------------------------------------------
    ; 2. Mover para outra card uma card x no fundo
    ;    de uma coluna
    ; --------------------------------------------------

    (:action move-b
        :parameters (
            ?x - card-game
            ?z - card-game
        )

        :precondition (and
            (clear ?x)
            (bottomcol ?x)
            (clear ?z)
            (canstack ?x ?z)
            (not (= ?x ?z))
        )

        :effect (and
            (not (bottomcol ?x))
            (on ?x ?z)
            (not (clear ?z))
            (increase (colspace) 1)
            (clear ?x)
        )
    )

    ; --------------------------------------------------
    ; 3. Enviar uma card x de uma card y para
    ;    uma celula livre
    ; --------------------------------------------------

    (:action sendtofree
        :parameters (
            ?x - card-game
            ?y - card-game
        )

        :precondition (and
            (clear ?x)
            (on ?x ?y)
            (>= (cellspace) 1)
        )

        :effect (and
            (not (on ?x ?y))
            (not (clear ?x))
            (incell ?x)
            (clear ?y)
            (decrease (cellspace) 1)
        )
    )

    ; --------------------------------------------------
    ; 4. Enviar para uma celula livre uma card x
    ;    que esta no fundo de uma coluna
    ; --------------------------------------------------

    (:action sendtofree-b 
        :parameters (
            ?x - card-game
        )

        :precondition (and
            (clear ?x)
            (bottomcol ?x)
            (>= (cellspace) 1)
        )

        :effect (and
            (not (bottomcol ?x))
            (not (clear ?x))
            (incell ?x)
            (decrease (cellspace) 1)
            (increase (colspace) 1)
        )
    )

    ; --------------------------------------------------
    ; 5. Enviar uma card x de uma card y para
    ;    uma nova coluna
    ; --------------------------------------------------

    (:action sendtonewcol
        :parameters (
            ?x - card-game
            ?y - card-game
        )

        :precondition (and
            (clear ?x)
            (on ?x ?y)
            (>= (colspace) 1)
        )

        :effect (and
            (not (on ?x ?y))
            (bottomcol ?x)
            (clear ?y)
            (decrease (colspace) 1)
            (clear ?x)
        )
    )

    ; --------------------------------------------------
    ; 6. Enviar uma card x de uma card y para
    ;    a pilha de destino
    ; --------------------------------------------------

    (:action sendtohome
        :parameters (
            ?x - card-game
            ?y - card-game
            ?h - card
            ?s - suit
            ?vx - num
            ?vh - num
        )

        :precondition (and
            (clear ?x)
            (on ?x ?y)
            (home ?h)
            (suit ?x ?s)
            (suit ?h ?s)
            (value ?x ?vx)
            (value ?h ?vh)
            (successor ?vx ?vh)
        )

        :effect (and
            (not (on ?x ?y))
            (home ?x)
            (not (home ?h))
            (clear ?y)
            (not (clear ?x))
        )
    )

    ; --------------------------------------------------
    ; 7. Enviar para a pilha de destino uma card x
    ;    que esta no fundo de uma coluna
    ; --------------------------------------------------

    (:action sendtohome-b
        :parameters (
            ?x - card-game
            ?h - card
            ?s - suit
            ?vx - num
            ?vh - num
        )

        :precondition (and
            (clear ?x)
            (bottomcol ?x)
            (home ?h)
            (suit ?x ?s)
            (suit ?h ?s)
            (value ?x ?vx)
            (value ?h ?vh)
            (successor ?vx ?vh)
        )

        :effect (and
            (not (bottomcol ?x))
            (home ?x)
            (not (home ?h))
            (not (clear ?x))
            (increase (colspace) 1)
        )
    )

    ; --------------------------------------------------
    ; 8. Enviar para a pilha de destino uma card x
    ;    que esta em uma celula livre
    ; --------------------------------------------------

    (:action homefromfreecell
        :parameters (
            ?x - card-game
            ?h - card
            ?s - suit
            ?vx - num
            ?vh - num
        )

        :precondition (and
            (incell ?x)
            (home ?h)
            (suit ?x ?s)
            (suit ?h ?s)
            (value ?x ?vx)
            (value ?h ?vh)
            (successor ?vx ?vh)
        )

        :effect (and
            (not (incell ?x))
            (home ?x)
            (not (home ?h))
            (increase (cellspace) 1)
        )
    )

    ; --------------------------------------------------
    ; 9. Mover uma card x de uma celula livre
    ;    para uma card z
    ; --------------------------------------------------

    (:action colfromfreecell
        :parameters (
            ?x - card-game
            ?z - card-game
        )

        :precondition (and
            (incell ?x)
            (clear ?z)
            (canstack ?x ?z)
            (not (= ?x ?z))
        )

        :effect (and
            (not (incell ?x))
            (on ?x ?z)
            (clear ?x)
            (not (clear ?z))
            (increase (cellspace) 1)
        )
    )

    ; --------------------------------------------------
    ; 10. Mover uma card x de uma celula livre
    ;     para uma nova coluna
    ; --------------------------------------------------

    (:action newcolfromfreecell
        :parameters (
            ?x - card-game
        )

        :precondition (and
            (incell ?x)
            (>= (colspace) 1)
        )

        :effect (and
            (not (incell ?x))
            (bottomcol ?x)
            (clear ?x)
            (increase (cellspace) 1)
            (decrease (colspace) 1)
        )
    )
)
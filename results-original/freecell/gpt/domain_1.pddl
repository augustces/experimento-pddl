(define (domain freecell)

    (:requirements
        :strips
        :typing
        :equality
        :fluents
    )

    (:types
        carta - object
        carta-jogo carta-especial - carta
        naipe valor - object
    )

    (:predicates

        ; Posicao das cartas nas colunas
        (sobre ?x - carta-jogo ?y - carta-jogo)
        (fundo-coluna ?x - carta-jogo)
        (clear ?x - carta-jogo)

        ; Posicao das cartas nas celulas clears
        (em-celula ?x - carta-jogo)

        ; Topo das pilhas de destino
        (topo-fundacao ?h - carta)

        ; Caracteristicas das cartas
        (naipe ?x - carta ?s - naipe)
        (valor ?x - carta ?v - valor)

        ; Relacoes entre cartas e valores
        (pode-empilhar ?x - carta-jogo ?y - carta-jogo)
        (sucessor ?n - valor ?m - valor)
    )

    (:functions
        (celulas-vazias)
        (colunas-vazias)
    )

    ; --------------------------------------------------
    ; 1. Mover uma carta x de uma carta y para uma carta z
    ; --------------------------------------------------

    (:action mover-carta-para-carta
        :parameters (
            ?x - carta-jogo
            ?y - carta-jogo
            ?z - carta-jogo
        )

        :precondition (and
            (clear ?x)
            (sobre ?x ?y)
            (clear ?z)
            (pode-empilhar ?x ?z)
            (not (= ?x ?z))
        )

        :effect (and
            (not (sobre ?x ?y))
            (sobre ?x ?z)
            (clear ?y)
            (not (clear ?z))
            (clear ?x)
        )
    )

    ; --------------------------------------------------
    ; 2. Mover para outra carta uma carta x no fundo
    ;    de uma coluna
    ; --------------------------------------------------

    (:action mover-fundo-para-carta
        :parameters (
            ?x - carta-jogo
            ?z - carta-jogo
        )

        :precondition (and
            (clear ?x)
            (fundo-coluna ?x)
            (clear ?z)
            (pode-empilhar ?x ?z)
            (not (= ?x ?z))
        )

        :effect (and
            (not (fundo-coluna ?x))
            (sobre ?x ?z)
            (not (clear ?z))
            (increase (colunas-vazias) 1)
            (clear ?x)
        )
    )

    ; --------------------------------------------------
    ; 3. Enviar uma carta x de uma carta y para
    ;    uma celula clear
    ; --------------------------------------------------

    (:action carta-para-celula
        :parameters (
            ?x - carta-jogo
            ?y - carta-jogo
        )

        :precondition (and
            (clear ?x)
            (sobre ?x ?y)
            (>= (celulas-vazias) 1)
        )

        :effect (and
            (not (sobre ?x ?y))
            (not (clear ?x))
            (em-celula ?x)
            (clear ?y)
            (decrease (celulas-vazias) 1)
        )
    )

    ; --------------------------------------------------
    ; 4. Enviar para uma celula clear uma carta x
    ;    que esta no fundo de uma coluna
    ; --------------------------------------------------

    (:action fundo-para-celula
        :parameters (
            ?x - carta-jogo
        )

        :precondition (and
            (clear ?x)
            (fundo-coluna ?x)
            (>= (celulas-vazias) 1)
        )

        :effect (and
            (not (fundo-coluna ?x))
            (not (clear ?x))
            (em-celula ?x)
            (decrease (celulas-vazias) 1)
            (increase (colunas-vazias) 1)
        )
    )

    ; --------------------------------------------------
    ; 5. Enviar uma carta x de uma carta y para
    ;    uma nova coluna
    ; --------------------------------------------------

    (:action carta-para-nova-coluna
        :parameters (
            ?x - carta-jogo
            ?y - carta-jogo
        )

        :precondition (and
            (clear ?x)
            (sobre ?x ?y)
            (>= (colunas-vazias) 1)
        )

        :effect (and
            (not (sobre ?x ?y))
            (fundo-coluna ?x)
            (clear ?y)
            (decrease (colunas-vazias) 1)
            (clear ?x)
        )
    )

    ; --------------------------------------------------
    ; 6. Enviar uma carta x de uma carta y para
    ;    a pilha de destino
    ; --------------------------------------------------

    (:action carta-para-fundacao
        :parameters (
            ?x - carta-jogo
            ?y - carta-jogo
            ?h - carta
            ?s - naipe
            ?vx - valor
            ?vh - valor
        )

        :precondition (and
            (clear ?x)
            (sobre ?x ?y)
            (topo-fundacao ?h)
            (naipe ?x ?s)
            (naipe ?h ?s)
            (valor ?x ?vx)
            (valor ?h ?vh)
            (sucessor ?vx ?vh)
        )

        :effect (and
            (not (sobre ?x ?y))
            (topo-fundacao ?x)
            (not (topo-fundacao ?h))
            (clear ?y)
            (not (clear ?x))
        )
    )

    ; --------------------------------------------------
    ; 7. Enviar para a pilha de destino uma carta x
    ;    que esta no fundo de uma coluna
    ; --------------------------------------------------

    (:action fundo-para-fundacao
        :parameters (
            ?x - carta-jogo
            ?h - carta
            ?s - naipe
            ?vx - valor
            ?vh - valor
        )

        :precondition (and
            (clear ?x)
            (fundo-coluna ?x)
            (topo-fundacao ?h)
            (naipe ?x ?s)
            (naipe ?h ?s)
            (valor ?x ?vx)
            (valor ?h ?vh)
            (sucessor ?vx ?vh)
        )

        :effect (and
            (not (fundo-coluna ?x))
            (topo-fundacao ?x)
            (not (topo-fundacao ?h))
            (not (clear ?x))
            (increase (colunas-vazias) 1)
        )
    )

    ; --------------------------------------------------
    ; 8. Enviar para a pilha de destino uma carta x
    ;    que esta em uma celula clear
    ; --------------------------------------------------

    (:action celula-para-fundacao
        :parameters (
            ?x - carta-jogo
            ?h - carta
            ?s - naipe
            ?vx - valor
            ?vh - valor
        )

        :precondition (and
            (em-celula ?x)
            (topo-fundacao ?h)
            (naipe ?x ?s)
            (naipe ?h ?s)
            (valor ?x ?vx)
            (valor ?h ?vh)
            (sucessor ?vx ?vh)
        )

        :effect (and
            (not (em-celula ?x))
            (topo-fundacao ?x)
            (not (topo-fundacao ?h))
            (increase (celulas-vazias) 1)
        )
    )

    ; --------------------------------------------------
    ; 9. Mover uma carta x de uma celula clear
    ;    para uma carta z
    ; --------------------------------------------------

    (:action celula-para-carta
        :parameters (
            ?x - carta-jogo
            ?z - carta-jogo
        )

        :precondition (and
            (em-celula ?x)
            (clear ?z)
            (pode-empilhar ?x ?z)
            (not (= ?x ?z))
        )

        :effect (and
            (not (em-celula ?x))
            (sobre ?x ?z)
            (clear ?x)
            (not (clear ?z))
            (increase (celulas-vazias) 1)
        )
    )

    ; --------------------------------------------------
    ; 10. Mover uma carta x de uma celula clear
    ;     para uma nova coluna
    ; --------------------------------------------------

    (:action celula-para-nova-coluna
        :parameters (
            ?x - carta-jogo
        )

        :precondition (and
            (em-celula ?x)
            (>= (colunas-vazias) 1)
        )

        :effect (and
            (not (em-celula ?x))
            (fundo-coluna ?x)
            (clear ?x)
            (increase (celulas-vazias) 1)
            (decrease (colunas-vazias) 1)
        )
    )
)
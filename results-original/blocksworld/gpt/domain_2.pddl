(define (domain blocksworld)

    (:requirements :strips :typing :equality)

    (:types
        block
    )

    (:predicates
        (sobre ?x - block ?y - block)
        (on ?x - block)
        (clear ?x - block)
        (handempty)
        (holding ?x - block)
    )

    (:action pegar
        :parameters (?x - block)
        :precondition (and
            (on ?x)
            (clear ?x)
            (handempty)
        )
        :effect (and
            (not (on ?x))
            (not (clear ?x))
            (holding ?x)
            (not (handempty))
        )
    )

    (:action put-down
        :parameters (?x - block)
        :precondition (holding ?x)
        :effect (and
            (not (holding ?x))
            (on ?x)
            (clear ?x)
            (handempty)
        )
    )

    (:action empilhar
        :parameters (?x - block ?y - block)
        :precondition (and
            (holding ?x)
            (clear ?y)
            (not (= ?x ?y))
        )
        :effect (and
            (not (holding ?x))
            (sobre ?x ?y)
            (clear ?x)
            (not (clear ?y))
            (handempty)
        )
    )

    (:action desempilhar
        :parameters (?x - block ?y - block)
        :precondition (and
            (handempty)
            (sobre ?x ?y)
            (clear ?x)
        )
        :effect (and
            (not (sobre ?x ?y))
            (holding ?x)
            (not (handempty))
            (clear ?y)
            (not (clear ?x))
        )
    )
)
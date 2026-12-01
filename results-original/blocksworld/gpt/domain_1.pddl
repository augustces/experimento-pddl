(define (domain blocksworld)
    (:requirements :strips :typing :equality)

    (:types
        block
    )

    (:predicates
        (on ?x - block ?y - block)
        (ontable ?x - block)
        (clear ?x - block)
        (handempty)
        (holding ?x - block)
    )

    (:action pick-up
        :parameters (?x - block)
        :precondition (and
            (ontable ?x)
            (clear ?x)
            (handempty)
        )
        :effect (and
            (not (ontable ?x))
            (not (clear ?x))
            (holding ?x)
            (not (handempty))
        )
    )

    (:action put-down
        :parameters (?x - block)
        :precondition
            (holding ?x)
        :effect (and
            (not (holding ?x))
            (ontable ?x)
            (clear ?x)
            (handempty)
        )
    )

    (:action stack
        :parameters (?x - block ?y - block)
        :precondition (and
            (holding ?x)
            (clear ?y)
            (not (= ?x ?y))
        )
        :effect (and
            (not (holding ?x))
            (on ?x ?y)
            (clear ?x)
            (not (clear ?y))
            (handempty)
        )
    )

    (:action unstack
        :parameters (?x - block ?y - block)
        :precondition (and
            (handempty)
            (on ?x ?y)
            (clear ?x)
        )
        :effect (and
            (not (on ?x ?y))
            (holding ?x)
            (not (handempty))
            (clear ?y)
            (not (clear ?x))
        )
    )
)
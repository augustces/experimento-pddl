(define (domain gripper-strips)

    (:requirements :typing :negative-preconditions)

    (:types
        room
        ball
        gripper
    )

    (:predicates
        (at-robby ?r - room)
        (at ?b - ball ?r - room)
        (free ?g - gripper)
        (carry ?b - ball ?g - gripper)
    )

    (:action move
        :parameters (?x - room ?y - room)
        :precondition
            (at-robby ?x)
        :effect (and
            (at-robby ?y)
            (not (at-robby ?x))
        )
    )

    (:action pick
        :parameters (?b - ball ?r - room ?g - gripper)
        :precondition (and
            (at ?b ?r)
            (at-robby ?r)
            (free ?g)
        )
        :effect (and
            (carry ?b ?g )
            (not (at ?b ?r))
            (not (free ?g))
        )
    )

    (:action drop
        :parameters (?b - ball ?r - room ?g - gripper)
        :precondition (and
            (carry ?b ?g)
            (at-robby ?r)
        )
        :effect (and
            (at ?b ?r)
            (free ?g)
            (not (carry ?b ?g))
        )
    )
)
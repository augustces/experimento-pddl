(define (domain gripper)

    (:requirements :typing :negative-preconditions)

    (:types
        room
        ball
        gripper
    )

    (:predicates
        (robot-at ?r - room)
        (ball-at ?b - ball ?r - room)
        (gripper-free ?g - gripper)
        (gripper-holding ?g - gripper ?b - ball)
    )

    (:action move
        :parameters (?x - room ?y - room)
        :precondition
            (robot-at ?x)
        :effect (and
            (robot-at ?y)
            (not (robot-at ?x))
        )
    )

    (:action pick
        :parameters (?b - ball ?r - room ?g - gripper)
        :precondition (and
            (ball-at ?b ?r)
            (robot-at ?r)
            (gripper-free ?g)
        )
        :effect (and
            (gripper-holding ?g ?b)
            (not (ball-at ?b ?r))
            (not (gripper-free ?g))
        )
    )

    (:action drop
        :parameters (?b - ball ?r - room ?g - gripper)
        :precondition (and
            (gripper-holding ?g ?b)
            (robot-at ?r)
        )
        :effect (and
            (ball-at ?b ?r)
            (gripper-free ?g)
            (not (gripper-holding ?g ?b))
        )
    )
)
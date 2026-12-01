(define (domain gripper)
  (:requirements :strips :typing)

  (:types
    room
    ball
    gripper
  )

  (:predicates
    (at-robby ?r - room)
    (at ?b - ball ?r - room)
    (free ?g - gripper)
    (carry ?g - gripper ?b - ball)
  )

  (:action move
    :parameters (?x - room ?y - room)
    :precondition (and
      (at-robby ?x)
    )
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
      (carry ?g ?b)
      (not (at ?b ?r))
      (not (free ?g))
    )
  )

  (:action drop
    :parameters (?b - ball ?r - room ?g - gripper)
    :precondition (and
      (carry ?g ?b)
      (at-robby ?r)
    )
    :effect (and
      (at ?b ?r)
      (free ?g)
      (not (carry ?g ?b))
    )
  )
)
```[cite: 1]
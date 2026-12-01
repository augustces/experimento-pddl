(define (domain gripper)
  (:requirements :strips :typing)

  (:types
    sala bola garra
  )

  (:predicates
    (robo-em ?r - sala)
    (bola-em ?b - bola ?r - sala)
    (clear ?g - garra)
    (holding ?g - garra ?b - bola)
  )

  (:action mover
    :parameters (?x - sala ?y - sala)
    :precondition (robo-em ?x)
    :effect (and
      (robo-em ?y)
      (not (robo-em ?x))
    )
  )

  (:action pegar
    :parameters (?b - bola ?r - sala ?g - garra)
    :precondition (and
      (bola-em ?b ?r)
      (robo-em ?r)
      (clear ?g)
    )
    :effect (and
      (holding ?g ?b)
      (not (bola-em ?b ?r))
      (not (clear ?g))
    )
  )

  (:action put-down
    :parameters (?b - bola ?r - sala ?g - garra)
    :precondition (and
      (holding ?g ?b)
      (robo-em ?r)
    )
    :effect (and
      (bola-em ?b ?r)
      (clear ?g)
      (not (holding ?g ?b))
    )
  )
)
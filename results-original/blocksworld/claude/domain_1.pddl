(define (domain blocksworld)
  (:requirements :strips :typing :negative-preconditions)

  (:types block)

  (:predicates
    (on ?x - block ?y - block)   ; x está sobre y
    (ontable ?x - block)         ; x está sobre a mesa
    (clear ?x - block)              ; não há block sobre x
    (handempty)                   ; a garra não segura nenhum block
    (holding ?x - block)          ; a garra segura x
  )

  (:action pick-up
    :parameters (?x - block)
    :precondition (and (ontable ?x)
                       (clear ?x)
                       (handempty))
    :effect (and (not (ontable ?x))
                 (not (clear ?x))
                 (holding ?x)
                 (not (handempty)))
  )

  (:action put-down
    :parameters (?x - block)
    :precondition (holding ?x)
    :effect (and (not (holding ?x))
                 (ontable ?x)
                 (clear ?x)
                 (handempty))
  )

  (:action stack
    :parameters (?x - block ?y - block)
    :precondition (and (holding ?x)
                       (clear ?y)
                       (not (= ?x ?y)))
    :effect (and (not (holding ?x))
                 (on ?x ?y)
                 (clear ?x)
                 (not (clear ?y))
                 (handempty))
  )

  (:action unstack
    :parameters (?x - block ?y - block)
    :precondition (and (handempty)
                       (on ?x ?y)
                       (clear ?x))
    :effect (and (not (on ?x ?y))
                 (holding ?x)
                 (not (handempty))
                 (clear ?y)
                 (not (clear ?x)))
  )
)
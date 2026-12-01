(define (domain blocksworld)
  (:requirements :strips :typing :equality :negative-preconditions)

  (:types block)

  (:predicates
    (sobre ?x - block ?y - block)   ; x está sobre y
    (on ?x - block)         ; x está sobre a mesa
    (clear ?x - block)              ; não há block sobre x
    (handempty)                   ; a garra não segura nenhum block
    (holding ?x - block)          ; a garra segura x
  )

  (:action pegar
    :parameters (?x - block)
    :precondition (and (on ?x)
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

  (:action empilhar
    :parameters (?x - block ?y - block)
    :precondition (and (holding ?x)
                       (clear ?y)
                       (not (= ?x ?y)))
    :effect (and (not (holding ?x))
                 (sobre ?x ?y)
                 (clear ?x)
                 (not (clear ?y))
                 (handempty))
  )

  (:action desempilhar
    :parameters (?x - block ?y - block)
    :precondition (and (handempty)
                       (sobre ?x ?y)
                       (clear ?x))
    :effect (and (not (sobre ?x ?y))
                 (holding ?x)
                 (not (handempty))
                 (clear ?y)
                 (not (clear ?x)))
  )
)
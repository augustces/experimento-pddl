(define (domain logistics-strips)
  (:requirements :strips :typing)

  (:types
    city loc obj vehicle
    airport - loc
    truck airplane - vehicle
  )

  (:predicates
    (at ?x - (either obj vehicle) ?l - loc)
    (in ?x - obj ?v - vehicle)
    (in-city ?l - loc ?k - city)
  )

  (:action LOAD-TRUCK
    :parameters (?x - obj ?c - truck ?l - loc)
    :precondition (and
      (at ?c ?l)
      (at ?x ?l)
    )
    :effect (and
      (not (at ?x ?l))
      (in ?x ?c)
    )
  )

  (:action LOAD-AIRPLANE
    :parameters (?x - obj ?a - airplane ?l - loc)
    :precondition (and
      (at ?x ?l)
      (at ?a ?l)
    )
    :effect (and
      (not (at ?x ?l))
      (in ?x ?a)
    )
  )

  (:action UNLOAD-TRUCK
    :parameters (?x - obj ?c - truck ?l - loc)
    :precondition (and
      (at ?c ?l)
      (in ?x ?c)
    )
    :effect (and
      (not (in ?x ?c))
      (at ?x ?l)
    )
  )

  (:action UNLOAD-AIRPLANE
    :parameters (?x - obj ?a - airplane ?l - loc)
    :precondition (and
      (in ?x ?a)
      (at ?a ?l)
    )
    :effect (and
      (not (in ?x ?a))
      (at ?x ?l)
    )
  )

  (:action DRIVE-TRUCK
    :parameters (?c - truck ?x - loc ?y - loc ?k - city)
    :precondition (and
      (at ?c ?x)
      (in-city ?x ?k)
      (in-city ?y ?k)
    )
    :effect (and
      (not (at ?c ?x))
      (at ?c ?y)
    )
  )

  (:action FLY-AIRPLANE
    :parameters (?a - airplane ?x - airport ?y - airport)
    :precondition (at ?a ?x)
    :effect (and
      (not (at ?a ?x))
      (at ?a ?y)
    )
  )
)
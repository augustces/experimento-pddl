(define (domain logistics)
  (:requirements :strips :typing)

  (:types
    city
    location
    locatable
    airport - location
    obj - locatable
    vehicle - locatable
    truck airplane - vehicle
  )

  (:predicates
    (at ?x - locatable ?l - location)
    (in ?o - obj ?v - vehicle)
    (in-city ?l - location ?c - city)
  )

  (:action load-truck
    :parameters (?x - obj ?c - truck ?l - location)
    :precondition (and
      (at ?c ?l)
      (at ?x ?l)
    )
    :effect (and
      (not (at ?x ?l))
      (in ?x ?c)
    )
  )

  (:action load-airplane
    :parameters (?x - obj ?a - airplane ?l - location)
    :precondition (and
      (at ?x ?l)
      (at ?a ?l)
    )
    :effect (and
      (not (at ?x ?l))
      (in ?x ?a)
    )
  )

  (:action unload-truck
    :parameters (?x - obj ?c - truck ?l - location)
    :precondition (and
      (at ?c ?l)
      (in ?x ?c)
    )
    :effect (and
      (not (in ?x ?c))
      (at ?x ?l)
    )
  )

  (:action unload-airplane
    :parameters (?x - obj ?a - airplane ?l - location)
    :precondition (and
      (in ?x ?a)
      (at ?a ?l)
    )
    :effect (and
      (not (in ?x ?a))
      (at ?x ?l)
    )
  )

  (:action drive-truck
    :parameters (?c - truck ?x - location ?y - location ?k - city)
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

  (:action fly-airplane
    :parameters (?a - airplane ?x - airport ?y - airport)
    :precondition (and
      (at ?a ?x)
    )
    :effect (and
      (not (at ?a ?x))
      (at ?a ?y)
    )
  )
)
```[cite: 3]
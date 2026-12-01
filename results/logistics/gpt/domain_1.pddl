(define (domain logistics-strips)

    (:requirements :typing)

    (:types
        obj
        truck
        airplane
        location
        city
        airport - location
    )

    (:predicates
        (at ?x - (either obj truck airplane) ?l - location)
        (in ?x - obj ?v - (either truck airplane))
        (in-city ?l - location ?c - city)
    )

    (:action LOAD-TRUCK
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

    (:action LOAD-AIRPLANE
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

    (:action UNLOAD-TRUCK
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

    (:action UNLOAD-AIRPLANE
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

    (:action DRIVE-TRUCK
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

    (:action FLY-AIRPLANE
        :parameters (?a - airplane ?x - airport ?y - airport)
        :precondition
            (at ?a ?x)
        :effect (and
            (not (at ?a ?x))
            (at ?a ?y)
        )
    )
)
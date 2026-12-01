(define (domain logistics)

    (:requirements :typing)

    (:types
        object
        truck
        airplane
        location
        city
        airport - location
    )

    (:predicates
        (at ?x - (either object truck airplane) ?l - location)
        (in ?x - object ?v - (either truck airplane))
        (in-city ?l - location ?c - city)
    )

    (:action load-truck
        :parameters (?x - object ?c - truck ?l - location)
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
        :parameters (?x - object ?a - airplane ?l - location)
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
        :parameters (?x - object ?c - truck ?l - location)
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
        :parameters (?x - object ?a - airplane ?l - location)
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
        :precondition
            (at ?a ?x)
        :effect (and
            (not (at ?a ?x))
            (at ?a ?y)
        )
    )
)
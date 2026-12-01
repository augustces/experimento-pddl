(define (domain logistica)
  (:requirements :strips :typing)

  (:types
    cidade local objeto veiculo
    aeroporto - local
    caminhao aviao - veiculo
  )

  (:predicates
    (em ?x - (either objeto veiculo) ?l - local)
    (dentro ?x - objeto ?v - veiculo)
    (pertence ?l - local ?k - cidade)
  )

  (:action carregar-caminhao
    :parameters (?x - objeto ?c - caminhao ?l - local)
    :precondition (and
      (em ?c ?l)
      (em ?x ?l)
    )
    :effect (and
      (not (em ?x ?l))
      (dentro ?x ?c)
    )
  )

  (:action carregar-aviao
    :parameters (?x - objeto ?a - aviao ?l - local)
    :precondition (and
      (em ?x ?l)
      (em ?a ?l)
    )
    :effect (and
      (not (em ?x ?l))
      (dentro ?x ?a)
    )
  )

  (:action descarregar-caminhao
    :parameters (?x - objeto ?c - caminhao ?l - local)
    :precondition (and
      (em ?c ?l)
      (dentro ?x ?c)
    )
    :effect (and
      (not (dentro ?x ?c))
      (em ?x ?l)
    )
  )

  (:action descarregar-aviao
    :parameters (?x - objeto ?a - aviao ?l - local)
    :precondition (and
      (dentro ?x ?a)
      (em ?a ?l)
    )
    :effect (and
      (not (dentro ?x ?a))
      (em ?x ?l)
    )
  )

  (:action dirigir-caminhao
    :parameters (?c - caminhao ?x - local ?y - local ?k - cidade)
    :precondition (and
      (em ?c ?x)
      (pertence ?x ?k)
      (pertence ?y ?k)
    )
    :effect (and
      (not (em ?c ?x))
      (em ?c ?y)
    )
  )

  (:action voar-aviao
    :parameters (?a - aviao ?x - aeroporto ?y - aeroporto)
    :precondition (em ?a ?x)
    :effect (and
      (not (em ?a ?x))
      (em ?a ?y)
    )
  )
)
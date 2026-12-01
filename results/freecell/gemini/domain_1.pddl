(define (domain freecell)
  (:requirements :strips :typing)

  (:types
    card suit num
  )

  (:predicates
    (on ?x - card ?y - card)
    (bottomcol ?x - card)
    (clear ?x - card)
    (incell ?x - card)
    (home ?x - card)
    (cellspace ?n - num)
    (colspace ?n - num)
    (canstack ?x - card ?y - card)
    (suit ?x - card ?s - suit)
    (value ?x - card ?v - num)
    (successor ?n - num ?m - num)
  )

  (:action move
    :parameters (?x - card ?y - card ?z - card)
    :precondition (and
      (clear ?x)
      (on ?x ?y)
      (clear ?z)
      (canstack ?x ?z)
    )
    :effect (and
      (not (on ?x ?y))
      (on ?x ?z)
      (clear ?y)
      (not (clear ?z))
    )
  )

  (:action move-b
    :parameters (?x - card ?z - card ?cells - num ?cols - num)
    :precondition (and
      (clear ?x)
      (bottomcol ?x)
      (clear ?z)
      (canstack ?x ?z)
      (colspace ?cols)
      (successor ?cols ?cells)
    )
    :effect (and
      (not (bottomcol ?x))
      (on ?x ?z)
      (not (clear ?z))
      (colspace ?cells)
      (not (colspace ?cols))
    )
  )

  (:action sendtofree
    :parameters (?x - card ?y - card ?cells - num ?ncells - num)
    :precondition (and
      (clear ?x)
      (on ?x ?y)
      (cellspace ?cells)
      (successor ?cells ?ncells)
    )
    :effect (and
      (not (on ?x ?y))
      (not (clear ?x))
      (incell ?x)
      (clear ?y)
      (cellspace ?ncells)
      (not (cellspace ?cells))
    )
  )

  (:action sendtofree-b
    :parameters (?x - card ?cells - num ?ncells - num ?cols - num ?ncols - num)
    :precondition (and
      (clear ?x)
      (bottomcol ?x)
      (cellspace ?cells)
      (successor ?cells ?ncells)
      (colspace ?cols)
      (successor ?ncols ?cols)
    )
    :effect (and
      (not (bottomcol ?x))
      (not (clear ?x))
      (incell ?x)
      (cellspace ?ncells)
      (not (cellspace ?cells))
      (colspace ?ncols)
      (not (colspace ?cols))
    )
  )

  (:action sendtonewcol
    :parameters (?x - card ?y - card ?cols - num ?ncols - num)
    :precondition (and
      (clear ?x)
      (on ?x ?y)
      (colspace ?cols)
      (successor ?cols ?ncols)
    )
    :effect (and
      (not (on ?x ?y))
      (bottomcol ?x)
      (clear ?y)
      (colspace ?ncols)
      (not (colspace ?cols))
    )
  )

  (:action sendtohome
    :parameters (?x - card ?vx - num ?y - card ?h - card ?vh - num ?s - suit)
    :precondition (and
      (clear ?x)
      (on ?x ?y)
      (home ?h)
      (suit ?x ?s)
      (suit ?h ?s)
      (value ?x ?vx)
      (value ?h ?vh)
      (successor ?vx ?vh)
    )
    :effect (and
      (not (on ?x ?y))
      (home ?x)
      (not (home ?h))
      (clear ?y)
      (not (clear ?x))
    )
  )

  (:action sendtohome-b
    :parameters (?x - card ?vx - num ?h - card ?vh - num ?s - suit ?cols - num ?ncols - num)
    :precondition (and
      (clear ?x)
      (bottomcol ?x)
      (home ?h)
      (suit ?x ?s)
      (suit ?h ?s)
      (value ?x ?vx)
      (value ?h ?vh)
      (successor ?vx ?vh)
      (colspace ?cols)
      (successor ?ncols ?cols)
    )
    :effect (and
      (not (bottomcol ?x))
      (home ?x)
      (not (home ?h))
      (not (clear ?x))
      (colspace ?ncols)
      (not (colspace ?cols))
    )
  )

  (:action homefromfreecell
    :parameters (?x - card ?vx - num ?h - card ?vh - num ?s - suit ?cells - num ?ncells - num)
    :precondition (and
      (incell ?x)
      (home ?h)
      (suit ?x ?s)
      (suit ?h ?s)
      (value ?x ?vx)
      (value ?h ?vh)
      (successor ?vx ?vh)
      (cellspace ?cells)
      (successor ?ncells ?cells)
    )
    :effect (and
      (not (incell ?x))
      (home ?x)
      (not (home ?h))
      (cellspace ?ncells)
      (not (cellspace ?cells))
    )
  )

  (:action colfromfreecell
    :parameters (?x - card ?z - card ?cells - num ?ncells - num)
    :precondition (and
      (incell ?x)
      (clear ?z)
      (canstack ?x ?z)
      (cellspace ?cells)
      (successor ?ncells ?cells)
    )
    :effect (and
      (not (incell ?x))
      (on ?x ?z)
      (clear ?x)
      (not (clear ?z))
      (cellspace ?ncells)
      (not (cellspace ?cells))
    )
  )

  (:action newcolfromfreecell
    :parameters (?x - card ?cells - num ?ncells - num ?cols - num ?ncols - num)
    :precondition (and
      (incell ?x)
      (cellspace ?cells)
      (successor ?ncells ?cells)
      (colspace ?cols)
      (successor ?cols ?ncols)
    )
    :effect (and
      (not (incell ?x))
      (bottomcol ?x)
      (clear ?x)
      (cellspace ?ncells)
      (not (cellspace ?cells))
      (colspace ?ncols)
      (not (colspace ?cols))
    )
  )
)
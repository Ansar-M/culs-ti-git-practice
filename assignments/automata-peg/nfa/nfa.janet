# Task 2: from NFA to DFA.
# Self-check from assignments/automata-peg: janet nfa/test.janet
# Bonus self-check: janet nfa/test-epsilon.janet
#
# Choose your own representation of an NFA. `nfa->dfa` returns a DFA in
# your own task 1 representation, so it runs on the functions imported here.

(import ../dfa/dfa)

(defn- in-list? [val items]
  (not (nil? (index-of val items))))

(defn- normalize-set [states]
  (def unique @[])
  (each s states
    (if (not (in-list? s unique))
      (array/push unique s)))
  (sort unique)
  (tuple ;unique))

(defn- move [nfa state-set byte]
  (def transitions (nfa :transitions))
  (def next-states @[])
  (each s state-set
    (def targets (get (get transitions s) byte))
    (if (not (nil? targets))
      (each t targets
        (array/push next-states t))))
  (normalize-set next-states))

(defn nfa-accepts?
  ```
  True when `nfa` accepts the string `input`, false otherwise. Track the
  set of states the NFA can be in. A byte outside the alphabet rejects.
  ```
  [nfa input]
  (var current (normalize-set [(nfa :start)]))
  (var ok true)
  (def alphabet (nfa :alphabet))
  (each byte input
    (if (not (in-list? byte alphabet))
      (do (set ok false) (break)))
    (set current (move nfa current byte)))
  (if ok
    (do
      (var accepted false)
      (def accepting (nfa :accepting))
      (each s current
        (if (in-list? s accepting)
          (set accepted true)))
      accepted)
    false))

(defn nfa->dfa
  ```
  The DFA that the subset construction builds from `nfa`: one state for
  each subset of NFA states reachable from the start, and no others.
  ```
  [nfa]
  (def start-set (normalize-set [(nfa :start)]))
  (def alphabet (nfa :alphabet))
  (def nfa-accepting (nfa :accepting))
  (def states @[start-set])
  (def worklist @[start-set])
  (def transitions @{})
  (def accepting @[])

  (while (> (length worklist) 0)
    (def current (array/pop worklist))
    (def row @{})
    (each sym alphabet
      (def next-set (move nfa current sym))
      (put row sym next-set)
      (if (not (in-list? next-set states))
        (do
          (array/push states next-set)
          (array/push worklist next-set))))
    (put transitions current row))

  (each subset states
    (var is-acc false)
    (each s subset
      (if (in-list? s nfa-accepting)
        (set is-acc true)))
    (if is-acc
      (array/push accepting subset)))

  {:states (tuple ;states)
   :alphabet alphabet
   :start start-set
   :accepting (tuple ;accepting)
   :transitions transitions})

# Words whose third symbol from the end is `a`, over {a, b}. The 4-state
# NFA from the spec: q0 loops on a and b, guesses the `a`, counts two more.
(def third-from-end-a
  {:states [:q0 :q1 :q2 :q3]
   :alphabet [97 98]
   :start :q0
   :accepting [:q3]
   :transitions {:q0 {97 [:q0 :q1] 98 [:q0]}
                 :q1 {97 [:q2]     98 [:q2]}
                 :q2 {97 [:q3]     98 [:q3]}
                 :q3 {}}})

# Words that end with `ab`, over {a, b}. The 3-state NFA from the spec.
(def ends-with-ab-nfa
  {:states [:p0 :p1 :p2]
   :alphabet [97 98]
   :start :p0
   :accepting [:p2]
   :transitions {:p0 {97 [:p0 :p1] 98 [:p0]}
                 :p1 {98 [:p2]}
                 :p2 {}}})

# Bonus: ε-NFAs for a*b* and for a+ | b+, over {a, b}.
(def a-star-b-star nil) # TODO (bonus)
(def a-plus-or-b-plus nil) # TODO (bonus)

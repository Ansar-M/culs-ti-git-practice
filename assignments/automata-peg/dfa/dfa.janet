# Task 1: deterministic finite automata.
# Self-check from assignments/automata-peg: janet dfa/test.janet
#
# Choose your own representation of a DFA. The tests only call the three
# functions below and read the four example automata by name.

(defn- in-list? [val items]
  (not (nil? (index-of val items))))

(defn accepts?
  ```
  True when `dfa` accepts the string `input`, false otherwise. A byte
  outside the alphabet, or a missing transition, rejects: never an error.
  ```
  [dfa input]
  (var state (dfa :start))
  (var ok true)
  (def alphabet (dfa :alphabet))
  (def transitions (dfa :transitions))
  (each byte input
    (if (not (in-list? byte alphabet))
      (do (set ok false) (break)))
    (def next-state (get (get transitions state) byte))
    (if (nil? next-state)
      (do (set ok false) (break)))
    (set state next-state))
  (if ok
    (in-list? state (dfa :accepting))
    false))

(defn complete?
  "True when `dfa` has a transition for every state and every symbol of its alphabet."
  [dfa]
  (var ok true)
  (def alphabet (dfa :alphabet))
  (def transitions (dfa :transitions))
  (each state (dfa :states)
    (def row (get transitions state))
    (each sym alphabet
      (if (nil? (get row sym))
        (set ok false))))
  ok)

(defn state-count
  "The number of states of `dfa`."
  [dfa]
  (length (dfa :states)))

# Even number of `a`s, over {a, b}. Minimal and complete.
(def even-as
  {:states [:even :odd]
   :alphabet [97 98]
   :start :even
   :accepting [:even]
   :transitions {:even {97 :odd  98 :even}
                 :odd  {97 :even 98 :odd}}})

# Binary numbers divisible by 3, over {0, 1}. Minimal and complete.
(def div-by-3
  {:states [:r0 :r1 :r2]
   :alphabet [48 49]
   :start :r0
   :accepting [:r0]
   :transitions {:r0 {48 :r0 49 :r1}
                 :r1 {48 :r2 49 :r0}
                 :r2 {48 :r1 49 :r2}}})

# Words that end with `ab`, over {a, b}. Minimal and complete.
(def ends-with-ab
  {:states [:start :a :ab]
   :alphabet [97 98]
   :start :start
   :accepting [:ab]
   :transitions {:start {97 :a 98 :start}
                 :a     {97 :a 98 :ab}
                 :ab    {97 :a 98 :start}}})

# Exactly the word `ab`, over {a, b}, with no dead state, so incomplete.
(def exactly-ab
  {:states [:q0 :q1 :q2]
   :alphabet [97 98]
   :start :q0
   :accepting [:q2]
   :transitions {:q0 {97 :q1}
                 :q1 {98 :q2}
                 :q2 {}}})

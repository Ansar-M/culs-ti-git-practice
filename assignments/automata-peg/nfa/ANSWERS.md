# Task 2: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write an NFA, and how is a DFA state named after a set of NFA states? Did you have to change task 1 for it?

   Answer: An NFA uses the same 5 key struct as a DFA, except each transition leads to a tuple of next states instead of one state. In nfa->dfa, each DFA state is a sorted tuple of NFA states (like [:q0 :q1]), because Janet tuples with the same elements work as equal table keys. I didn't have to change task 1

2. An NFA with n states can need a DFA with up to 2ⁿ states. Why exactly 2ⁿ, and why is that an upper bound?

   Answer: Each DFA state is a subset of the n NFA states. Each n states is either in the subset or not, which gives 2^n possible subsets. It's an upper bound because many subsets are unreachable from the start, so the real DFA is smaller

3. Why does `third-from-end-a` need all 8 states, so that no smaller DFA exists? Hint: what must the DFA remember about the last three symbols? Find two words that end in different states and a suffix that tells them apart.

   Answer: The DFA has to remember the last 3 symbols to know if the 3'rd from the end is a. For example, "aab" and "bab" end in different states: with suffix "", "aab" is accepted and "bab" is rejected. Any two different 3-letter endings can be separated by adding 0, 1, or 2 "b"s

4. Your construction builds only reachable subsets. For `third-from-end-a`, how many of the 16 subsets of {q0, q1, q2, q3} are never reached, and why do all reached ones contain q0?

   Answer: 8 from 16 subsets are never reached. Every reachable subset contains q0 because we start in {q0} and q0 has loops to itself on both a and b, so q0 never leaves the active set

5. Bonus only: what is the ε-closure, and where in `nfa-accepts?` and `nfa->dfa` did you have to apply it?

   Answer:

Sources and help used (if any): Gemini for explaining

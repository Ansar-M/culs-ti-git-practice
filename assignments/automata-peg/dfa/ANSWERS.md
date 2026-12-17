# Task 1: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write Q, Σ, δ, q₀ and F? Why did you choose it?

   Answer: I put everything in one struct with 5 keys
   :states (Q), :alphabet (Σ), :transitions (δ), :start (q₀) and :accepting (F). It's simple to read, works like the parity lab and makes it easy to build new DFA in task 2.

3. Why is the empty word accepted by `even-as` and `div-by-3`? Which state does your automaton end in on it?

   Answer: The empty word has 0 a's because 0 is even and counts as 0 in binary and divisible by 3. With no input, the automaton doesn't move and stays in its start state (:even and :r0), which are both accepting

4. `exactly-ab` is incomplete. Add the missing dead state on paper. Which transitions lead to it? Compare two choices for a byte outside Σ: rejecting it, as `accepts?` must, or raising an error. Why is rejecting consistent with the definition of a language over Σ?

   Answer: If we add :dead, these transitions go to it: :q0 on b, :q1 on a, :q2 on a and b, and :dead loops to itself on a and b. Raising an error treats bad input as a bug, while returning false just says "this word is not in the language". Since a language over Σ only contains words made of symbols from Σ, any word with a foreign symbol doesn't belong to it and should be rejected

5. Why can `div-by-3` not have fewer than 3 states? Give, for each pair of its states, a word that is accepted from one state and rejected from the other.

   Answer: Because there are 3 remainders mod 3 (0, 1, 2) and each one behaves differently:

:r0 vs :r1: "" is accepted from :r0, rejected from :r1.
:r0 vs :r2: "" is accepted from :r0, rejected from :r2.
:r1 vs :r2: "1" is accepted from :r1 (gives 3, mod 3 = 0), rejected from :r2 (gives 5, mod 3 = 2)

Sources and help used (if any): Gemini for explanations and checking

# Task 3: answers

Answer in a few sentences each, in your own words.

1. Is the set of valid command lines a regular language? Argue why or why not. If it is, why is a PEG still a good tool for this task?

   Answer: Is the set of valid command lines a regular language? Argue why or why not. If it is, why is a PEG still a good tool for this task?

Answer: Yes, there are no nested brackets or infinite counting, just fixed keywords, digits and simple repeats. A PEG is still better than a DFA because a DFA only says true or false, while a PEG also extracts the data into a dict.

2. `add Pay rent due 2026-02-31` parses, but there is no 31 February. Is that a problem of syntax or of semantics? Where would you check it, and why not in the grammar?

   Answer: It's a semantics problem not syntax, because 2026-02-31 still fits YYYY-MM-DD. Better to check real calendar dates in normal code after parsing, so the grammar stays simple

3. What happens with `for 1h30m` if DURATION tries `Nh` before `NhMm`? Explain it with how ordered choice and the full-line match work.

   Answer: Nh matches 1h first and stops there without trying NhMm. Then 30m is left over, -1 fails and parse returns nil

4. A context-free grammar can be ambiguous: one string, two parse trees. Why can a PEG never return two different results for one input? What does it give up in exchange?

   Answer: PEG choice (+ a b) always picks the first branch that works and never looks for a second one. In exchange, rule order matters a shorter rule first can block a longer valid match

Sources and help used (if any):

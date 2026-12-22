# FIX-RT-NoPatchRuleByDiagonalizationPartIV~2: red-team round 2 repaired

Two passes reviewed head ee9eeb7. Pass a ("needs changes") raised one finding (F01, P2), one small correction (C01) and two format notes (N01, N02). Pass b ("accepted") raised one small correction (C01) and one format note (N01), the same note as pass a's N01. All are applied, and none is disputed. No statement, Lean type, *Needs:* line, section id or Lean name changed.

## RT-NoPatchRuleByDiagonalizationPartIV~2a/F01 (P2) — applied

The finding holds. In the cached extraction of D/DSLRealize.lean at 25d68c0, the module docstring (OAI26lib, DSLRealize.lean extraction, lines 996–1000) has the clause of the Layer 5 opening in the same order, with three words exchanged. The section docstring "Grid constraints" (lines 1306–1312) matches the Layer 6 opening and the Comparison of 6.1. The filed §6 Comparison carried that same wording.

Changes:

- **Layer 5 opening.** "A derivation becomes a finite family of local equations with exactly one solution at each input." → "Each step of a derivation of cost k sets one of k unknowns equal to a Boolean function of earlier unknowns, inputs and constants, the unknowns a shorter derivation leaves over being set to 0; at every input the run …, followed by these zeros, is then the only solution (5.2)." The next sentence now begins "In an equation system (5.1)", so that it does not read as a claim about the systems of 5.2.
- **Layer 6 opening.** "rows carry bits, columns carry words, and each condition involves one row and one column" → each a ∈ α gets a bit ρ_a(i) per row and a word κ_a(j) per column; the sets C_ij are the only conditions; the assignments meeting them are exactly those of the elements (6.1, 6.2).
- **Comparison of 6.1.** Now reads: "BooleanCircuitsAndBitArithmetic §3.4 tests each cell of a run together with the d cells it reads; here a condition C_ij concerns the bit of the single row i and the word of the single column j."

Pattern check. The round-1 repair did not compare SoupFast, SoupCalculus or DSLRealize. I set the remaining library header comments beside the README:

- **SoupFast and SoupCalculus** (module docstrings) against the Layer 4 opening and 4.5: no shared run beyond technical terms ("emission calculus" does not occur in the README).
- **DSLRealize declaration docstrings** (`WirePlan`, `Codec.Fast.realize`, `RealizationLoom`) against 5.1, 5.3 and 6.1: these sections are definitions and statements in the roadmap's own notation, with no shared clause.
- **DSLLift** (module docstring and the "Argument" comment) against the Layer 7 opening and the route of 7.2. The Layer 7 opening ("A test is forced by agreement, in every pair of columns, with the accepted rows of a table once helper columns record the arguments of every step …") had the same clauses as that docstring ("validity … forced just from pairwise agreement with valid inputs", "one helper column records the inputs of each gate"), with words exchanged. I rewrote it from 7.2 and 7.3, including their hypotheses: rows built on codes, q ≥ r, at least one column, and k ≥ 1 for 7.3. In the route of 7.2, "the helper column of a step records its arguments" → "the column of a step holds the values of its arguments", the wording of 7.2's own Comparison.

## RT-NoPatchRuleByDiagonalizationPartIV~2a/C01 (small correction) — applied

Confirmed at BooleanCircuitsAndBitArithmetic 9cb6560. Its §5.5 states negation modulo 2^w (needing `BitVec.neg_eq_not_add`), the signed comparison and addition modulo 2^w. Subtraction appears only in its source parenthesis; the subtraction it states is §5.2, with a borrow.

In the route of 3.2: "the route of the two's-complement subtraction of BooleanCircuitsAndBitArithmetic §5.5" → "the complement-and-add route behind the negation and the addition of BooleanCircuitsAndBitArithmetic §5.5". This is a comparison only; the *Needs:* line is unchanged.

## RT-NoPatchRuleByDiagonalizationPartIV~2a/N01, RT-NoPatchRuleByDiagonalizationPartIV~2b/N01 (format note) — applied

The 149-character last line of the module docstring of `Suggested.lean` is broken after "the Checks." No line of the file now exceeds 100 characters.

## RT-NoPatchRuleByDiagonalizationPartIV~2a/N02 (format note) — applied

5.1 and 6.1 now read "Defined in OAI26lib at D/DSLRealize.lean (…)". These are the two sections whose route is "a definition" alone. The Conventions bullet "Reading the library" adds: "Defined in OAI26lib at …" names the declarations that define the object of a section that is a definition. 7.1 keeps "Proved", since it has one property.

## RT-NoPatchRuleByDiagonalizationPartIV~2b/C01 (small correction) — applied

Confirmed. The library's `WirePlan.query` (OAI26lib, DSLRealize.lean extraction, line 1394) gives the λ-slot of column j ≥ b the reference `.inl false`, the constant 0. Under the old wording "(0 if j ≥ b)", that bit had no reference, so nothing constrained it. In the computed example of 6.2 (b = 1, columns 1–7), each consistent row assignment would then have 2^7 = 128 column assignments instead of 1.

In the route of 6.2: "the output λ_j (0 if j ≥ b)" → "the output λ_j (for j ≥ b, a bit whose reference is the constant 0)". The row of the constant 0 then forces that bit to 0. The Checks of 6.2 (3 row assignments, each with 1 column assignment; values 0 and 1) hold as written.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Layer 5 opening | derivation of cost 2 with the one step ¬u₀ on {0, 1}¹; k = 0 | solutions at u = 0: only (1, 0); at u = 1: only (0, 0), the run followed by the zero; k = 0: the empty tuple, one solution (machine-checked) | holds | new text |
| Layer 5, "In an equation system (5.1) the unknowns may refer to one another in any way" | t₀ = ¬t₀ and t₀ = t₀ of the Check of 5.1 | 0 and 2 solutions, so neither is a system; the systems of 5.2 refer only to earlier unknowns | consistent with 5.1 and its Check | scoped to 5.1 |
| Layer 6 opening | example of 6.2; the same with the condition on ∗ dropped; α empty | 3 consistent assignments = #α; without ∗, 4 ≠ 3; α empty: none | holds (the clause rests on the third condition of 6.1) | new text |
| Layer 7 opening | Ξ = {0, 1}², R = x₀ ∧ x₁ in 1 step, q = 4; parity of 3 bits in 2 steps, q = 4; the non-code 000 of the Check "Rows over codes"; one-point Ξ, no bit, k = 0 | 64 rows, exactly one agrees: x = (1, 1), y = 1100 = H(x); 2048 rows, 4 agree, 0 disagreements with "R(x) and H(x) = y" (machine-checked); 000 agrees but is excluded by "the code of some x"; the empty row agrees vacuously, excluded by "at least one column" | holds | new text |
| 7.2 route clause | the induction step as written in 7.2 | the column of step l holds H(t)_l, the argument values at t: same content | holds | reworded |
| 6.1 Comparison | BooleanCircuitsAndBitArithmetic §3.4 at 9cb6560 | there a cell check reads (d + 1)q bits, the cell and its d arguments; here C_ij ⊆ {0, 1} × W, one row bit and one column word | true | reworded |
| 6.2 route, the λ-slot for j ≥ b | example of 6.2 (b = 1, 8 columns, 12 rows) | the reference to the constant-0 row forces the bit: 1 column assignment per consistent row assignment, against 2^7 = 128 when unreferenced; library `query` gives `.inl false` | holds | corrected |
| 3.2 route, comparison pointer | n = 3, x = 5, y = 3 | ¬y mod 8 = 4, 5 + 4 + 1 = 10 ≡ 2 = x − y; complement n gates + addition 2n = 3n = 9 | holds | pointer corrected |
| Conventions, "Defined in" | 5.1, 6.1 (route "a definition"); 7.1 (a definition with a property) | two sections changed; 7.1 keeps "Proved" | consistent | new sentence |

## Supplier citations of the changed sections

No *Needs:* line changed. The citations in the changed prose:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 (route, comparison) | BooleanCircuitsAndBitArithmetic §5.5 | yes (9cb6560) | yes | negation as complement plus one (`BitVec.neg_eq_not_add`) and addition modulo 2^w; comparison only |
| 6.1 (Comparison) | BooleanCircuitsAndBitArithmetic §3.4 | yes (9cb6560) | yes | cell-by-cell checking with d arguments per cell; comparison only |
| 6.1 (Comparison) | BooleanCircuitsAndBitArithmetic §3.1 | yes (9cb6560) | yes | unchanged sentence |
| Layer 6 opening | NoPatchRuleByDiagonalizationPartII §5.2 | yes (43e69c7) | yes | unchanged clause: grids are panels |

## Checks run

- **Elaboration.** I ran `lake env lean` on `packages/NoPatchRuleByDiagonalizationPartIV/Suggested.lean` from the content checkout. It exits 0 with 6 warnings "declaration uses `sorry`", at lines 146, 276, 304, 329, 371 and 399 (the six headline theorems), and no error. Only Mathlib is imported.
- **`#check @`.** A scratch copy with `#check @` for all 38 declarations elaborates without error. Compared whitespace-normalised, 38 of 38 elaborated types equal the worker's record. Only a docstring line changed.
- **Dependency check** (the brief's command):

      depcheck: 80 roadmaps, 295 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. The merge order given to this job already places the roadmap at #550, right after NoPatchRuleByDiagonalizationPartII (#549).
- **Sections check** (the brief's command):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalization (#7807 at 665c444); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7)
      sections: 0 finding(s) against 73ccc8611565 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- There were no gate failures to repair.

## For the maintainer

- **Names other roadmaps cite.** No section id, layer id or Lean name changed. `additions.json` stays empty, and `design/plan.json`, `metadata.toml` and `sources.toml` are untouched.
- **DSLRealize.lean.** Pass b could not read it through the sources service. The worker's cache holds an extraction of its GitHub page at 25d68c0, and the locators of 5.1–6.2 can be checked there. The two docstrings named in F01 are at lines 996–1000 and 1306–1312 of that extraction.
- **No source fetched.** Every file compared was already in the cache.

## Beyond the filed text

- The Conventions sentence on "Defined in OAI26lib at …".
- The rewritten openings of Layers 5, 6 and 7 restate 5.1–5.2, 6.1–6.2 and 7.2–7.3 and add nothing to them.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §3, Route (b), "x − y = x + (−y − 1) + 1, the route of BCBA §5(e)" | 3.2, Route | corrected: RT-NoPatchRuleByDiagonalizationPartIV~2a/C01. Filed: "the route of BCBA §5(e)"; now "the complement-and-add route behind the negation and the addition of BooleanCircuitsAndBitArithmetic §5.5", the same section, which states no subtraction. |
| Scope, "a derivation is a system of equations with exactly one solution (§5)" | Layer 5 opening | reworded (RT-NoPatchRuleByDiagonalizationPartIV~2a/F01); same content, written from 5.1 and 5.2 |
| Scope, "laid on a grid, a fast weighted enumeration becomes a slab … (§6)" | Layer 6 opening | reworded (RT-NoPatchRuleByDiagonalizationPartIV~2a/F01); same content |
| §6, Comparison, "Unlike the cell-by-cell check of BCBA §3(d), rows carry bits and columns words, and each condition involves one row and one column" | 6.1, Comparison | reworded (RT-NoPatchRuleByDiagonalizationPartIV~2a/F01): the filed wording followed a header comment of the formal library; same comparison, with BooleanCircuitsAndBitArithmetic §3.4 |
| §6, Route (b), "the output λ_j (0 if j ≥ b)" | 6.2, Route | corrected: RT-NoPatchRuleByDiagonalizationPartIV~2b/C01. Filed: "the output λ_j (0 if j ≥ b)"; now "the output λ_j (for j ≥ b, a bit whose reference is the constant 0)", as the library's construction has it |
| Scope, "a test is forced by pairwise agreement with the accepted rows of a table with helper columns, hence by permissions read at short addresses (§7)" | Layer 7 opening | reworded (pattern of RT-NoPatchRuleByDiagonalizationPartIV~2a/F01); same content, now with the hypotheses of 7.2 and 7.3 |
| §7, Route (b), "y_0 records the values of the arguments" | 7.2, Route | reworded: "the column of a step holds the values of its arguments" |

## Doubts about the filed text

None. The two corrections above are recorded in their rows.

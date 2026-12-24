# Review of ExpanderGraphsPartII (pull request #8092 at 10aee75)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 100 changed lines since `d8f7601`. I checked the two added sections, 2.1 (unique neighbours and peeling) and 3.3 (unbalanced random bipartite expanders), and their seven Lean declarations: every statement, route and Check was recomputed by hand, three Checks of 2.1 were evaluated in Lean, and the parameters at which ArithmeticTensorProductFormulaPartVIII 5.1 and 5.2 use the sections were tested against the hypotheses. Accepted with no finding; two small corrections (Needs lines wider than what the sections use; the untouched layer guide) and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — The Needs lines of 2.1 and 3.3 list prerequisites the sections do not use, so both, and the consumer's 5.1 and 5.2 behind them, wait for unrelated targets

Work is scheduled from these lines. The Needs line of 3.3 (line 219) reads "2.1; 3.1; Mathlib `Nat.choose_le_pow_div`, `Real.exp`". Neither the statement nor the route of 3.3 uses the theorem of 3.1 or a declaration of it: the sample space of tuples `M : [r] → ([n] → [m])` is written out in 3.3 itself and in `unbalanced_bipartite_expanders_exist`, and 3.1 enters only as a comparison ("as in 3.1") and in the second Check. As written, 3.3 waits for `bipartite_vertex_expanders_exist`, the hardest target of the roadmap. The Needs line of 2.1 (line 102) cites Layer 1 as a whole; only the multidigraph of 1.1 and the distinct out-neighbours of 1.2 enter, and only in the comparison at `m = n`.

The smallest change: drop "3.1" from the Needs line of 3.3, and write "§§1.1 and 1.2" for "Layer 1" in that of 2.1.

## C02 — Untouched text: the Summary's guide to the layers (README lines 4–7) and the opening of Layer 2 (line 86) do not mention what 2.1 and 3.3 state

The guide describes Layer 2 as "the definition of vertex expansion" and Layer 3 as balanced bipartite and regular random graphs, so a reader of the opening does not learn that Layer 2 now proves the unique-neighbour inequality and the peeling matching, or that Layer 3 has an unbalanced existence theorem. A supplier addition leaves these lines alone; a separate pull request would add a clause to each.

## N01 — The route of 3.3 uses `C(n, s) ≤ (en/s)^s`, which needs `s^s/s! ≤ e^s` besides `Nat.choose_le_pow_div`; Mathlib has it as `Real.pow_div_factorial_le_exp` (`Mathlib/Analysis/Complex/Exponential.lean`), and the Needs line could name it.

## N02 — `unbalanced_bipartite_expanders_exist` writes the expansion condition out instead of `IsLeftExpander (fun p => M p.2 p.1) K A`; the two agree by `Iff.rfl`, and the predicate would show the README's "in the sense of 2.1" in the Lean.

## N03 — Untouched text: the route of 3.2 (README lines 139–197) is in `$…$` and `$$…$$` TeX; the house style is Unicode or code spans.

## Previous findings

- The previous review, at this same head, had no finding; its two small corrections and three format notes are the ones above, checked again independently and found to stand.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 `leftNeighbours`, `IsLeftExpander`, equivalence with `isBipartiteVertexExpander` at `m = n` | `n = m = 2`, `r = 1`, `E ≡ 0` (second Check) | singletons: 1 ≥ 1; `N([2])` has 1 < 2 elements (`decide`); with multiplicity 2 ≥ 2; `K < #s` ⇔ not `#s ≤ K` for natural K | true | none |
| 2.1 `nonuniqueCore` | first Check; third Check; `r = 0` | `{0}′ = {0}` and `univ′ = univ` by `decide`; `r = 0`: condition vacuous, `S′ = S` | `1 < count` ⇔ not unique, as count ≥ 1 | none |
| 2.1 (1) `card_nonuniqueCore_le` | first Check; third Check; `A < 0`; `r = 0` | 1 + 1 = 2 = r·1; 2 + 2 = 4 = r·2 and 1·2 ≤ 1·2; `A < 0`: left ≤ 0 ≤ right; `r = 0` forces `A·|S| ≤ 0` | true for every real A | none |
| 2.1 (2) `iterate_nonuniqueCore_eq_empty` | `|S| = 0`; `|S| = 5`; third Check (`A = r/2`); `A = r = 0` | `Nat.log 2 0 + 1 = 1`, `∅′ = ∅`; 5/2³ < 1; at `A = r/2` and at `A = 0`, `S′ = S` for ever | true; `A > 0` and `2r ≤ 3A` both needed | none |
| 2.1 (2) `injOn_of_peel` | `i` of round j, `i′` of round `j′ ≥ j`, equal ends; third-Check graph without `hJ` | two distinct edges of `S_j × [r]` at one vertex: count ≥ 2 ≠ 1; without `hJ`, `hpick` is vacuous and `pick ≡ 0` sends both vertices to one end | true; `hJ` needed | none |
| 3.3 `unbalanced_bipartite_expanders_exist` | first Check `n = K = 1`, `m = 16`, `r = 4`, `A = 2`; `r = 2`; `S = ∅` | 4e³ = 80.34 ≤ 85.33; bound 0.3138; exact failure 16/16⁴ = 2⁻¹²; `r = 2`: `1 ≤ A < 1` vacuous; `A·0 ≤ 0` | true | none |
| 3.3 route, union-bound term | general `s`; `t = 0` | `(en/s)^s·(em/(As))^(As)·(As/m)^(rs) = [e^(1+A)A^(r−A)·n·s^(r−A−1)/m^(r−A)]^s ≤ 3^(−s)`; `(AK)^(r−A) < m^(r−A)`; `d/dt t·ln(em/t) = ln(m/t) ≥ 0` | route complete | none |
| 3.3 second Check, against 3.1 | `m = n`, `A = r − 2`, `r = 7, 8` | hypothesis ⇔ `K ≤ n/(3e^(r−1)(r−2)²)`; r = 7: 30257 < 48225; r = 8: 118436 > 82270 | true from r = 8 | none |
| 3.3 at the consumer's parameters | `r = 16`, `A = 13`, `n ≥ 2^256`, `m ≥ n/2^101`, `K ≤ n/2^256` | `log₂(e^14·2197) = 31.3`; left ≤ `2^(−480.7)·n³`; `m³/3 ≥ 2^(−304.6)·n³`; 13 < 15 | hypotheses met | none |

- Downstream use: ArithmeticTensorProductFormulaPartVIII 5.1(a), a fan exists, 4 clauses: map `I × [16] → J` → 2.1's `E`; expansion 13 up to `sparse(I)` → `IsLeftExpander`; the parameter inequality → hypothesis of 3.3 (row above); existence → 3.3 (at least half of a nonempty space).
- Downstream use: 5.1(b) and 5.2, halving and the matching, 3 clauses: `next(a)` → `nonuniqueCore`; `13·|S′| ≤ 3·|S|` → `card_nonuniqueCore_le`; distinct ends → `injOn_of_peel`.
- No added section cites another roadmap, so there is no table of supplier citations. The consumer's five citations of ExpanderGraphsPartII §§2.1 and 3.3 resolve, and its supplier contract restates the two sections as they stand. The sections cite no source; each statement is derived in its route.
- Library declarations opened at the pin: `Nat.choose_le_pow_div` (`Mathlib/Data/Nat/Choose/Bounds.lean`), `Real.pow_div_factorial_le_exp` (`Mathlib/Analysis/Complex/Exponential.lean`); in this `Suggested.lean`, `isBipartiteVertexExpander`, `isBipartite_n_r_vleft`, `neighbourhoodOfSet`, `Ω`.
- Dependency check: `depcheck: 119 roadmaps, 535 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d8f7601b0c11 (CYCLE, UNRESOLVED and HELD block)`. The only automatic failures are the TeX scanners, on untouched lines of 3.2 (N03).
- Elaboration: `lake env lean` on `Suggested.lean` succeeds, 12 `sorry` warnings and nothing else. `#check` of the new theorems matches the README and no binder is lost. A one-tactic probe (`simp_all`, `linarith`, `aesop`) does not close `card_nonuniqueCore_le`.
- Record: 0 deletions; the three layers and their items stand; 2.1 and 3.3 are the next free ids at the ends of Layers 2 and 3; nothing changes outside the three folders of the pull request. The description states the supplier additions as the head has them.
- Filed text: none found.

Overlap check: read ExpanderGraphs, ExpanderConstructions, ExpanderCodes, DirectedMatrixTreeAndBEST (main) and ExpanderWalksAndCodes (open); ExpanderConstructions and ExpanderWalksAndCodes leave lossless expanders and unique-neighbour arguments outside their scope, and none states unique neighbours, peeling or unbalanced random bipartite expanders: nothing shared. Mathlib and Tau Ceti have none of them at the pins (the only "unique neighbour" hits in Tau Ceti concern Hasse diagrams and coverings).

Source independence: changed passages only; 8 passages (two definition paragraphs, clauses (1) and (2), two routes, the Checks of each section) compared with 0 sources, since the added sections cite none; largest share [3], 4 of 9 locators, unchanged; no layer added, removed or reordered.

Research link: 3.1 and 3.2 are the probabilistic existence theorems for vertex expanders of Vadhan's notes [2] (Theorems 4.4 and 4.2); the added 2.1 and 3.3 are the general statements that ArithmeticTensorProductFormulaPartVIII Layer 5 applies. Rests on the README's [2] and the consumer's README.

Scope: mainstream mathematics — 2.1 and 3.3 are the unique-neighbour count with peeling and the union-bound existence of random bipartite vertex expanders, as in Hoory–Linial–Wigderson (Bull. AMS 43, 2006) and Vadhan, Pseudorandomness (Found. Trends TCS 7, 2012); venues verified from DOI and publisher records. No cited work is the author's.

## Not verifiable

- The texts of Hoory–Linial–Wigderson and of Vadhan's monograph were not opened in this round; the added sections cite no source, so their routes were checked as complete derivations instead.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none

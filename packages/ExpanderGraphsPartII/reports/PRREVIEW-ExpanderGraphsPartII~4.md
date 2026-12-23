# Review of ExpanderGraphsPartII (pull request #8092 at 10aee75)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 100 changed lines since `d8f7601`. I checked the two added sections, 2.1 (unique neighbours and peeling) and 3.3 (unbalanced random bipartite expanders), with their seven Lean declarations. I recomputed every statement, route and Check, evaluated the Checks of 2.1 in Lean, and tested the parameters ArithmeticTensorProductFormulaPartVIII 5.1–5.2 uses against the hypotheses. Accepted with no finding. There are two small corrections (Needs lines wider than what the sections use, and the untouched layer guide of the Summary) and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — The Needs lines of 2.1 and 3.3 name prerequisites that the sections do not use, which holds them, and the consumer's 5.1 and 5.2, behind unrelated targets

Work is scheduled from these lines, so a section waits for everything it lists. 3.3 (line 219) reads "*Needs:* 2.1; 3.1; Mathlib `Nat.choose_le_pow_div`, `Real.exp`." Neither its statement nor its route uses the theorem of 3.1 or its declarations. The sample space of tuples `M : [r] → ([n] → [m])` is restated in full in 3.3 and in `unbalanced_bipartite_expanders_exist`. 3.1 appears only in a comparison and in the second Check. As written, 3.3 waits for `bipartite_vertex_expanders_exist`, the roadmap's hardest target, and ArithmeticTensorProductFormulaPartVIII 5.1 waits with it.

Likewise, 2.1 (line 102) cites "Layer 1 (multidigraphs and outgoing neighbourhoods)" as a whole layer. Only 1.1 and 1.2 enter, and only in the comparison at `m = n`; the theorems of 1.4 are not used. The fix: drop "3.1" from the Needs line of 3.3 (the Check's comparison is prose and needs no prerequisite), and write "§§1.1 and 1.2" for "Layer 1" in 2.1.

## C02 — Untouched text: the Summary's guide to the layers (lines 4–7) and the opening of Layer 2 (line 86) do not mention what 2.1 and 3.3 add

The guide calls Layer 2 "the definition of vertex expansion", and line 86 says its purpose is to define the two expansions. It describes Layer 3 as balanced bipartite and regular random graphs. A reader of the opening does not learn that Layer 2 now proves the unique-neighbour inequality and the peeling matching, or that Layer 3 has unbalanced random expanders. A supplier addition cannot change these lines, so a separate pull request would add one clause to each.

## N01 — The bound `C(n, s) ≤ (en/s)^s` in the route of 3.3 needs `s! ≥ (s/e)^s` besides `Nat.choose_le_pow_div`; Mathlib has it as `Real.pow_div_factorial_le_exp` at `x = s` (in `Mathlib/Analysis/Complex/Exponential.lean`), and naming it on the Needs line would let an implementer find both.

## N02 — `unbalanced_bipartite_expanders_exist` writes the expansion condition out in full instead of `IsLeftExpander (fun p => M p.2 p.1) K A`. The two are definitionally equal; using the predicate would make the README's "in the sense of 2.1" visible in the Lean.

## N03 — Untouched text: the route of 3.2 (README lines 139–197) is still in `$…$` and `$$…$$` TeX, and the code spans of lines 139–146 contain TeX commands. The house style is Unicode, as the previous review's N01 said.

## Previous findings

- The previous review (at `3ea0a21`, the head that added this roadmap) had no finding. Its ten small corrections and three format notes concern text this change does not touch. They stand as remarks for a separate pull request and are not repeated here, except the TeX note (N03).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 `leftNeighbours`, `IsLeftExpander`; equivalence with Layer 2 at `m = n` | `n = m = 2`, `r = 1`, `E ≡ 0` (second Check) | `|N({0})| = |N({1})| = 1`, `|N([2])| = 1 < 2`; multiset count 2 ≥ 2 accepts; `isBipartite_n_r_vleft` holds (2n vertices, out-degree r) | true; `decide` confirms counts | none |
| 2.1 `nonuniqueCore` | first Check (`r = 2`, both edges at `y`); `r = 0` | count of edges at `y` is 2 > 1, so `S′ = S`; at `r = 0` the condition is vacuous, so `S′ = S`; `decide` confirms both | true; `1 < count` ⇔ not unique, since count ≥ 1 | none |
| 2.1 (1) `card_nonuniqueCore_le` | first and third Checks; `r = 0`; `A < 0` | `1 + 1 = 2 = r·|S|`; third Check `2 + 2 = 4`, `1·2 ≤ (2−1)·2`; `r = 0` forces `A ≤ 0`: `A|S| ≤ −A|S|`; `A < 0`: LHS ≤ 0 ≤ RHS | true for every real A | none |
| 2.1 (2) `iterate_nonuniqueCore_eq_empty` | `|S| = 0`; `|S| = 5`, `A = 2r/3`; `r = 0`, `A = 0` | `Nat.log 2 0 + 1 = 1`, `∅′ = ∅`; ratio 1/2, `5/2³ < 1`; `r = A = 0`: `S′ = S` forever, so `A > 0` is needed | true; both hypotheses needed | none |
| 2.1 (2) `injOn_of_peel` | `i ∈ S_j∖S_(j+1)`, `i′ ∈ S_(j′)∖S_(j′+1)`, `j ≤ j′`; third-Check graph without `hJ` | equal ends give two edges of `S_j × [r]` at one vertex, count ≥ 2 ≠ 1; without `hJ`, `pick ≡ 0` maps both vertices to 0 | true; `hJ` needed | none |
| 3.3 `unbalanced_bipartite_expanders_exist` | first Check: `n = K = 1`, `m = 16`, `r = 4`, `A = 2`; `r = 2` | `4e³ = 80.34 ≤ 85.33`; bound `0.3138`; true failure `16/16⁴ = 2⁻¹²`; `r = 2` vacuous (`1 ≤ A < 1`) | true | none |
| 3.3 union-bound term | general `s` | `(en/s)^s(em/As)^(As)(As/m)^(rs) = [e^(1+A)A^(r−A)n s^(r−A−1)/m^(r−A)]^s`; `AK < m` from `K ≤ n`, `e^(1+A) > 3` | route complete | none |
| 3.3 second Check against 3.1 | `r = 3…11`, `m = n`, `A = r − 2` | `3e^(r−1)(r−2)²` vs `e³r⁴`: r=7 30257 < 48225, r=8 118436 > 82270; proportions 1/2 vs 2/3 | true ("for large r": from r = 8) | none |
| 3.3 at the consumer's parameters | `r = 16`, `A = 13`, `n ≥ 2^256`, `m ≥ n/2^101`, `K ≤ n/2^256` | `log₂(e^14·2197) = 31.30`; LHS ≤ `2^−480.7 n³` ≤ `m³/3` ≥ `2^−304.6 n³`; `13 < 15` | hypotheses met | none |

- Downstream use: ArithmeticTensorProductFormulaPartVIII 5.1(a), a fan exists. 4 clauses: map `I × [16] → J` → 2.1's `E` after enumerations; expansion 13 up to `sparse(I)` → 2.1 `IsLeftExpander`; parameter inequality → 3.3 hypothesis (row above); existence → 3.3, nonempty since `m ≥ 1`.
- Downstream use: 5.1(b) and 5.2, halving and matching. 3 clauses: `next(a)` → 2.1 `nonuniqueCore`; `13|S′| ≤ 3|S|` → `card_nonuniqueCore_le`; distinct ends of the chosen edges → `injOn_of_peel`.
- No changed section cites another roadmap, so there is no supplier-citation table. The consumer's citations ExpanderGraphsPartII §§2.1 and 3.3 (its Layer 5 and its supplier contracts) resolve, and the sections state what it assumes.
- Library declarations opened at the pin: `Nat.choose_le_pow_div` (`Mathlib/Data/Nat/Choose/Bounds.lean`) and `Real.pow_div_factorial_le_exp` (`Mathlib/Analysis/Complex/Exponential.lean`). Also, in this `Suggested.lean`, `isBipartiteVertexExpander`, `isBipartite_n_r_vleft` and `Ω`, for the comparison at `m = n`.
- Dependency check: `depcheck: 88 roadmaps, 354 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d8f7601b0c11 (CYCLE, UNRESOLVED and HELD block)`. The only automatic failures are the TeX scanners, on untouched lines of 3.2 (N03); no added line is flagged.
- Elaboration: `lake env lean` on `Suggested.lean` succeeds with 12 `sorry` warnings and nothing else. The elaborated types of the 7 new declarations match the README and lost no binder. One-tactic probes (`simp_all`, `linarith`, `aesop`) fail on `card_nonuniqueCore_le` and `injOn_of_peel`.
- Record: the merge-base README has 3 layers and every item of them; the change only inserts (0 deletions), the ids are untouched, and 2.1 and 3.3 are the next free ids at the ends of Layers 2 and 3. No added line holds a hidden character, an HTML comment or a link.
- Filed text: none found.

Overlap check: I read ExpanderGraphs, ExpanderConstructions, ExpanderCodes, DirectedMatrixTreeAndBEST and RandomRecursiveTreesAndPreferentialAttachment (main); ExpanderWalksAndCodes, which explicitly leaves lossless expanders and unique-neighbour codes outside its scope; the ExpanderConstructions and ExpanderCodes revisions; and AndersonWeakDisorder and PositiveLabelledTrees (open). None of them states unique-neighbour expansion, peeling or random unbalanced bipartite expanders: nothing shared. Neither Mathlib nor Tau Ceti has them at the pins.

Source independence: changed passages only. Eight passages (the two definition paragraphs, clauses (1)–(2), the two routes, the six Checks grouped by section) compared with 0 sources, because the added sections cite none and derive their statements in their routes. The largest share is still [3], 4 of 9 locators, unchanged; no layer is added, removed or reordered.

Research link: 3.1 and 3.2 are the probabilistic existence theorems for vertex expanders in Vadhan's notes [2] (Theorems 4.4 and 4.2). The added 2.1 and 3.3 are the general statements that ArithmeticTensorProductFormulaPartVIII Layer 5 applies (fans and peeling in its 5.1–5.2). This rests on README [2] and the consumer's README.

Scope: mainstream mathematics — 2.1 and 3.3 are the unique-neighbour counting with peeling and the union-bound existence of random bipartite vertex expanders, as in Hoory–Linial–Wigderson (Bull. AMS 43, 2006) and Vadhan, Pseudorandomness (Found. Trends TCS 7, 2012); venues verified from DOI and publisher records. No cited work is the author's.

## Not verifiable

- The theorem texts of Hoory–Linial–Wigderson and of Vadhan, against which 2.1 and 3.3 would be compared. The sources service could not reach either: the publisher refused access and the arXiv search was rate-limited. The sections cite no source, so I checked their routes as complete derivations instead.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none

# Review of ExpanderGraphsPartII (pull request #8092 at b5dc50e)
**Verdict:** accepted

**Summary.** An incremental re-review of the 52 lines changed since `10aee75`: the two narrowed Needs lines (2.1 and 3.3) and the route of 3.2 rewritten from TeX into Unicode. Both Needs lines now list what the sections use, and the rewriting of 3.2 changes no formula, constant or hypothesis (read line by line, with the identities recomputed), so the two fingerprint changes are rightly recorded as editorial; the pull request's description states the change as the head has it. Accepted with no finding; one small correction and three format notes, two of them on text the pull request did not write, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the Summary's guide to the layers (README.md lines 4–7) and the opening of Layer 2 (line 86) do not mention what 2.1 and 3.3 state

The guide describes Layer 2 as "the definition of vertex expansion" and Layer 3 as balanced bipartite and regular random graphs, so a reader of the opening does not learn that Layer 2 now proves the unique-neighbour inequality and the peeling matching, or that Layer 3 has an unbalanced existence theorem. A supplier addition leaves these lines alone; a separate pull request would add a clause to each.

## N01 — The route of 3.3 uses `C(n, s) ≤ (en/s)^s`, which needs `s^s/s! ≤ e^s` besides `Nat.choose_le_pow_div`; Mathlib has it as `Real.pow_div_factorial_le_exp` (`Mathlib/Analysis/Complex/Exponential.lean`), and the Needs line of 3.3 could name it.

## N02 — `unbalanced_bipartite_expanders_exist` writes the expansion condition out instead of `IsLeftExpander (fun p => M p.2 p.1) K A`; the two agree by `Iff.rfl`, and the predicate would show the README's "in the sense of 2.1" in the Lean.

## N03 — Untouched text: the Model, Sample space and Target paragraphs of 3.2 (README.md lines 137–146) keep TeX inside code spans (`[N]\times[D]`, `\sigma`, `D \ge 3`, `\alpha N`), beside a route that is now in Unicode; a separate pull request would write them as `[N] × [D]`, `σ`, `D ≥ 3`, `αN`.

## Previous findings

- The previous report, of `10aee75`, had no finding (no R01). Of its other remarks: C01 (Needs lines of 2.1 and 3.3) repaired, "§§1.1 and 1.2 …" and "2.1; Mathlib …"; N03 (TeX in the route of 3.2) repaired; C02, N01 and N02 stand, as C01, N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 Needs line, "§§1.1 and 1.2 … and the bipartite vertex expansion of this layer" | statement and route of 2.1 read for every Layer 1 object | uses the multidigraph of 1.1 and the outgoing neighbourhood of 1.2 only; no adjacency matrix (1.3), no simple graph (1.4); headings 1.1 and 1.2 exist | true | none |
| 3.3 Needs line, "2.1; Mathlib …" | statement and route of 3.3 read for uses of 3.1 | sample space `[r] → ([n] → [m])` written out in 3.3; 3.1 only as comparison and in the second Check; no cycle (section check 0) | true | none |
| 3.2 Step 1, deficiency identity | general t, r, c; path with D = 3, s = 2 | `Ds − (Ds − 2t − r + c) = 2t + r − c = (t + r) + (t − c)`; path: 4 outside + 2 = 6 = (D − 1)s + 2 | same as before the rewriting | none |
| 3.2 Step 2, dichotomy | thresholds | 1.005 + 0.005 = 1.01, so not (A) and not (B) gives Δ ≤ 1.01·s | same | none |
| 3.2 Step 3, bound q | general s; s = N/4 | `(Ds + (D − 1)Ds)/(ND − 2Ds) = Ds/(N − 2s)`; at s ≤ N/4, N − 2s ≥ N/2, so ≤ 2Ds/N; `(eDs/B)^B ≤ (eD)^B` for B ≥ s | same | none |
| 3.2 Step 0(a) | m = 1 | 1/(ND − 1) ≤ 1/(ND − 2) | same | none |
| 3.2 Step 5, constants | α = (2C)^(−200); ρ = 1/2 | `C·α^(0.005) = C/(2C) = 1/2`; `ρ/(1 − ρ)² = 2` at ρ = 1/2 and increasing in ρ | same | none |
| 3.2, every rewritten formula | 22 changed lines against their TeX | each exponent, bracket, floor, constant (199, 200, 1.005, 0.005, 2·10⁴, 4/α) and inequality direction agrees; five displays are indented code blocks, each after a blank line | symbol for symbol | none |

The rows of the previous review for the untouched statements (2.1 definitions and clauses (1), (2), 3.3 and its Checks, the consumer's parameters) stand as in the previous review, of `10aee75`.

- No changed section cites another roadmap, so there is no table of supplier citations. The consumer's citations (ArithmeticTensorProductFormulaPartVIII 5.1, 5.2, its Dependencies and its supplier contract: ExpanderGraphsPartII §§2.1 and 3.3) resolve at this head.
- Fingerprints: two transitions, `ExpanderGraphsPartII.3.2` and `ExpanderGraphsPartII.M1`, both recorded editorial and both read so; compared at the base and at this head, the texts differ in notation only, so the kind is right. 2.1 and 3.3 are new units and have no transition.
- Dependency check: `depcheck: 121 roadmaps, 544 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d8f7601b0c11 (CYCLE, UNRESOLVED and HELD block)`. Citation signs: `signs: 0 problem(s)`. Every automatic check passed at this head.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ExpanderGraphsPartII/Suggested.lean` succeeds, 12 `sorry` warnings and nothing else; the file is unchanged since `10aee75`.
- Record: no layer or item removed or renumbered; nothing changes outside the three folders of the pull request and its fingerprint record. The other open pull request that changes this roadmap merges cleanly with this one.
- Pull request text: the title and description read against this head; the description names the two supplier additions, the Unicode rewriting of §3.2 "from its source note to its milestones" and the two editorial fingerprint changes, each as the head has it. No sentence is contradicted.
- Filed text: none found.

Overlap check: read ExpanderGraphs, ExpanderConstructions, ExpanderCodes, DirectedMatrixTreeAndBEST (main) and ExpanderWalksAndCodes (open), as in the review of `10aee75`; the change since adds no object; nothing shared.

Source independence: changed passages only; 3 passages (the two Needs lines, the rewritten route of 3.2) compared with 0 sources: the route is the roadmap's own (no published proof for the pairing model is cited) and its wording is unchanged; largest share [3], 4 of 9 locators, unchanged; no layer added, removed or reordered.

Research link: 3.1 and 3.2 are the probabilistic existence theorems for vertex expanders of Vadhan's notes [2] (Theorems 4.4 and 4.2); the added 2.1 and 3.3 are the general statements that ArithmeticTensorProductFormulaPartVIII Layer 5 applies. Rests on the README's [2] and the consumer's README.

Scope: mainstream mathematics — 2.1 and 3.3 are the unique-neighbour count with peeling and the union-bound existence of random bipartite vertex expanders, as in Hoory–Linial–Wigderson (Bull. AMS 43, 2006) and Vadhan, Pseudorandomness (Found. Trends TCS 7, 2012); venues verified from DOI and publisher records. No cited work is the author's.

## Not verifiable

- [2, Theorems 4.2 and 4.4], named in the "Source and status" paragraph of 3.2: the text could not be read in this round (the publisher's page of the monograph refuses access, and the lecture-notes address the README gives was not accepted as a readable legal copy). The change to that paragraph is of notation only and leaves both locators as they were.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none

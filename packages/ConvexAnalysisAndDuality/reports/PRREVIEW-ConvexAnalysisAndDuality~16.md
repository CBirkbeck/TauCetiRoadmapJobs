# Review of ConvexAnalysisAndDuality (pull request #8975 at 2c1a1af)
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `4c3750b`, and a check of the pull request's title and description against this head. The one changed sentence of §1.5 now says that the second headline is the strict form of the first for compact sets, which is true, and the description now covers the third pull request that adds sections at the end of Layer 1. There is no finding and no small correction; one format note is carried over, not blocking. Nothing is left for a human to decide.

## N01 — The two §1.5 theorems stand under the heading for library declarations in `Suggested.lean`

They follow the `#check` block under `/-! ## Suppliers named in the README -/`, after the namespace closes; the end of the Layer 1 section body would keep them with Layer 1. Form only: the end of the file is an allowed place for an addition.

## Previous findings

The review of `4c3750b` had no finding (no R-numbered remark). Its other remarks:

- C01 (a third pull request adds another §1.5, unmentioned in the description) — repaired: "The pull request of ActivationOfProjectedProductsPartII adds two different sections at the end of the same layer … it merges after this one, and then gives both sections the next free ids".
- C02 ("its strict form" ambiguous) — repaired: "and the second headline is the strict form of the first for compact sets" (§1.5, third bullet, line 249).
- N01 (placement of the two theorems in `Suggested.lean`) — not repaired: written again above as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.5 third bullet, changed sentence: the second headline is the strict form of the first for compact sets | `K = {(1,−1)}`; `K = {(−1,0)}`; segment (2,−1)–(−1,2); the range of `A = (1; −1)` | `{(1,−1)}`: first gives `2p₁−1 ≥ 0`, second `2p₁−1 > 0`; `{(−1,0)}`: first gives p = (0,1), value 0, second's hypothesis fails; segment: first a ∈ [⅓,⅔], second a ∈ (⅓,⅔) | true: same conclusion with `<` for `≤`, closed orthant for open, compactness added | none |
| The reading the old wording allowed (strict form of Gordan's alternative) | range of `A = (1; −1)`, the line `{(t,−t)}` | a range is a subspace, contains 0, which lies in the closed orthant: the second headline never applies to it | the new wording removes a false reading | none |
| First headline against `exists_simplex_dotProduct_nonneg` (cited by the changed sentence) | elaborated at this head; `s = {(t,−t)}` | `Fintype`, `Nonempty`, `Convex ℝ s`, `Disjoint s {x \| ∀ i, x i < 0}` in the signature; p = (½,½), value 0 | README and Lean agree | none |

The rows for the untouched statements stand as in the previous review, of `4c3750b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | no other roadmap (Mathlib only; 1.4 of this roadmap in prose) | — | — | the changed sentence cites no section |
| SimultaneousFeasibilityOfPrices 4.16 (consumer) | ConvexAnalysisAndDuality §1.5 | yes, at this head | yes: finite nonempty ι, convex s, open orthant, probability vector | its `*Needs:*` line and its Dependencies paragraph write `ConvexAnalysisAndDuality §1.5` |

- Change since `4c3750b`: one sentence of `README.md` (1 insertion, 1 deletion); `Suggested.lean` and `metadata.toml` (`core = true`) unchanged; against the merge base the folder has 75 insertions and 0 deletions, no layer or item removed or retitled; no unit changes fingerprint.
- Pull request text, read against this head: the title names the roadmap the pull request adds; the description's sentences on this folder hold (§1.5 at the end of Layer 1 before `### Examples`, two Lean statements, the consumer entry at lines 1158–1159, 4.16 and 4.17(d)(i) of SimultaneousFeasibilityOfPrices citing §1.5, the route from `geometric_hahn_banach_open`). Its sentences on the other two adders were checked at their heads: the §1.5 of SimultaneousFeasibilityOfPricesPartII (`8606d43`) has the same title and the same two Lean names; ActivationOfProjectedProductsPartII (`493e61a`) adds 1.5 Fourier–Motzkin elimination and 1.6 Cuts of a convex body by hyperplanes. No sentence contradicted, no change left unstated.
- Two adders of one id: §1.5 is added by this pull request, by that of SimultaneousFeasibilityOfPricesPartII and by that of ActivationOfProjectedProductsPartII; the second to merge renumbers its addition and its citations (the description states the order and the rule for each).
- Automatic checks: the worker's checks all passed. My runs: the dependency check, `depcheck: 160 roadmaps, 856 edges, 0 problem(s)`; the section check, `sections: 0 finding(s) against eb438f84defd`; no supplier gap.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ConvexAnalysisAndDuality/Suggested.lean`: 0 errors, 50 warnings, all `sorry`.
- Changes outside the folder: only `TauCetiRoadmap/SimultaneousFeasibilityOfPrices/`, the pull request's own roadmap.
- Sources: the change adds no locator and touches no target of the seeded sample.
- Filed text: none found.

Overlap check: read VariationalAnalysisAndMetricRegularity, DescentSplittingAndPathFollowingMethods, NonlinearProgrammingOptimality (main), IntegerHullsAndChvatalGomoryCuts, VariationalInequalities (open); nothing shared with §1.5, as in the previous review; the changed sentence adds no object.

Source independence: changed passages only; 1 passage compared (the changed sentence) with 1 text, the Mathlib module of the two separation theorems; none shared. The change cites no source. The share of locators was not recounted and contents were not compared: no layer is added, removed or reordered.

Research link: the roadmap is the graduate core of convex analysis and duality as in its references (Bauschke–Combettes 2017, Borwein–Lewis 2006, Rockafellar–Wets 1998, Boyd–Vandenberghe 2004); §1.5 is the separation step of minimax and weighted-sum arguments, beside the Farkas and Gordan alternatives of 1.4. Rests on the README.

Scope: mainstream mathematics — the roadmap's headlines rest on Springer and Cambridge monographs in its references. §1.5 is stated in general form by Boyd–Vandenberghe (Cambridge University Press, 2004, copyright page read) and by Fan–Glicksberg–Hoffman (Proc. AMS 8, 1957, from the AMS record). No cited source is the author's.

## Not verifiable

- none

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none

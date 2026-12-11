# Review of DGAInfinity (pull request #5319 at 7550235)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `adeab3b`, and of the pull request's title and description against this head. Accepted, with no finding. The three changed lines replace a Tau Ceti name the pin does not have by `LinearMap.IsConilpotent.coalgHomEquiv`, which the pin does have and which states what §0.2, §4.1 and the Tau Ceti contracts use it for; this repairs the small correction of the previous review. One small correction (the counts in the title and in one sentence of the description do not agree with the description's own lists) and one carried format note remain; neither blocks, and nothing is left for a human to decide.

## C01 — The title's "8" and the description's "11 requests" do not agree with what the description lists and the head does

A reader who counts cannot tell which declarations the title means. The description lists 6 gap declarations that become citations and 3 that DirectSummandsAndBigCohenMacaulay states itself, which is 9 closed; and the README files at this head have lost 9 gap tokens against the merge base: one each in BelyiMaps, K3SurfacesAndSymplecticBoundedness and QWittVectors, two in ProfiniteCohomologyPartII, four in DirectSummandsAndBigCohenMacaulay. The title says "Close 8 declared supplier gaps". Likewise "Of the 11 requests in this area, 1 is not closed" stands beside lists of 6 that become citations, 3 stated by their consumer, 3 that keep their token and 1 not closed, which is 13.

The title would read "Close 9 declared supplier gaps of the algebra roadmaps", and the sentence "Of the 13 requests in this area, 1 is not closed"; or, if another count is meant, say which declarations it leaves out. Everything the description says of this folder (the §8.5 row, the corrected declaration name in §0.2, §4.1 and the Tau Ceti contracts, the note on the sign) agrees with the head.

## N01 — No Check of §8.5 pins the sign of the value beyond `n = 2`

Carried from the previous review; untouched text. The third Check (`V(x, x) = {0}` in `Λ(x)`) holds for either sign. One that would fail under the other sign: in the Heisenberg algebra of the Layer 8 Examples, `V(a, a, b) = {−[ac]}`, while the triple Massey product there contains `[ac]`.

## Previous findings

The previous review, of `adeab3b`, had no finding (no R item). Its small correction and format note:

- C01 — repaired: "Coalgebra maps correspond to their Taylor components by `LinearMap.IsConilpotent.coalgHomEquiv`" (§0.2), and the same name in §4.1 and under Tensor coalgebras in From Tau Ceti; the old name occurs nowhere in the folder.
- N01 — not repaired: the Checks of §8.5 are unchanged; carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §0.2: coalgebra maps correspond to their Taylor components by `LinearMap.IsConilpotent.coalgHomEquiv` (changed) | the declaration at the pin, `TauCeti/LinearAlgebra/TensorCoalgebra/Cofree.lean` | README: coalgebra maps into `Tᶜ(N)` ↔ Taylor maps. Pin: `{F : C →ₗ ReducedTensorWords R N // Δ_T ∘ F = (F ⊗ F) ∘ Δ} ≃ (C →ₗ N)`, `Δ` coassociative conilpotent; forward map is the projection to letters | agrees; target is the reduced tensor coalgebra, as §4.1 says |
| §4.1: "coalgebra maps into the reduced tensor coalgebra and their Taylor maps" (changed) | `C = Tᶜ(M)`; `C = 0`; `N = 0` | `C = Tᶜ(M)`: Taylor map `Tᶜ(M) → N`, the family `(f_n)`. `C = 0`: one map on each side. `N = 0`: `Tᶜ(0) = 0`, one map on each side | consistent |
| Wrong variant: the coaugmented coalgebra | target `TauCeti.TensorWords` | the pin's equivalence has target `ReducedTensorWords`, and inverse `cofreeLift` (`coalgHomEquiv_symm_apply`); the README names the reduced one in both passages | the name is not used for the coaugmented version |
| From Tau Ceti, Tensor coalgebras (changed) | folder given in the bullet against the file | bullet: `LinearAlgebra/TensorCoalgebra/`; declaration in `LinearAlgebra/TensorCoalgebra/Cofree.lean`, namespace `LinearMap.IsConilpotent` | agrees; "proved in Tau Ceti" holds (a `def` with proved inverse laws) |

The rows of the untouched statements (§8.5, its Checks, the consumer line, the headline theorems) stand as in the previous review, of `adeab3b`.

The changed passages cite no other roadmap, so there is no table of supplier citations for this change.

- Changed passages: 3 lines of the README (§0.2, §4.1, From Tau Ceti), each one name replaced; no statement, id, heading, supplier or Lean declaration changed. `Suggested.lean` is unchanged since `adeab3b`.
- Source locators checked: the changed passages cite none; the seeded sample falls in untouched text.
- Library declarations opened at the pin: `LinearMap.IsConilpotent.coalgHomEquiv`, `coalgHomEquiv_apply`, `coalgHomEquiv_symm_apply`, `eq_cofreeLift` (`TauCeti/LinearAlgebra/TensorCoalgebra/Cofree.lean`): 4. The pinned Tau Ceti has no `coalgHomEquivTaylor` under `TauCeti.ReducedTensorWords`.
- Cross-roadmap citations resolved: 1 (ProfiniteCohomologyPartII §0.4 at this head still cites DGAInfinity §8.5 for `n ≥ 2`).
- Record against the merge base: 12 layers before and after; 56 lines inserted, 3 deleted (the three renamed lines); one heading added (§8.5), none removed.
- Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all pass. `lake env lean` on `Suggested.lean` gives only the three `sorry` warnings (lines 101, 114, 125). Against `main` the pull request changes ten README files and two `Suggested.lean` files, all in its own ten folders; nothing outside them.
- Pull-request text against the head: "6 new units in 6 supplier roadmaps" (six table rows, one each), "Citations in 5 consumer roadmaps", "Ten README files, and the `Suggested.lean` of SporadicOrders" with one docstring line of BelyiMaps, the DGAInfinity row (§8.5), the sentence on the corrected declaration name, the note on the sign and `n ≥ 2`, and the merge-order line for this folder agree with the diff. The counts of C01 do not.

Overlap check: read LocalizationOfDGCategories (open), HochschildHomologyAndHKR, ZigzagPreprojective (main); nothing shared. The change names a Tau Ceti declaration and moves no ownership. Two other open pull requests change this roadmap (the Layer 11 extension and a marking of the core roadmaps); both are reported to merge cleanly with this head, and the description's merge-order paragraph names both.

Source independence: changed passages only: 3 passages (one declaration name each) compared with the docstrings of the pinned declaration and with no source (the change cites no locator); none shared. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: The headlines are Kadeishvili's minimal-model theorem, the `A∞` Whitehead theorem, Keller's derived Morita theory (Keller 1994) and relative Koszul duality. §8.5 gives the integral independence of representatives that ProfiniteCohomologyPartII uses towards the Massey vanishing conjecture (Harpaz–Wittenberg). Rests on the README (overview, Layer 8) and the consumer's §0.4.

## Not verifiable

- The targets of the seeded sample all lie in untouched text that the change does not affect; they were not read against their sources in this re-review.
- The clean merge with the two other open pull requests that change this roadmap was not recomputed.
- What "the 11 requests in this area" enumerates is not stated in the description, so C01 compares the number with the description's own lists only.

Automatic checks set aside as false positives: the citation resolver reports `TauCetiRoadmap.DGAInfinity.InternalGrading.IsHomogeneous` as declared nowhere, while `Suggested.lean` declares it (`def InternalGrading.IsHomogeneous` inside the roadmap's namespace).

## Source issues

- none

## For the human reviewers

- none

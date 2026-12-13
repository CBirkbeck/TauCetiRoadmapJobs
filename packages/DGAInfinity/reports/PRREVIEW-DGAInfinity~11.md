# Review of DGAInfinity (pull request #5319 at 35182ab)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `7352636` (0 lines; the head only merges `main`), so this round reads the pull request's title and description against this head. Accepted, with no finding: the title's 15 closed declarations, the description's count of requests, its list of new units, its file counts and what it says of DGAInfinity (§8.5, its sign and its `n ≥ 2`, the corrected declaration name) all agree with the diff against `main`. No small correction; one carried format note, which does not block; nothing is left for a human to decide.

## N01 — No Check of §8.5 pins the sign of the value beyond `n = 2`

Carried from the previous reviews; untouched text. The third Check (`V(x, x) = {0}` in `Λ(x)`) holds for either sign. One that would fail under the other sign: in the Heisenberg algebra of the Layer 8 Examples, `V(a, a, b) = {−[ac]}`, while the triple Massey product there contains `[ac]`.

## Previous findings

The previous review, of `7352636`, had no finding (no R item) and no small correction. Its format note:

- N01 — not repaired: the Checks of §8.5 are unchanged; carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §8.5, `V(a) = V(a + du)` (the statement the description's sign note and table row describe; untouched) | `n = 2`, `1 × 1` blocks, `G = 1 + U`, `G⁻¹ = 1 − U + U²` | `δ′_{02} = a_1u_2 − u_1a_2 − u_1du_2`; `(a_1+du_1)(a_2+du_2) − a_1a_2 = d(u_1a_2 − a_1u_2 + u_1du_2)`, using `d(a_1u_2) = −a_1du_2` | agrees with the first Check |
| Description: "§8.5 assumes `n ≥ 2`; the consumer's case `n = 1` is an empty sum" | §8.5 and ProfiniteCohomologyPartII §0.4 at the head | §8.5: "let `n ≥ 2`", corner `Σ_{0<m<n} δ_{0m}δ_{mn}` (empty for `n = 1`). Consumer: "For `n ≥ 2` this is DGAInfinity §8.5", *Needs:* "DGAInfinity §8.5" | agrees |
| Title: 15 declarations closed | distinct named gap tokens per README, merge base `2c00ae5` against head | BelyiMaps 1→0, DirectSummandsAndBigCohenMacaulay 4→0, K3SurfacesAndSymplecticBoundedness 21→20, ProfiniteCohomologyPartII 2→0, QWittVectors 7→0: 15 lost. Description: 6 citations + 3 stated by consumer + 6 QWittVectors = 15 | agrees |
| Description: "13 requests … 9 closed, 3 keep their token, 1 not answered" | the description's own lists | 6 + 3 = 9 closed; 3 kept; 1 table row not closed; 9 + 3 + 1 = 13 | agrees |
| Description: "6 new units in 6 supplier roadmaps" | headings the diff against `main` adds | §8.8 (AbelianVarietiesOverFiniteFields), §8.5 (DGAInfinity), §K0.8, §1.10 (DerivedModuleAlgebra), §1.10 (QWittVectors), §1.3 (SporadicOrders): 6; the consumers' own §§6.5, 7.9, 7.1a, 9.2a are named separately | agrees |
| Description: corrected name in "§0.2, §4.1 and its Tau Ceti contracts" | the three deleted lines of the folder's diff | lines in §0.2, §4.1 and "From Tau Ceti" each replace the old name by `LinearMap.IsConilpotent.coalgHomEquiv`; the pin declares it; the old name occurs nowhere | agrees |

The rows of the untouched statements (§0.2, §4.1, the Tau Ceti contracts, the headline theorems) stand as in the previous review, of `7352636`.

No section changed since `7352636`, so there is no table of supplier citations for this change.

- Changed passages: none in the folder since `7352636`. Against `main`: 56 lines inserted, 3 deleted in the README; 12 layers before and after; one heading added, none removed; `Suggested.lean` unchanged.
- Source locators checked: 0 (no changed passage; the seeded sample lies in untouched text).
- Library declarations opened at the pin: 1, `LinearMap.IsConilpotent.coalgHomEquiv` (`TauCeti/LinearAlgebra/TensorCoalgebra/Cofree.lean`).
- Cross-roadmap citations resolved: 3 (ProfiniteCohomologyPartII §0.4 and its *Needs:* line cite §8.5; QWittVectors' DGAInfinity contract imports Layers 0 and 1 and states §§7.1a and 9.2a itself, as the description says).
- Pull-request text against the head: ten README files and four `Suggested.lean` files change (SporadicOrders, BelyiMaps one line, K3SurfacesAndSymplecticBoundedness, QWittVectors), each named; the pins named (Mathlib `9a422c5`, Tau Ceti `f98bd9c`) are those of the manifest; the merge-order line for this folder names the two other open pull requests that change it. Nothing outside the ten folders changes.
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: the worker's all pass. `lake env lean` on `Suggested.lean` gives only the three `sorry` warnings (lines 101, 114, 125).

Overlap check: read LocalizationOfDGCategories (open), HochschildHomologyAndHKR, ZigzagPreprojective (main); nothing shared. Nothing changed since the previous review; the two other open pull requests that change this roadmap are reported to merge cleanly and are named in the description's merge-order paragraph.

Source independence: changed passages only: 0 passages compared with 0 sources (the folder did not change since `7352636`); none shared. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: The headlines are Kadeishvili's minimal-model theorem, the `A∞` Whitehead theorem, Keller's derived Morita theory (Keller 1994) and relative Koszul duality. §8.5 gives the integral independence of representatives that ProfiniteCohomologyPartII uses towards the Massey vanishing conjecture (Harpaz–Wittenberg). Rests on the README (overview, Layer 8) and the consumer's §0.4.

## Not verifiable

- The targets of the seeded sample all lie in text unchanged since the last full review; they were not read against their sources in this re-review.
- The clean merge with the two other open pull requests that change this roadmap was not recomputed.
- The description's notes about the other nine folders were checked only as far as counts, headings and files changed; each folder has its own review. The description as quoted is cut in its shared-folders list; what follows the cut was not read.

Automatic checks set aside as false positives: the citation resolver reports `TauCetiRoadmap.DGAInfinity.InternalGrading.IsHomogeneous` as declared nowhere, while `Suggested.lean` declares it inside the roadmap's namespace. A run of the checks that is not told which other folders are the pull request's own reports the nine sibling roadmap folders as changes outside the folder; they are the pull request's own.

## Source issues

- none

## For the human reviewers

- none

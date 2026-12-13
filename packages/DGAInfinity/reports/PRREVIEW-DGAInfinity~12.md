# Review of DGAInfinity (pull request #5319 at 6addf30)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `35182ab` (0 lines; the commits since merge `main` and repair another folder), so this round reads the pull request's title and description against this head. Accepted, with no finding: the title's 15 closed declarations, the description's count of requests, its list of new units, its file counts and what it says of DGAInfinity (§8.5, its sign and its `n ≥ 2`, the corrected declaration name, the new consumer entry) all agree with the diff against `main`. No small correction; one carried format note, which does not block; nothing is left for a human to decide.

## N01 — No Check of §8.5 pins the sign of the value beyond `n = 2`

Carried from the previous reviews; untouched text. The third Check (`V(x, x) = {0}` in `Λ(x)`) holds for either sign. One that would fail under the other sign: in the Heisenberg algebra of the Layer 8 Examples, `V(a, a, b) = {−[ac]}`, while the triple Massey product there contains `[ac]`.

## Previous findings

The previous review, of `35182ab`, had no finding (no R item) and no small correction. Its format note:

- N01 — not repaired: the Checks of §8.5 are unchanged; carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §8.5, `V(a) = V(a + du)` (the statement the description's sign note and table row describe; untouched) | `n = 2`, `1 × 1` blocks, `G = 1 + U`, `G⁻¹ = 1 − U + U²` | `δ′_{02} = a_1u_2 − u_1a_2 − u_1du_2`; `(a_1+du_1)(a_2+du_2) − a_1a_2 = d(u_1a_2 − a_1u_2 + u_1du_2)`, using `d(a_1u_2) = −a_1du_2` | agrees with the first Check |
| N01's proposed Check | Heisenberg `Λ(a, b, c)`, `dc = ab`, inputs `(a, a, b)` | `δ_{02} = λa + μb`, `δ_{13} = −c + λ′a + μ′b`; corner `−ac + (λ + μ′)ab`, `ab = dc` exact: value `−[ac]` | the sign is visible at `n = 3` |
| Description: "§8.5 assumes `n ≥ 2`; the consumer's case `n = 1` is an empty sum" | §8.5 and ProfiniteCohomologyPartII §0.4 at the head | §8.5: "let `n ≥ 2`", corner `Σ_{0<m<n} δ_{0m}δ_{mn}`. Consumer: "For `n ≥ 2` this is DGAInfinity §8.5 … the negative of its value"; "for `n = 1` … the empty sum `0`" | agrees |
| Title: 15 declarations closed | distinct gap tokens per README, merge base `66d1f26` against head | BelyiMaps 1→0, DirectSummandsAndBigCohenMacaulay 4→0, K3SurfacesAndSymplecticBoundedness 21→20, ProfiniteCohomologyPartII 2→0, QWittVectors 7→0: 15 lost. Description: 6 + 3 + 6 = 15 | agrees |
| Description: "13 requests … 9 closed, 3 keep their token, 1 not answered" | the description's own lists | 6 + 3 = 9 closed; 3 kept; 1 table row not closed; 9 + 3 + 1 = 13 | agrees |
| Description: "6 new units in 6 supplier roadmaps" | headings the diff against `main` adds | §8.8, §8.5 (DGAInfinity), §K0.8, §1.10 (DerivedModuleAlgebra), §1.10 (QWittVectors), §1.3 (SporadicOrders): 6; consumers' own §§6.5, 7.9, 7.1a, 9.2a named separately | agrees |
| Description: corrected name in "§0.2, §4.1 and its Tau Ceti contracts" | the three deleted lines of the folder's diff | one line each in §0.2, §4.1 and "From Tau Ceti" now reads `LinearMap.IsConilpotent.coalgHomEquiv`; the pin declares it; the old name occurs nowhere in the folder or the pin | agrees |

The rows of the untouched statements (§0.2, §4.1, the Tau Ceti contracts, the headline theorems) stand as in the previous review, of `35182ab`.

No section changed since `35182ab`, so there is no table of supplier citations for this change.

- Changed passages: none in the folder since `35182ab`. Against `main`: 56 lines inserted, 3 deleted in the README; 12 layers before and after; one heading added, none removed; `Suggested.lean` unchanged.
- Source locators checked: 0 (no changed passage; the seeded sample lies in untouched text).
- Library declarations opened at the pin: 1, `LinearMap.IsConilpotent.coalgHomEquiv` (`TauCeti/LinearAlgebra/TensorCoalgebra/Cofree.lean`).
- Cross-roadmap citations resolved: 3 (ProfiniteCohomologyPartII §0.4, its *Needs:* line and its DGAInfinity contract cite §8.5; QWittVectors' DGAInfinity contract imports Layers 0 and 1 and states §§7.1a and 9.2a itself, as the description says).
- Pull-request text against the head: ten README files and four `Suggested.lean` files change (SporadicOrders, BelyiMaps one line, K3SurfacesAndSymplecticBoundedness, QWittVectors), each named; the pins named (Mathlib `9a422c5`, Tau Ceti `f98bd9c`) are those of the manifest; the roadmaps the description names as suppliers are on `main`; the merge-order line for this folder names the two other open pull requests that change it. Nothing outside the ten folders changes.
- Dependency check: `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: the worker's all pass. `lake env lean` on `Suggested.lean` gives only the three `sorry` warnings (lines 101, 114, 125).

Overlap check: read LocalizationOfDGCategories (open), HochschildHomologyAndHKR, ZigzagPreprojective (main); nothing shared. The scopes were not read again this round: nothing in the folder changed since the previous review, whose result this line repeats. The two other open pull requests that change this roadmap are reported to merge cleanly and are named in the description's merge-order paragraph.

Source independence: changed passages only: 0 passages compared with 0 sources (the folder did not change since `35182ab`); none shared. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: The headlines are Kadeishvili's minimal-model theorem, the `A∞` Whitehead theorem, Keller's derived Morita theory (Keller 1994) and relative Koszul duality. §8.5 gives the integral independence of representatives that ProfiniteCohomologyPartII uses towards the Massey vanishing conjecture (Harpaz–Wittenberg). Rests on the README (overview, Layer 8) and the consumer's §0.4.

## Not verifiable

- The targets of the seeded sample all lie in text unchanged since the last full review; they were not read against their sources in this re-review.
- The clean merge with the two other open pull requests that change this roadmap was not recomputed.
- The description's notes about the other nine folders were checked only as far as counts, headings, files changed and suppliers on `main`; each folder has its own review. The description as quoted is cut in its shared-folders list; what follows the cut was not read.

Automatic checks set aside as false positives: the citation resolver reports `TauCetiRoadmap.DGAInfinity.InternalGrading.IsHomogeneous` as declared nowhere, while `Suggested.lean` declares it inside the roadmap's namespace.

## Source issues

- none

## For the human reviewers

- none

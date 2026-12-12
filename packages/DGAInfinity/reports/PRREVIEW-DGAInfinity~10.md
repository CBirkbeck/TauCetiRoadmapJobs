# Review of DGAInfinity (pull request #5319 at 7352636)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `7550235` (0 lines), so this round reads the pull request's title and description against this head. Accepted, with no finding. The counts the previous review questioned are now right: the title's 15 closed declarations and the description's "13 requests, 9 closed, 3 keeping their token, 1 not answered" agree with the description's own lists and with the gap tokens the README files lose against `main`. No small correction; one carried format note, which does not block; nothing is left for a human to decide.

## N01 — No Check of §8.5 pins the sign of the value beyond `n = 2`

Carried from the previous reviews; untouched text. The third Check (`V(x, x) = {0}` in `Λ(x)`) holds for either sign. One that would fail under the other sign: in the Heisenberg algebra of the Layer 8 Examples, `V(a, a, b) = {−[ac]}`, while the triple Massey product there contains `[ac]`.

## Previous findings

The previous review, of `7550235`, had no finding (no R item). Its small correction and format note:

- C01 — repaired: the title reads "Close 15 declared supplier gaps of the algebra roadmaps" and the description "Of the 13 requests in this area, 9 are closed and 3 have their statement but keep their token; the remaining one is not answered here".
- N01 — not repaired: the Checks of §8.5 are unchanged; carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §8.5, `V(a) = V(a + du)` (the statement the description's sign note and table row describe; untouched) | `n = 2`, `1 × 1` blocks, `G = 1 + U`, `G⁻¹ = 1 − U + U²` | `δ′_{02} = a_1u_2 − u_1a_2 − u_1du_2`; `(a_1+du_1)(a_2+du_2) − a_1a_2 = du_1a_2 + a_1du_2 + du_1du_2 = d(u_1a_2 − a_1u_2 + u_1du_2)`, using `d(a_1u_2) = −a_1du_2` | agrees with the first Check; values coincide in cohomology |
| Description: "§8.5 assumes `n ≥ 2`; the consumer's case `n = 1` is an empty sum" | §8.5 at the head; ProfiniteCohomologyPartII §0.4 at the head | §8.5: "let `n ≥ 2`", corner `Σ_{0<m<n} δ_{0m}δ_{mn}` (empty for `n = 1`). Consumer: "For `n ≥ 2` this is DGAInfinity §8.5 … for `n = 1` every value is the empty sum `0`" | agrees |
| Description: "opposite sign to the convention of ProfiniteCohomologyPartII" | consumer §0.4 | consumer: §8.5 "gives each the negative of its value in 0.3"; §8.5: for the sign `dα = α²` apply to `α = −δ`, values negated | agrees; invariance of a set is unaffected by a global sign |
| Title: 15 declarations closed | distinct named gap tokens per README, merge base against head | BelyiMaps 1→0, DirectSummandsAndBigCohenMacaulay 4→0, K3SurfacesAndSymplecticBoundedness 21→20, ProfiniteCohomologyPartII 2→0, QWittVectors 7→0: 15 lost. Description: 6 citations + 3 stated by consumer + 6 QWittVectors = 15 | agrees |
| Description: "13 requests … 9 closed, 3 keep their token, 1 not answered" | the description's own lists | 6 + 3 = 9 closed; 3 kept (QWittVectors §1.10, AbelianVarietiesOverFiniteFields §8.8, the inertia one); 1 table row not closed; 9 + 3 + 1 = 13 | agrees |

The rows of the untouched statements (§0.2, §4.1, the Tau Ceti contracts, the headline theorems) stand as in the previous review, of `7550235`.

No section changed since `7550235`, so there is no table of supplier citations for this change.

- Changed passages: none in the folder since `7550235`. Against `main`: 56 lines inserted, 3 deleted in the README (new §8.5, one consumer line, three renamed declaration names); 12 layers before and after; one heading added, none removed; `Suggested.lean` unchanged.
- Source locators checked: 0 (no changed passage; the seeded sample lies in untouched text).
- Library declarations opened at the pin: `LinearMap.IsConilpotent.coalgHomEquiv` (`TauCeti/LinearAlgebra/TensorCoalgebra/Cofree.lean`) exists; `coalgHomEquivTaylor` occurs neither at the pin nor in the folder: 1.
- Cross-roadmap citations resolved: 2 (ProfiniteCohomologyPartII §0.4 and its DGAInfinity contract cite §8.5 for `n ≥ 2`, as the README's consumer line says).
- Pull-request text against the head: "6 new units in 6 supplier roadmaps" (headings §8.8, §8.5, §K0.8, §1.10, §1.10, §1.3 added, one per roadmap; DerivedModuleAlgebra §1.10 between §1.9 and §1.11), "Citations in 5 consumer roadmaps", ten README files and four `Suggested.lean` files (SporadicOrders, BelyiMaps one line, K3SurfacesAndSymplecticBoundedness, QWittVectors, each named in the description), the DGAInfinity row and the corrected declaration name in §0.2, §4.1 and the Tau Ceti contracts, the merge-order line for this folder (two other open pull requests, both named): all agree with the diff against `main`. Nothing outside the ten folders changes.
- Dependency check: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: the worker's all pass. `lake env lean` on `Suggested.lean` gives only the three `sorry` warnings (lines 101, 114, 125).

Overlap check: read LocalizationOfDGCategories (open), HochschildHomologyAndHKR, ZigzagPreprojective (main); nothing shared. Nothing changed since the previous review; the two other open pull requests that change this roadmap are reported to merge cleanly and are named in the description's merge-order paragraph.

Source independence: changed passages only: 0 passages compared with 0 sources (the folder did not change since `7550235`); none shared. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: The headlines are Kadeishvili's minimal-model theorem, the `A∞` Whitehead theorem, Keller's derived Morita theory (Keller 1994) and relative Koszul duality. §8.5 gives the integral independence of representatives that ProfiniteCohomologyPartII uses towards the Massey vanishing conjecture (Harpaz–Wittenberg). Rests on the README (overview, Layer 8) and the consumer's §0.4.

## Not verifiable

- The targets of the seeded sample all lie in text unchanged since the last full review; they were not read against their sources in this re-review.
- The clean merge with the two other open pull requests that change this roadmap was not recomputed.
- The description's notes about the other nine folders (for instance the enumeration behind SporadicOrders §1.3, the Tau Ceti names in BelyiMaps and K3SurfacesAndSymplecticBoundedness) were checked only as far as counts, headings and files changed; each folder has its own review.

Automatic checks set aside as false positives: the citation resolver reports `TauCetiRoadmap.DGAInfinity.InternalGrading.IsHomogeneous` as declared nowhere, while `Suggested.lean` declares it (`def InternalGrading.IsHomogeneous` inside the roadmap's namespace). A run of the checks that is not told which other folders are the pull request's own reports the nine sibling roadmap folders as changes outside the folder; they are the pull request's own.

## Source issues

- none

## For the human reviewers

- none

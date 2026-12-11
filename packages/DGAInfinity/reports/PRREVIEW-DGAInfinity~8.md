# Review of DGAInfinity (pull request #5319 at adeab3b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `9998ec0`, and of the pull request's title and description against this head. Accepted, with no finding. The two changed sentences of §8.5 repair the two small corrections they answer: the DG-category case now runs the route in the matrix algebra indexed by the disjoint union of the families, and the translation to the sign `dα = α²` names the value it negates; both were recomputed. One small correction and one format note about untouched text are carried over; neither blocks, and nothing is left for a human to decide.

## C01 — Untouched text: `README.md` §0.2 (line 294), §4.1 (line 931) and From Tau Ceti (line 2027) name `TauCeti.ReducedTensorWords.coalgHomEquivTaylor`, which the pinned Tau Ceti does not have

A reader who looks for the bijection between coalgebra maps into the tensor coalgebra and their Taylor components finds nothing under that name. At the pin it is `LinearMap.IsConilpotent.coalgHomEquiv` in `TauCeti/LinearAlgebra/TensorCoalgebra/Cofree.lean`: for a coassociative conilpotent coproduct on `C`, coalgebra maps `C → Tᶜ(N)` correspond to linear maps `C → N`. The text is not part of this change; it is for a separate pull request.

## N01 — No Check of §8.5 pins the sign of the value beyond `n = 2`

The third Check (`V(x, x) = {0}` in `Λ(x)`) holds for either sign. One that would fail under the other sign: in the Heisenberg algebra of the Layer 8 Examples, `V(a, a, b) = {−[ac]}` (`δ_{13} = −c + z`, value `a(−c + z) + z′b`, and `az`, `z′b` are exact or zero), while the triple Massey product there contains `[ac]`.

## Previous findings

The previous review, of `9998ec0`, had no finding (no R item). Its small corrections and format note:

- C01 — repaired: "run the route below in the unital DG algebra of matrices of morphisms between the objects of all the families, indexed by their disjoint union; it keeps each block `δ_{ij}` among the morphisms from `X_j` to `X_i`".
- C02 — repaired: "replaces `a` by `−a` and every value, taken as the class of the corner of `dα − α²`, by its negative".
- C03 — not repaired: lines 294, 931 and 2027 still name `TauCeti.ReducedTensorWords.coalgHomEquivTaylor`; untouched text, carried as C01 above.
- N01 — not repaired: the Checks of §8.5 are unchanged; carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §8.5 sign translation (changed) | `n = 2`, `α = −δ`; general `n` | adjacent blocks `−a_1, −a_2`; corner of `dα − α²` is `−(−a_1)(−a_2) = −a_1a_2`; value of `δ` is `a_1a_2`. In general `dα − α² = −κ(δ)` | the negative, as stated |
| §8.5 sign translation, other reading | `n = 2` | `Σ α_{0m}α_{mn} = a_1a_2`, equal to the value of `δ`, not its negative | the added clause excludes this reading |
| §8.5 DG-category case (changed) | one object `Y`, `End(Y) = k⟨x⟩/(x³)`, `n = 3`, every family `(Y)`, `a = (x,0,0)` | index set: four distinct copies of `Y`; block `(i,j)` of the matrix algebra is `Hom(X_j, X_i)`; values `c·x²` in block `(0,3)` only; the stray value in block `(0,0)` needs `δ_{13}` outside block `(1,3)` | the route never leaves the blocks |
| §8.5 route keeps the blocks | `G = 1 + U`, `U_{i−1,i} = u_i : X_i → X_{i−1}` | `(G⁻¹)_{ik} : X_k → X_i`, `δ_{kl} : X_l → X_k`, `G_{lj} : X_j → X_l`, `(dG)_{kj} : X_j → X_k`; each term of `δ′_{ij}` and of `δ″_{ij}` lies in `Hom(X_j, X_i)` | true |
| §8.5 disjoint union | a family with a repeated object, or one object in two families | without it two positions share an index and the blocks `(i,j)`, `(i′,j′)` coincide; with it the identity matrix is the sum of the identities of the positions | needed, and stated |
| Consumer line (line 1901) | ProfiniteCohomologyPartII §§0.3–0.4 at this head | both: `da_ij = −Σ a_im a_mj`; consumer value `−Σ a_0m a_mn`, §8.5 value `+Σ δ_{0m}δ_{mn}`; consumer `n = 1`: empty sum | line true; the consumer now says "the negative of its value" and `n ≥ 2` |

The rows of the untouched statements (the cocycle property of the corner, the gauge identity, the adjacent blocks, the clearing of the corner, the nonunital case, the three Checks, the headline theorems) stand as in the previous review, of `9998ec0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.5 | §§1.1–1.2, Conventions 7 and 10 (own) | yes | yes: DG algebras and categories, Keller's order, the twisting sign `dδ + δ² = 0` | |
| §8.5 | Tau Ceti `TauCeti.IsDGAlgebra`, `TauCeti.IsNonUnitalDGAlgebra` | yes, `TauCeti/Algebra/Homology/DG/Algebra/Defs.lean` | yes | |
| §8.5 | Tau Ceti `TauCeti.DGCategory` | yes, `TauCeti/CategoryTheory/DG/Basic.lean` | yes | |
| Downstream consumers (line 1901) | ProfiniteCohomologyPartII §0.4 | yes, at this head | yes: §0.4 is §8.5 for `1 × 1` blocks, `n ≥ 2`, with the opposite sign of the value | |

- Changed passages: 2 sentences of §8.5 (8 lines); no statement, id, heading, supplier or Lean declaration changed. `Suggested.lean` is unchanged since `9998ec0`.
- Source locators checked: the changed passages cite none; the seeded sample falls in untouched text.
- Library declarations opened at the pins: `TauCeti.IsDGAlgebra`, `TauCeti.IsNonUnitalDGAlgebra`, `TauCeti.DGCategory`, `LinearMap.IsConilpotent.coalgHomEquiv` (`TauCeti/LinearAlgebra/TensorCoalgebra/Cofree.lean`): 4.
- Cross-roadmap citations resolved: 1 (ProfiniteCohomologyPartII §0.4 at this head, whose own text changed since `9998ec0` to state `n ≥ 2` and the sign).
- Record against the merge base: 12 layers before and after; 53 lines inserted, 0 deleted; one heading added (§8.5), none removed.
- Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all pass. `lake env lean` on `Suggested.lean` gives only the three `sorry` warnings (lines 101, 114, 125). Nothing is changed outside the pull request's own ten folders. The changed lines hold no HTML comment and no zero-width or bidirectional character.
- Pull-request text against the head: the title, the DGAInfinity row of the table of new units, "7 new units in 6 supplier roadmaps" (2 + 1 + 1 + 1 + 1 + 1), "Ten README files", "No existing statement of a supplier is moved or renumbered", and the note "A sign to be aware of" (opposite sign, only the invariance used in §0.4, `n ≥ 2`, the consumer's `n = 1` an empty sum) agree with the diff and with §8.5 and the consumer's §0.4 at this head. No sentence about this folder is contradicted, and no change to it is left unstated.

Overlap check: read LocalizationOfDGCategories (open), HochschildHomologyAndHKR, ZigzagPreprojective (main); nothing shared. The only other statement of the invariance is ProfiniteCohomologyPartII §0.4, which names DGAInfinity §8.5 as its owner. Two other open pull requests change this roadmap (the Layer 11 extension and a marking of the core roadmaps); both are reported to merge cleanly with this head, which was not recomputed here because their heads were not available.

Source independence: changed passages only: 2 passages of §8.5 compared with the consumer's §0.4 and with no source (the change cites no locator); none shared beyond formulas. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: The headlines are Kadeishvili's minimal-model theorem, the `A∞` Whitehead theorem, Keller's derived Morita theory (Keller 1994) and relative Koszul duality. The added §8.5 gives the integral independence of representatives that ProfiniteCohomologyPartII uses towards the Massey vanishing conjecture (Harpaz–Wittenberg). Rests on the README (overview, Layer 8) and the consumer's §0.4.

## Not verifiable

- May, *Matric Massey products* (J. Algebra 12, 1969) was not read; its sign convention was not compared with §8.5.
- The targets of the seeded sample all lie in untouched text that the change does not affect; they were not read against their sources in this re-review.
- The clean merge with the two other open pull requests that change this roadmap was not recomputed.

Automatic checks set aside as false positives: the citation resolver reports `TauCetiRoadmap.DGAInfinity.InternalGrading.IsHomogeneous` as declared nowhere, while `Suggested.lean` declares it (`def InternalGrading.IsHomogeneous` inside the roadmap's namespace).

## Source issues

- none

## For the human reviewers

- none

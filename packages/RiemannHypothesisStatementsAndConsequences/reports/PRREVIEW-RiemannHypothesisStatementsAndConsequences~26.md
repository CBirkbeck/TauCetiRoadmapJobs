# Review of RiemannHypothesisStatementsAndConsequences (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/RiemannHypothesisStatementsAndConsequences/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `2eed295`. The change replaces `ratFiniteModulus`, which the pinned Tau Ceti does not have, by `Modulus.spanNat` in five places (the *Needs:* line, one Check, one Example and the Dependencies of 11.1, and the GlobalNumberFields supplier contract); I checked the name, its namespace and the conductor lemma that uses it at the pin, recomputed the Checks that carry it, and read the description against the head. There is no finding, so the folder is accepted. Two small corrections, both about untouched text and neither blocking, record that the pinned Tau Ceti already realises 8.4a, 9.6 (c), 10.3 and 11.1 while the README and `Suggested.lean` do not say so. Nothing is left for a human to decide.

## C01 — Untouched text: README 8.4a, 9.6 (c), 10.3 and 11.1 do not name the pinned Tau Ceti declarations that realise them

A reader of the roadmap as a record cannot tell that these items are done: the README has no `*In Tau Ceti:*` line on them, while the pinned Tau Ceti has them with the bodies the README states.

- 8.4a (a): `TauCeti.rieszSum`, the sum over `1 ≤ n ≤ ⌊y⌋` of `a(n)(y/n − 1)`.
- 8.4a (b): `TauCeti.PrimitiveDirichletCharacter.rieszRemainder`.
- 10.3: the structure `TauCeti.PrimitiveDirichletCharacter` (level in `ℕ+`, character, primitivity).
- 9.6 (c): `TauCeti.PrimitiveDirichletCharacter.exists_norm_rieszRemainder_le_rpow_of_zeroFreeRightOf`, which gives `C·y^{max σ (1/2)}` for every `σ` and `y ≥ 1`, hence the stated bound on `σ ∈ [1/2, 1)`, `y ≥ 2`.
- 11.1: the equivalence `TauCeti.PrimitiveDirichletCharacter.toPrimitiveRayClassCharacter`, with `conductor_toPrimitiveRayClassCharacter_of_even` (conductor `Modulus.spanNat ℚ ψ.level`) and `conductor_toPrimitiveRayClassCharacter_of_not_even` (conductor `ratModulus ψ.level _`).

The repair, in a separate pull request: add an `*In Tau Ceti:*` line after each of these statements naming the declarations. The statements stay.

## C02 — Untouched text: `Suggested.lean` states with `sorry` the Riesz-remainder headline that the pinned Tau Ceti proves, on its own copies of pinned carriers

`Suggested.lean` declares `ZeroFreeRightOf`, `rieszSum`, `PrimitiveDirichletCharacter` and `PrimitiveDirichletCharacter.rieszRemainder` with the bodies of `TauCeti.ZeroFreeRightOf`, `TauCeti.rieszSum`, `TauCeti.PrimitiveDirichletCharacter` and its `rieszRemainder` (the test `χ.level = 1` there is `χ = 1` at the pin, the same condition for a primitive bundle). On these copies, `PrimitiveDirichletCharacter.norm_rieszRemainder_le_of_zeroFreeRightOf` restates 9.6 (c), which the pinned bound named in C01 implies. As a target it asks an implementer for nothing, and the copies cannot be used with the pinned lemmas.

The repair, in a separate pull request: import the pinned modules, drop the four copies and the restated theorem, and let the module docstring name the pinned declaration for this headline.

## Previous findings

- The previous review, of this same head, had no finding. Its two small corrections on untouched text are C01 and C02 above, not repaired and not required of this pull request.
- Its third small correction (the description does not state an order with #3027) is not kept: the description's merge-order paragraph lists this folder as also changed by #3027 and says that whichever of the two merges second is rebased onto the first. #3027 makes the same five replacements in this README (its lines 1619, 1630, 1650, 1659, 1886).
- The earlier correction that `ratFiniteModulus` is not at the pin is the content of this change: all five places read `Modulus.spanNat`, and `ratFiniteModulus` no longer occurs in the folder.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 11.1 Check and Example: the even quadratic character mod 5 has conductor `Modulus.spanNat ℚ 5`, without the real place | `(·/5)` at `−1`; wrong variant `ratModulus 5` | `(−1/5) = (−1)^{(5−1)/2} = 1`, even; primitive of conductor 5. `spanNat ℚ 5`: finite part `(5)`, infinite part `∅`. `ratModulus 5 _`: infinite part `{∞}` | holds; agrees with `conductor_toPrimitiveRayClassCharacter_of_even` |
| 11.1 Check: `χ₋₄` has conductor `ratModulus 4`, real place included | `χ₋₄(−1) = χ₋₄(3)` | `−1`, odd; `conductor_toPrimitiveRayClassCharacter_of_not_even` gives `ratModulus 4 _`, finite part `(4)`, infinite part `{∞}` | holds |
| 11.1 Check: a map keeping `(5)·∞` records a real place and the odd gamma shift | even `χ` mod 5 at `ratModulus 5 _` | infinite part `{∞}` ≠ `∅`; even character has shift `0`, a real place in the conductor means shift `1` | holds; the Check separates the two moduli |
| 11.1 *Needs:* `Modulus.spanNat (n : ℕ) [NeZero n] : Modulus K` | `n = 5`, `n = 1`, `n = 0` | `NeZero 5` holds; `n = 1`: finite part `(1) = ⊤`, infinite part `∅`, the conductor of the trivial bundle (even); `n = 0` excluded by `NeZero`, levels are in `ℕ+` | consistent |
| Supplier contract: `TauCeti.GlobalNumberFields.Modulus.spanNat` | fully qualified name at the pin | declared in namespace `TauCeti.GlobalNumberFields`, sub-namespace `Modulus`; `ratFiniteModulus`: 0 occurrences in the pinned Tau Ceti | the new name resolves, the old did not |
| 9.6 (c), `Suggested.lean` against the pinned bound (C02) | `σ = 1/2`, `σ = 0.9`, `y = 2` | pin: `C·y^{max σ (1/2)}`, `y ≥ 1`; `max(1/2,1/2) = 1/2`, `max(0.9,1/2) = 0.9`, `2 ≥ 1` | the pin implies the stated bound on `[1/2, 1)` |
| 8.4a (b), `Suggested.lean` against the pin (C02) | `χ = 1`; `χ ≠ 1` | `χ = 1`: `rieszSum Λ − y log y + (1+γ)y` both sides (character mod 1 is 1); `χ ≠ 1`: `rieszSum(χΛ) + y·L′/L(1,χ)` both sides | equal |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.1 | GlobalNumberFields `Modulus.spanNat` | yes, Tau Ceti `NumberTheory/NumberField/Global/RayClass/Modulus.lean` at the pin | yes: finite part `span {n}`, infinite part `∅` (`spanNat_finitePart`, `spanNat_infinitePart`) | the changed name |
| 11.1 | GlobalNumberFields `ratModulus`, `ratDirichletEquiv`, `ratDirichletEquiv_absNorm`, `ratDirichletEquiv_induced`, `ratModulus_dvd_ratModulus_iff`, `RayClassCharacter.conductor_finitePart_eq_span`, `RayClassCharacter.conductor_infinitePart_eq_empty_iff_even` | 7 of 7 at the pin (`RayClass/Rat.lean`, `RayClass/Character/Dirichlet.lean`) | yes: finite part generated by the Dirichlet conductor; real place absent iff even | on the changed line, names unchanged |
| 11.1 | AnalyticNumberTheoryPartI §0.30 | yes, on main (heading "0.30 Rational Dirichlet-to-ray-class dictionary") | yes | untouched citation in a changed section |
| 11.1 | LFunctions Layers 0, 3, 4, 5, 8 | yes, on main (Layers 0–8 present; Layer 8 is interoperability and examples) | yes | untouched citation in a changed section |
| Exact supplier contracts, From GlobalNumberFields | `TauCeti.GlobalNumberFields.Modulus.spanNat`, `…onIdeals_ratDirichletEquiv_symm` and the names above | yes, at the pin | yes | the changed line |

- Source locators checked against a text: 0. The changed lines carry no source locator; of the seeded sample only 11.1 lies in the changed passages (rows above), and the other 14 targets are untouched text the change does not affect.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 17, namely `Modulus.spanNat`, `spanNat_def`, `spanNat_finitePart`, `spanNat_infinitePart`, `ratModulus`, `ratModulus_dvd_ratModulus_iff`, `ratDirichletEquiv`, `ratDirichletEquiv_absNorm`, `onIdeals_ratDirichletEquiv_symm`, `ratDirichletEquiv_induced`, `conductor_finitePart_eq_span`, `conductor_infinitePart_eq_empty_iff_even`, `toPrimitiveRayClassCharacter` with its two conductor lemmas, `PrimitiveDirichletCharacter`, `rieszRemainder`, `exists_norm_rieszRemainder_le_rpow_of_zeroFreeRightOf`, `ZeroFreeRightOf`, `rieszSum`.
- Cross-roadmap citations resolved: 5 rows above, on main `b7f7393` and at the pin.
- Record: no heading, layer, item or Lean declaration removed, renumbered or retitled; `Suggested.lean` and the family's index files are unchanged; nothing changed outside the folders the pull request revises.
- Description against the head: its line for this roadmap ("the pinned Tau Ceti has `Modulus.spanNat`, not `ratFiniteModulus`") and "No section is added, renumbered or relabelled" both hold for this folder.
- Automatic checks: all passed. Dependency check: `depcheck: 39 roadmaps, 142 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `sorry` warnings and nothing else. The file is unchanged, so no `#check` probe was rerun.
- Downstream use: not rerun (a review of a change; no statement changed).

Overlap check: read ZerosOfLFunctions, GeneralizedRiemannHypothesisFromWindowBounds and LFunctions; the one shared object is the rational Dirichlet-to-ray-class dictionary, owned at group level by AnalyticNumberTheoryPartI §0.30, as the equivalence of primitive bundles by this roadmap's 11.1, and as cards by LFunctions Layers 5 and 8, each cited; no second owner. #3027 changes this README too and makes the same five replacements.

Source independence: changed passages only; the 5 changed lines (one library name in five places) compared with 0 sources, none shared; largest share of locators [FormalProof], a code repository cited by file and declaration; arrangement not compared, since no layer is added, removed or reordered.

Research link: 9.2–9.5 and the Riesz remainder of 8.4a are the forms in which the formal proof of the Riemann hypothesis for Dirichlet L-functions cited as [FormalProof] is stated; 9.7–9.9 are the classical conditional consequences (Littlewood; Titchmarsh Ch. XIV; Davenport §§18, 20). Rests on the README's Summary and References.

## Not verifiable

- None within the change. The 14 seeded targets outside the changed passages were not reread against their sources: untouched text the change does not affect.

## Source issues

- none

## For the human reviewers

- none

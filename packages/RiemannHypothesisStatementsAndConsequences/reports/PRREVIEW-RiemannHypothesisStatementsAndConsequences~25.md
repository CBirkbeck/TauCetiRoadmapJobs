# Review of RiemannHypothesisStatementsAndConsequences (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/RiemannHypothesisStatementsAndConsequences/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `2eed295`. The change replaces `ratFiniteModulus`, which the pinned Tau Ceti does not have, with `Modulus.spanNat` in five places: the *Needs:* line, Check, Examples and Dependencies of 11.1, and the GlobalNumberFields supplier contract. I checked this against the pinned declaration and its conductor lemma. The Checks that use the name are still true and still tell the two moduli apart, so there is no finding and the folder is accepted. There are three small corrections and no format notes, none of them blocking. Two concern untouched text: the pinned Tau Ceti already realises 8.4a, 9.6 (c), 10.3 and 11.1, including headline (2), which `Suggested.lean` still states with `sorry`. The third asks the description to state the merge order with #3027. Nothing is left for a human to decide.

## C01 — Untouched text: README 8.4a, 9.6 (c), 10.3 and 11.1 do not name the pinned Tau Ceti declarations that realise them

A reader of the roadmap as a record cannot tell that these items are done. The pinned Tau Ceti has them with the bodies the README states:

- the Riesz sum `TauCeti.rieszSum` (8.4a (a));
- the remainder `TauCeti.PrimitiveDirichletCharacter.rieszRemainder` (8.4a (b));
- the bundle `TauCeti.PrimitiveDirichletCharacter`, with level in `ℕ+`, the character and its primitivity (10.3);
- the bound `TauCeti.PrimitiveDirichletCharacter.exists_norm_rieszRemainder_le_rpow_of_zeroFreeRightOf` (9.6 (c)), which holds for every `σ` and `y ≥ 1` with exponent `max σ (1/2)`, so it covers `σ ∈ [1/2, 1)` and `y ≥ 2`;
- the equivalence `TauCeti.PrimitiveDirichletCharacter.toPrimitiveRayClassCharacter` (11.1), defined by the same formula as 11.1, with lemmas for its conductor (`conductor_toPrimitiveRayClassCharacter_of_even`, `…_of_not_even`), compatibility with `1`, `⁻¹` and `of`, values, and L-function (`heckeLFunctionC_toPrimitiveRayClassCharacter`).

The card bullet of 11.1 has no pinned counterpart, since `heckeData` is not in the pin. The repair, in a separate pull request: add an `*In Tau Ceti:*` line after each of these statements naming the declarations. The statements stay.

## C02 — Untouched text: `Suggested.lean` states with `sorry` headline (2), which the pinned Tau Ceti proves, and redeclares carriers the pin has

`Suggested.lean` declares its own copies of four carriers that the pin has with identical bodies:

- `ZeroFreeRightOf` (pin: `TauCeti.ZeroFreeRightOf`, in `TauCeti.Analysis.Meromorphic.ZeroFree`);
- `rieszSum` (pin: `TauCeti.rieszSum`);
- `PrimitiveDirichletCharacter`, line 150 (pin: `TauCeti.PrimitiveDirichletCharacter`, in `TauCeti.NumberTheory.DirichletCharacter.Primitive.Bundle`);
- `PrimitiveDirichletCharacter.rieszRemainder` (pin: `TauCeti.PrimitiveDirichletCharacter.rieszRemainder`). Its test `χ.level = 1` is the pin's `χ = 1` for a primitive bundle.

On these copies, `norm_rieszRemainder_le_of_zeroFreeRightOf` (line 175) states headline (2), which the pinned bound of C01 implies. A file that restates a proved headline asks an implementer for nothing, and its copies cannot be used with the pinned lemmas. The repair, in a separate pull request: import the pinned modules and drop the copies and the restated theorem. The module docstring would then name the pinned declaration for headline (2), and its sentence that the predicate is declared here "since a roadmap's module is not imported" would go.

## C03 — The description does not say in which order this pull request and #3027 merge

The two heads conflict in this README, so a reader cannot tell which one is rebased on the other. #3027 makes the same five `Modulus.spanNat` changes, at its lines 1619–1886. The description says only that #3027 "stays open and is unchanged". A sentence would settle it, for example: "#3027 is rebased on this part once it merges; for RiemannHypothesisStatementsAndConsequences the two make the same change, so the rebase keeps these lines."

## Previous findings

- The previous review (of #3027 at `f9436a3`) had no finding.
- Its N01 (`Deduction.ch_balance` cited without its file) does not apply to this head. The method line it concerned is text that only #3027 adds, and `ch_balance` does not occur in this folder.
- The correction the review before it asked for (C01 at `61d121e`, `ratFiniteModulus` is not at the pin) is the content of this change. All five places now read `Modulus.spanNat`, with `Modulus.spanNat ℚ 5` in the Check and the Example, and no `ratFiniteModulus` is left in the folder.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 11.1 Check: the even quadratic character mod 5 has conductor `Modulus.spanNat ℚ 5`, without the real place | `(·/5)` at `−1`; the wrong variant `ratModulus 5` | `(−1/5) = (−1)^2 = 1`: even. Conductor 5. `spanNat ℚ 5`: finite part `(5)`, infinite part `∅`. `ratModulus 5`: infinite part `{∞}` | holds; the Check separates the two moduli |
| 11.1 Check: `χ₋₄` has conductor `ratModulus 4`, the real place included | `χ₋₄(−1)` | `−1`: odd. `conductor_infinitePart_eq_empty_iff_even` gives a nonempty infinite part, finite part `(4)` | holds |
| 11.1 Check: keeping the modulus `(5)·∞` records a real place and the gamma shift of an odd character | even `χ` mod 5 at `(5)·∞` | infinite part `{∞}` ≠ `∅`, while an even character has shift `a = 0`. `{∞}` corresponds to `a = 1` (odd) | holds |
| 11.1 *Needs:*: `Modulus.spanNat (K) (n) [NeZero n]` | `n = 5`; `n = 1`; `ψ = 1` | `NeZero 5` holds, and Tau Ceti itself writes `Modulus.spanNat ℚ 5`. `spanNat K 1 = one K`. Trivial bundle: even, so conductor `spanNat ℚ 1 = 1` | consistent with `conductor_toPrimitiveRayClassCharacter_of_even` for every even `ψ` |
| 9.6 (c) / headline (2), against the pinned bound (C02) | `σ = 1/2`; `σ = 0.9`; `y = 2` | Pin: `C·y^{max σ (1/2)}` for `y ≥ 1`. `max(1/2, 1/2) = 1/2`; `max(0.9, 1/2) = 0.9`; `2 ≥ 1` | the pin implies the stated headline on `[1/2, 1)` |
| 8.4a (b) remainder, Suggested against the pin (C02) | `χ = 1`; `χ ≠ 1` | `χ = 1`: `rieszSum Λ − y log y + (1+γ)y` on both sides (`χ.character n = 1` mod 1). `χ ≠ 1`: `rieszSum(χΛ) + y·L′/L(1,χ)` on both sides | equal |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.1 | GlobalNumberFields, `TauCeti.GlobalNumberFields.Modulus.spanNat` | yes, `TauCeti/NumberTheory/NumberField/Global/RayClass/Modulus.lean` at the pin | yes: `ofIdeal (span {n})` with infinite part `∅` (`spanNat_finitePart`, `spanNat_infinitePart`) | the changed name; `ratFiniteModulus` occurs nowhere in the pinned Tau Ceti |
| 11.1 | GlobalNumberFields: `ratModulus`, `ratDirichletEquiv`, `ratDirichletEquiv_absNorm`, `ratDirichletEquiv_induced`, `ratModulus_dvd_ratModulus_iff`, `RayClassCharacter.conductor_finitePart_eq_span`, `RayClassCharacter.conductor_infinitePart_eq_empty_iff_even` | 7 of 7 at the pin, namespace `TauCeti.GlobalNumberFields` | yes: finite part spanned by the Dirichlet conductor; real place absent iff even | names on the changed line, unchanged |
| 11.1 | AnalyticNumberTheoryPartI §0.30 | yes, on main | yes: for `q ≥ 1`, value `χ(n)` at `(n)`, finite conductor `f`, real place iff `χ(−1) = −1` | used at `q = ψ.level` |
| 11.1 | LFunctions Layers 0, 3, 4, 5, 8 | yes, on main (Layer 5 §5.4 `heckeData`, Layer 8 interoperability) | yes | untouched citation in a changed section |
| Exact supplier contracts, From GlobalNumberFields | `TauCeti.GlobalNumberFields.Modulus.spanNat`, `…onIdeals_ratDirichletEquiv_symm` and the names above | yes, at the pin | yes | the changed line |

- **Source locators:** none checked against a text, because the changed lines carry no source locator. Of the seeded sample, only 11.1 falls in the changed passages, and it is covered by the rows above. The other 14 targets are untouched text that the change does not affect.
- **Library declarations opened at the pin** (Tau Ceti `f98bd9c`):
  - `Modulus.spanNat`, `spanNat_finitePart`, `spanNat_infinitePart`, `spanNat_one` (`NumberField/Global/RayClass/Modulus.lean`);
  - `ratModulus` and `ratModulus_dvd_ratModulus_iff` (`RayClass/Rat.lean:93`, `:252`);
  - `ratDirichletEquiv`, `ratDirichletEquiv_absNorm`, `onIdeals_ratDirichletEquiv_symm`, `ratDirichletEquiv_induced`, `conductor_finitePart_eq_span`, `conductor_infinitePart_eq_empty_iff_even` (`RayClass/Character/Dirichlet.lean:95–271`);
  - `toPrimitiveRayClassCharacter` and its conductor lemmas (`DirichletCharacter/Primitive/RayClass.lean:47–149`);
  - `PrimitiveDirichletCharacter` (`Primitive/Bundle.lean:57`), `rieszRemainder` (`Primitive/Riesz.lean:106`), `exists_norm_rieszRemainder_le_rpow_of_zeroFreeRightOf` (`Primitive/Riesz/ExplicitFormula.lean:117`), `ZeroFreeRightOf` (`Analysis/Meromorphic/ZeroFree.lean:98`), `rieszSum` (`ArithmeticDirichletSeries/Riesz/Basic.lean:44`).
- **Cross-roadmap citations resolved:** 5, in the table above.
- **Record:** no heading, layer, item or Lean declaration was removed, renumbered or retitled. `Suggested.lean` and the family's index files are untouched, and nothing changed outside the folders the pull request revises.
- **Automatic checks:** all passed in the worker's run. My dependency check printed `depcheck: 38 roadmaps, 149 edges, 0 problem(s)`.
- **Elaboration:** `lake env lean` on `Suggested.lean` gave 13 `sorry` warnings and nothing else. `#check` probes were not rerun because the file is unchanged; the elaborated signatures were compared with the README in earlier rounds.

Overlap check: read ZerosOfLFunctions (scope), GeneralizedRiemannHypothesisFromWindowBounds (its citation of §§10.3, 11.1) and LFunctions (Layers 0–8). The only shared object is the rational Dirichlet-to-ray-class dictionary. AnalyticNumberTheoryPartI §0.30 owns it at group level, this roadmap's 11.1 owns the equivalence of primitive bundles (cited by GeneralizedRiemannHypothesisFromWindowBounds), and LFunctions owns the cards (cited). There is no second owner. The #3027 head of this README makes the same change.

Source independence: changed passages only. The 5 changed lines (one library name in five places) were compared with 0 sources, so nothing is shared. The largest share of locators is [FormalProof], about 20 of 40 source mentions, a code repository cited by file and declaration. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: 9.2–9.5 and the Riesz remainder of 8.4a are the forms in which Alpöge's announced formal proof (20 November 2026) of the Riemann hypothesis for Dirichlet L-functions is stated. 9.7–9.9 are the classical conditional consequences (Littlewood 1928; Titchmarsh, Ch. XIV; Davenport §§18, 20; Ingham Ch. IV). This rests on the README's Summary and References.

## Not verifiable

- None within the change. The 14 seeded targets outside the changed passages were not reread against their sources: they are untouched text the change does not affect.

Automatic checks set aside as false positives: rerun on this folder alone, the check for changes outside the folder flags 14 files in the twelve other roadmap folders that this pull request revises in its own right, as corrections rather than supplier additions. The worker's run, which knows those folders, passed.

## Source issues

- none

## For the human reviewers

- none

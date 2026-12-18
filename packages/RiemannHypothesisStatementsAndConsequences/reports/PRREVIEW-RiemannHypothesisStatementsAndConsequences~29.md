# Review of RiemannHypothesisStatementsAndConsequences (pull request #6707 at 3f4cb23)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/RiemannHypothesisStatementsAndConsequences/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder has not changed since `d76762b`, and whose subject is the pull request's title and description. Both describe this folder's change correctly: against `main` it replaces `ratFiniteModulus`, which the pinned Tau Ceti does not have, by `Modulus.spanNat` in five places of 11.1 and its supplier contract, and adds, removes or renumbers nothing. There is no finding. Two small corrections, both on untouched text and carried from the previous review, do not block; nothing is left for a human to decide.

## C01 — Untouched text: README 8.4a, 9.6 (c), 10.3 and 11.1 do not name the pinned Tau Ceti declarations that realise them

A reader of the roadmap as a record cannot tell that these items are done: the README has no `*In Tau Ceti:*` line, while the pinned Tau Ceti has `TauCeti.rieszSum` (8.4a (a)), `TauCeti.PrimitiveDirichletCharacter.rieszRemainder` (8.4a (b)), the structure `TauCeti.PrimitiveDirichletCharacter` (10.3), `TauCeti.PrimitiveDirichletCharacter.exists_norm_rieszRemainder_le_rpow_of_zeroFreeRightOf` (9.6 (c): `C·y^{max σ (1/2)}` for `y ≥ 1`, which gives the stated bound on `σ ∈ [1/2, 1)`, `y ≥ 2`), and `TauCeti.PrimitiveDirichletCharacter.toPrimitiveRayClassCharacter` with `conductor_toPrimitiveRayClassCharacter_of_even` and `conductor_toPrimitiveRayClassCharacter_of_not_even` (11.1).

The repair, which this pull request need not carry: an `*In Tau Ceti:*` line after each of these statements naming the declarations. The statements stay.

## C02 — Untouched text: `Suggested.lean` states with `sorry` the Riesz-remainder bound that the pinned Tau Ceti proves, on its own copies of pinned carriers

`Suggested.lean` declares `rieszSum`, `ZeroFreeRightOf`, `PrimitiveDirichletCharacter` and `PrimitiveDirichletCharacter.rieszRemainder` beside the pinned declarations of the same names, and on these copies `PrimitiveDirichletCharacter.norm_rieszRemainder_le_of_zeroFreeRightOf` restates 9.6 (c), which the pinned bound named in C01 implies. As a target it asks an implementer for nothing, and the copies cannot be used with the pinned lemmas.

The repair, which this pull request need not carry: import the pinned modules, drop the four copies and the restated theorem, and name the pinned declaration for this headline in the module docstring.

## Previous findings

- The previous review, of `d76762b`, had no finding (no R01). Its two small corrections on untouched text are C01 and C02 above: not repaired, the folder being unchanged, and not required of this pull request.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 11.1 Check and Example: the even quadratic character mod 5 has conductor `Modulus.spanNat ℚ 5`, `χ₋₄` has `ratModulus 4` | `(·/5)` at `−1`; `χ₋₄(−1)`; wrong variant `ratModulus 5` | `(−1/5) = (−1)^{(5−1)/2} = +1`, even: `spanNat ℚ 5`, finite part `(5)`, infinite part `∅`. `χ₋₄(3) = −1`, odd: `ratModulus 4 _`, infinite part `{∞}`. `ratModulus 5 _` has `{∞} ≠ ∅` | holds; agrees with the two pinned conductor lemmas |
| 11.1 *Needs:* `Modulus.spanNat (n : ℕ) [NeZero n] : Modulus K` | `n = 1`, `n = 5`, `n = 0` | `n = 1`: finite part `(1) = ⊤`, infinite part `∅`, the conductor of the trivial (even) bundle; `n = 5` as above; `n = 0` excluded by `NeZero`, levels lie in `ℕ+` | consistent |

The rows for the untouched statements stand as in the previous review, of `d76762b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.1 | GlobalNumberFields `Modulus.spanNat` | yes, pinned Tau Ceti `NumberTheory/NumberField/Global/RayClass/Modulus.lean` | yes: `ofIdeal (span {n})`, so finite part `(n)` and no infinite place (`spanNat_finitePart`, `spanNat_infinitePart`) | the name this pull request corrects |
| 11.1 | GlobalNumberFields `ratModulus`, `ratDirichletEquiv`, `ratDirichletEquiv_absNorm`, `ratDirichletEquiv_induced`, `ratModulus_dvd_ratModulus_iff`, `RayClassCharacter.conductor_finitePart_eq_span`, `RayClassCharacter.conductor_infinitePart_eq_empty_iff_even` | 7 of 7 at the pin (`RayClass/Rat.lean`, `RayClass/Character/Dirichlet.lean`) | yes: `ratModulus n` has finite part `(n)` and the real place | names unchanged |
| 11.1 | AnalyticNumberTheoryPartI §0.30 | yes, on main, "0.30 Rational Dirichlet-to-ray-class dictionary" | yes | unchanged citation |
| 11.1 | LFunctions Layers 0, 3, 4, 5, 8 | yes, on main (Layers 0–8) | yes | unchanged citation |
| Exact supplier contracts, From GlobalNumberFields | `TauCeti.GlobalNumberFields.Modulus.spanNat`, `onIdeals_ratDirichletEquiv_symm` | yes, at the pin | yes | the changed line |

- Change since `d76762b`: 0 lines in the folder. Change against `main`: 5 insertions and 5 deletions in `README.md`, each replacing `ratFiniteModulus` by `Modulus.spanNat`; `ratFiniteModulus` occurs 0 times in the folder and 0 times in the pinned Tau Ceti. No heading, layer, item or Lean declaration removed, renumbered or retitled.
- Title and description against the head. For this folder: "RiemannHypothesisStatementsAndConsequences 11.1: the pinned Tau Ceti has `Modulus.spanNat`, not `ratFiniteModulus`" and "No section is added, renumbered or relabelled" both hold; the text says that it revises roadmaps on `main`; the other pull request that changes this README is named with a stated rebase rule. For the whole change: 16 files in 13 folders, each named in the description; three `Suggested.lean` files change, as it says; five `*Needs:*` items are listed and five such lines change; the part it calls merged is on `main`. Nothing in the text is contradicted by this head, and no change to this folder is left unstated.
- Source locators checked against a text: 0. The changed lines carry no source locator; of the seeded sample only 11.1 lies in them (rows above).
- Library declarations opened at the pin: 14 (`Modulus.spanNat`, `spanNat_def`, `spanNat_finitePart`, `spanNat_infinitePart`, `ratModulus`, the two conductor lemmas of `toPrimitiveRayClassCharacter`, `exists_norm_rieszRemainder_le_rpow_of_zeroFreeRightOf`, and by name and file `ratDirichletEquiv`, its three lemmas, `ratModulus_dvd_ratModulus_iff`, the two `RayClassCharacter.conductor_*` lemmas).
- Cross-roadmap citations resolved: 5 rows above, on main `992c940` and at the pin.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 141 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `sorry` warnings and nothing else. The file is unchanged, so no `#check` probe was rerun.
- Downstream use: not rerun (incremental; no statement changed).

Overlap check: read ZerosOfLFunctions, GeneralizedRiemannHypothesisFromWindowBounds and LFunctions; the one shared object is the rational Dirichlet-to-ray-class dictionary, owned at group level by AnalyticNumberTheoryPartI §0.30, as the equivalence of primitive bundles by this roadmap's 11.1, and as cards by LFunctions Layers 5 and 8, each cited; no second owner. #3027 changes this README too; the description states the order rule.

Source independence: changed passages only; the 5 lines changed against `main` (one library name in five places) compared with 0 sources, none shared; largest share of locators [FormalProof], a code repository cited by file and declaration; arrangement not compared, since no layer is added, removed or reordered.

Research link: 9.2–9.5 and the Riesz remainder of 8.4a are the forms in which the formal proof of the Riemann hypothesis for Dirichlet L-functions cited as [FormalProof] is stated; 9.7–9.9 are the classical conditional consequences (Littlewood; Titchmarsh Ch. XIV; Davenport §§18, 20). Rests on the README's Summary and References.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets are classical: Titchmarsh, Oxford University Press 1986, Ch. XIV; Davenport, Springer GTM 74, 2000; Iwaniec–Kowalski, AMS 2004; Littlewood, Proc. London Math. Soc. (2) 27, 1928. Venues are standard bibliographic data, not reopened at the publishers.

## Not verifiable

- None within the change. The 14 seeded targets outside the changed passages were not reread against their sources: untouched text the change does not affect.
- Whether #6701, #6704 and #6706 are parts of #3027, as the description says: they are open, and their own texts were not read.

## Source issues

- none

## For the human reviewers

- none

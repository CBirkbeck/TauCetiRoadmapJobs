# Review of DGAInfinity (pull request #7019 at 635f4b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `cb36662`. The change adds two Mathlib inputs to the *Needs:* line of §5.6, the homological Yoneda functors `preadditiveYoneda.obj B` and the additive five lemma; both were opened at the pin, a probe that uses them elaborates, and the ladder of five-term sequences in the route meets the five lemma's hypotheses exactly. The folder's text is the one the previous review read, and that review had no findings; its two small corrections are not applied and are repeated here. Accepted, with two small corrections and no format notes, none blocking; nothing is left for a human to decide.

## C01 — The Mathlib entry of the supplier contracts for §5.6 still lists three of its five Mathlib inputs

A reader who goes by the supplier contracts for what §5.6 assumes of Mathlib does not see the two inputs this change adds. The *Needs:* line of §5.6 (lines 1232–1236) now names `CategoryTheory.preadditiveYoneda` and `AddMonoidHom.bijective_of_surjective_of_bijective_of_bijective_of_injective`. The entry under `### From Mathlib` that ends "for the compact objects of §5.6" (lines 2090–2092) still names only `CategoryTheory.Limits.HasCoproducts`, `CategoryTheory.preadditiveCoyoneda` and `CategoryTheory.ObjectProperty.IsStableUnderRetracts`. The fix is to add the two names to that entry, for example "`CategoryTheory.preadditiveYoneda` (sending `Y` to `Hom(−, Y)`, whose objects are homological functors on the opposite category, `Mathlib/CategoryTheory/Triangulated/Yoneda.lean`) and the five lemma `AddMonoidHom.bijective_of_surjective_of_bijective_of_bijective_of_injective` (`Mathlib/Algebra/FiveLemma.lean`)".

## C02 — The route's step that a direct sum of exact sequences of abelian groups is exact is still named only in prose

The route of §5.6 (lines 1226–1227) sums the five-term sequences over `i`, and that sum must be exact before the five lemma applies. The change completes the *Needs:* line with the route's Mathlib inputs, yet the line names nothing for this step. At the pin Mathlib provides it as the instance `AB4 AddCommGrpCat` in `Mathlib/Algebra/Category/Grp/AB.lean`, derived there from AB5, for coproducts indexed by types in the universe of the groups, which is the indexing §5.6 assumes; a probe that synthesises the instance elaborates. One option is to add "the instance `AB4 AddCommGrpCat` (coproducts of exact sequences of abelian groups are exact, `Mathlib/Algebra/Category/Grp/AB.lean`)" to the *Needs:* line and to the contract entry of C01.

## Verified sound

Previous review (at 56298b1, accepted): no findings to repair. Its C01 (contract entry, lines 2090–2092 unchanged) and C02 (*Needs:* line names nothing for exactness of the sum) are not applied: the folder is byte-identical between the two heads.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.6, compact objects are thick | `T = D(k)`, `k` a field; `X = 0`; empty family | `Hom(k, ⨁Yᵢ) = H⁰(⨁Yᵢ) = ⨁H⁰(Yᵢ)`; `Hom(0, −)`: `0 → 0`; empty family: `0 → Hom(X, 0) = 0` | holds | none |
| §5.6 extension step against the Mathlib five lemma | rows `⨁ᵢ Hom(−, Yᵢ)` and `Hom(−, ⨁Yᵢ)` on `Y[1], X[1], Z, Y, X` | lemma asks `i₁` onto (`Y[1]`), `i₂, i₄` bijective (`X[1]`, `Y`), `i₅` injective (`X`); compactness of `X, Y` and shifts gives all four; concludes `i₃` (`Z`) bijective | hypotheses match | none |
| `preadditiveYoneda.obj B` is homological | `C` pretriangulated, `B : C` | instance found with `Pretriangulated.Opposite` open (the opposite triangulated structure is scoped) | true as cited | none |
| direct sum of exact sequences is exact | `AddCommGrpCat.{u}` | `AB4 AddCommGrpCat` synthesised | in Mathlib, not named | C02 |
| §5.6 Check 1 | `D(k)`; cone of `0 : k → k`; `⨁_ℕ k` | cone `k ⊕ k[1]`: `Hom = ⨁ₙ (H⁰ ⊕ H⁻¹)(Yₙ)`, bijective; identity of `⨁_ℕ k` has infinitely many nonzero components, not in the image | true | none |
| §5.6 Check 2 | `D(ℤ)`, `ℤ →p ℤ → ℤ/p` | `Hom(ℤ/p, ⨁_ℕ ℤ/p)`: image of `1` lies in finitely many summands, so the group is `⨁_ℕ ℤ/p` | true | none |
| §5.6 Check 3 | empty family | sets: `∐∅ = ∅` against `Hom(X, 0) = {0}`, never bijective; groups: `0 → 0` | true | none |
| contract entry for §5.6 | against the *Needs:* line | 3 of 5 Mathlib inputs named; `preadditiveYoneda` and the five lemma absent | incomplete | C01 |
| headline `exists_homotopy_inverse_of_isQuasiIso` | `A = B = 0`; over `ℤ`, `(ℤ →2 ℤ) → ℤ/2` | zero case: `g = id`; over `ℤ`: `Hom(ℤ/2, ℤ) = 0`, so no inverse up to homotopy; Lean has `[Field K]` | field needed and present | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.6 | DGAInfinity §5.5 (own) | yes | yes: compact objects, `D(C)` | own section |
| §5.6 | Mathlib `CategoryTheory.preadditiveYoneda`, homological instance | yes, `Mathlib/CategoryTheory/Triangulated/Yoneda.lean` | yes | scoped opposite structure |
| §5.6 | Mathlib `AddMonoidHom.bijective_of_surjective_of_bijective_of_bijective_of_injective` | yes, `Mathlib/Algebra/FiveLemma.lean` (additive form generated from the group form) | yes: exact rows, commuting squares | additive groups |
| §5.6 | Mathlib `preadditiveCoyoneda`, `HasCoproducts`, `ObjectProperty.IsTriangulated`, `ObjectProperty.IsStableUnderRetracts` | yes | yes | untouched entries |

No section the change touches cites another roadmap.

- Library declarations opened at the pin: 7 (`preadditiveYoneda` and `preadditiveCoyoneda` homological instances; both five lemmas of `Mathlib/Algebra/FiveLemma.lean`; `AB4 AddCommGrpCat`; `ObjectProperty.IsTriangulated`; `ObjectProperty.IsStableUnderRetracts` in `Mathlib/CategoryTheory/ObjectProperty/Retract.lean`). A probe with both instances, `AB4` and the three `#check`s elaborates without error.
- `Suggested.lean` elaborated with `lake env lean`: three `sorry` warnings, nothing else. It is unchanged by the pull request.
- Dependency check: `depcheck: 39 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every automatic check passed.
- Record: merge base against head, no layer, heading or Lean declaration removed, added or retitled; §5.6 keeps its id and subject.
- Seeded sample: none of the 15 targets lies in the changed passage or is affected by it. Source locators checked against the text: 0 (the change adds none).
- Other open pull requests changing this roadmap (#3364, #5417, #6850) merge cleanly with this head. No change outside the pull request's own folders.
- Pull request text: the DGAInfinity row of the description agrees with the diff. Its statements on PolynomialsOverFiniteFields and SolvingPolynomialEquationsByRadicals describe a later head of the pull request (two commits after the one reviewed), where they hold.
- Overlap check: read LocalizationOfDGCategories (open), TriangulatedGenerationAndDecompositionsDictionary (open), HochschildHomologyAndHKR (main), ZigzagPreprojective (main), RationalHomotopyModels (main); the one object the change touches, thickness of the compact objects (§5.6), is owned by DGAInfinity and restated by none of them.

Source independence: changed passages only; 1 passage (the *Needs:* line of §5.6) compared with the 2 Mathlib files it names, nothing shared beyond declaration names; largest share KellerIntro2001; arrangement not compared, as no layer is added, removed or reordered.

Research link: from the README's overview and References: Kadeishvili's minimal models, the `A∞` Whitehead theorem and unit strictification (Keller 2001, 2006), Keller's derived Morita theory (1994), relative Koszul duality; §5.6 is the thickness of compact objects (Neeman 1992) that TensorTriangularGeometryDictionary §5.1 uses.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as in the previous review: Keller, Ann. Sci. Éc. Norm. Supér. 27 (1994); Keller, Homology Homotopy Appl. 3 (2001); Toën, Invent. Math. 167 (2007); venues as the README gives them, not reverified this round.

## Not verifiable

- Neeman 1992, Def 0.2, p. 548, the locator of §5.6, which the change leaves untouched: not reopened in this round.

Automatic checks set aside as false positives: the citation lookup reports the fully qualified name of the grading predicate of §0.1 (README line 235) as declared nowhere; `Suggested.lean` declares it as `InternalGrading.IsHomogeneous` inside the namespace `TauCetiRoadmap.DGAInfinity`.

## Source issues

- none

## For the human reviewers

- none

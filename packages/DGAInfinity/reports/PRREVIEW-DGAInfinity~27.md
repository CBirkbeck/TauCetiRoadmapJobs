# Review of DGAInfinity (pull request #7019 at 56298b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `cb36662`. The change adds two Mathlib inputs to the *Needs:* line of §5.6: the homological Yoneda functors `preadditiveYoneda.obj B` and the additive five lemma. Both exist at the pin with hypotheses that cover the route's use, and the route of §5.6 checks out (the ladder of five-term sequences meets the five lemma's surjective, bijective, bijective, injective hypotheses exactly). Accepted, with two small corrections and no format notes: the Mathlib entry of the supplier contracts for §5.6 was not updated to match, and the route's step that a direct sum of exact sequences is exact is still named only in prose. None of the 15 seeded sample targets falls in the changed passage, and nothing is left for a human to decide.

## C01 — The Mathlib entry of the supplier contracts for §5.6 still lists three of its five Mathlib inputs

A reader who goes by the supplier contracts for what §5.6 assumes of Mathlib will not see the two inputs this change adds. The *Needs:* line of §5.6 (lines 1232–1236) now names `CategoryTheory.preadditiveYoneda` and `AddMonoidHom.bijective_of_surjective_of_bijective_of_bijective_of_injective`. The entry under `### From Mathlib` that closes "for the compact objects of §5.6" (lines 2090–2092) still names only `CategoryTheory.Limits.HasCoproducts`, `CategoryTheory.preadditiveCoyoneda` and `CategoryTheory.ObjectProperty.IsStableUnderRetracts`. The fix is to add the two names to that entry, for example "`CategoryTheory.preadditiveYoneda` (sending `Y` to `Hom(−, Y)`, a homological functor on the opposite category, `Mathlib/CategoryTheory/Triangulated/Yoneda.lean`) and the five lemma `AddMonoidHom.bijective_of_surjective_of_bijective_of_bijective_of_injective` (`Mathlib/Algebra/FiveLemma.lean`)".

## C02 — The route's step that a direct sum of exact sequences of abelian groups is exact is still named only in prose

The route of §5.6 (lines 1226–1227) sums the five-term sequences over `i`. That sum has to be exact before the five lemma applies. This change was meant to complete the *Needs:* line with the route's Mathlib inputs, but the line still does not name the input that gives this step. At the pin Mathlib provides it as the instance `AB4 AddCommGrpCat` in `Mathlib/Algebra/Category/Grp/AB.lean`, which is derived there from AB5. The coproducts are indexed by types in the universe of the groups, as §5.6 requires, and a probe that synthesises the instance elaborates. One option is to add "the instance `AB4 AddCommGrpCat` (coproducts of exact sequences of abelian groups are exact, `Mathlib/Algebra/Category/Grp/AB.lean`)" to the *Needs:* line, and to the contract entry of C01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.6, compact objects are thick (route as cited) | `T = D(k)`, `k` a field; the zero object; the empty family | `Hom(k, ⨁Yᵢ) = H⁰(⨁Yᵢ) = ⨁H⁰(Yᵢ)`, bijective; `Hom(0, −) = 0` on both sides; empty family `0 → Hom(X, 0) = 0` | holds | none |
| §5.6 extension step against the Mathlib five lemma | rows `Mⱼ = ⨁ᵢ Hom(−, Yᵢ)`, `Nⱼ = Hom(−, ⨁Yᵢ)` on `Y[1], X[1], Z, Y, X` | lemma needs `i₁` onto (`Y[1]`), `i₂, i₄` bijective (`X[1], Y`), `i₅` injective (`X`) ⇒ `i₃` bijective (`Z`); compactness of `X, Y` supplies all four | hypotheses match | none |
| `preadditiveYoneda.obj B` homological | `C` pretriangulated, `B : C` | instance synthesised with `Pretriangulated.Opposite` open; without it `HasShift Cᵒᵖ ℤ` fails | true as cited (scoped instance) | none |
| direct sum of exact sequences exact | `AddCommGrpCat.{u}` | `AB4 AddCommGrpCat` synthesised | provided by Mathlib, not named | C02 |
| §5.6 Check 1 | `D(k)`; `Cone(0 : k → k)`; `⨁_ℕ k` | cone is `k ⊕ k[1]`, `Hom = ⨁ₙ(H⁰ ⊕ H⁻¹)(Yₙ)`, bijective; identity of `⨁_ℕ k` hits infinitely many summands, not in image | true | none |
| §5.6 Check 2 | `D(ℤ)`, triangle `ℤ →p ℤ → ℤ/p → ℤ[1]` | `Hom(ℤ/p, ⨁ℤ/p) = Hom_Ab(ℤ/p, ⨁ℤ/p) = ⨁ℤ/p` (image of `1` in finitely many summands) | true | none |
| §5.6 Check 3 | empty family | sets: `∐∅ = ∅` versus `Hom(X, 0) = {0}`, never bijective; groups: `0 → 0`, bijective | true | none |
| contracts entry for §5.6 | against the *Needs:* line | entry names 3 of the 5 Mathlib inputs; lacks `preadditiveYoneda` and the five lemma | incomplete | C01 |
| headline `exists_homotopy_inverse_of_isQuasiIso` | `A = B = 0`; over `ℤ`, `(ℤ →2 ℤ) → ℤ/2` | zero case: `g = id`, `H = 0`; over `ℤ`, `Hom(ℤ/2, ℤ) = 0` forces `g₁ = 0`, `f₁g₁ = 0 ≠ id` with no homotopy | field needed; Lean has `[Field K]` | none |
| headline `exists_strictUnit_isQuasiIso_of_cohomologicallyUnital` | `A = K`, `m₂` multiplication | already strictly unital: `B = A`, `e = 1`, `f = id`; `B` in the universe of `A` | holds | none |
| headline `exists_strictUnit_isIso_of_isMinimal` | minimal, in degree 0 | `mₙ` has degree `2 − n`, so `mₙ = 0` for `n ≠ 2`; cohomological unit strict; `f = id` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.6 | DGAInfinity §5.5 (own) | yes, line 1195 | yes: compactness and `D(C)` | own section |
| §5.6 | Mathlib `CategoryTheory.preadditiveYoneda` and its homological instance | yes, `Mathlib/CategoryTheory/Triangulated/Yoneda.lean` | yes: `(preadditiveYoneda.obj B).IsHomological` | opposite structure scoped |
| §5.6 | Mathlib `AddMonoidHom.bijective_of_surjective_of_bijective_of_bijective_of_injective` | yes, `Mathlib/Algebra/FiveLemma.lean` (from `to_additive`) | yes: exact rows, commuting squares | additive groups |
| §5.6 | Mathlib `preadditiveCoyoneda`, `HasCoproducts`, `ObjectProperty.IsTriangulated`, `ObjectProperty.IsStableUnderRetracts` | yes | yes | entries untouched |

No section the change touches cites another roadmap.

- Library declarations opened at the pin: 8 (`preadditiveYoneda`, `preadditiveCoyoneda` in `Mathlib/CategoryTheory/Preadditive/Yoneda/Basic.lean`; both homological instances in `Mathlib/CategoryTheory/Triangulated/Yoneda.lean`; the five lemma in `Mathlib/Algebra/FiveLemma.lean`; `AB4 AddCommGrpCat` in `Mathlib/Algebra/Category/Grp/AB.lean`; `ObjectProperty.IsTriangulated`, `ObjectProperty.IsStableUnderRetracts`); a probe that synthesises both instances elaborates without error.
- `Suggested.lean` elaborated with `lake env lean`: three `sorry` warnings and nothing else. It is unchanged by this pull request; its three elaborated types match README §3.5.
- Dependency check: `depcheck: 42 roadmaps, 157 edges, 0 problem(s)`. Every automatic check passed; the one note is about the bare `import Mathlib` (form, not raised).
- Record: README at merge base against head: no layer, heading or Lean declaration removed, added or retitled. §5.6 keeps its id and subject. Its consumer on main, TensorTriangularGeometryDictionary §5.1 (README lines 761, 764), still resolves.
- Other open pull requests changing this roadmap: #3364 (Layer 11), #5417 (meta), #6850 (adds §5.7 after the Checks of §5.6). All merge cleanly with this head, and none touches the changed lines.
- No change outside the pull request's own folders.
- Overlap check: read LocalizationOfDGCategories (open), TriangulatedGenerationAndDecompositionsDictionary (open), HochschildHomologyAndHKR (main), ZigzagPreprojective (main), RationalHomotopyModels (main). The one object the change touches is the thickness of the compact objects (§5.6), and DGAInfinity owns it. LocalizationOfDGCategories §3.3 cites DGAInfinity §5.5 and restates nothing of §5.6, and the others do not state it.
- Source independence: changed passages only. One passage, the *Needs:* line of §5.6, was compared with the two Mathlib files it names; they share nothing beyond declaration names. The largest share of the README's locators is KellerIntro2001, about 19 of some 70 author-named citations in the layers. The arrangement was not compared, since no layer was added, removed or reordered.
- Research link: from the README overview and References. The headline targets are Kadeishvili's minimal-model theorem, the `A∞` Whitehead theorem and unit strictification (Keller 2001, 2006), Keller's derived Morita theorem (Keller 1994) and relative Koszul duality. §5.6 is Neeman's thickness of compact objects (Neeman 1992), which TensorTriangularGeometryDictionary §5.1 uses.
- Scope: mainstream mathematics — Keller, *Deriving DG categories*, Ann. Sci. Éc. Norm. Supér. 27 (1994), verified on the Numdam cover of the text read, carries the derived Morita theorem. Keller's `A∞` introduction (Homology Homotopy Appl. 3, 2001) and Toën (Invent. Math. 167, 2007) are as the README gives them; their arXiv versions were read.

## Not verifiable

- Neeman 1992, Def 0.2, p. 548, the locator of §5.6, which the change leaves untouched: the manifest has no entry for it, and it was not fetched because this review edits no manifest.

Automatic checks set aside as false positives: the citation lookup reports the fully qualified name of the grading predicate of §0.1 (README line 235) as declared nowhere. `Suggested.lean` declares it as `InternalGrading.IsHomogeneous` inside the namespace `TauCetiRoadmap.DGAInfinity`.

## Source issues

- none

## For the human reviewers

- none

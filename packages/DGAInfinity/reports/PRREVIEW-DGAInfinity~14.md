# Review of DGAInfinity (pull request #6552 at 45a2268)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 43 changed lines since `b2acf25`. The change is one supplier section, §2.5 (`A∞` functors with two entries), at the end of Layer 2; I recomputed its `k = l = 1` equation and its DG Check, read its locators in Lyubashenko's paper, opened its Tau Ceti declarations at the pin, and checked duplication and the direction of supply. It is accepted with no finding: the definition, the restriction to one entry, the composition statement and the placement of the Koszul sign on the two composites are right. There are four small corrections (the cited passages treat algebras only; the paper has no References entry; the `k = l = 1` equation holds up to an overall sign `(−1)^{|f||g|}`; one on untouched text) and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — The passages cited for the categorical definition of §2.5 treat `A∞` algebras only; *Category of A∞-categories*, already in the References, states the many-object form

A reader who follows the citation at line 716 for the equations of a functor between categories finds them only for algebras. In *A∞-morphisms with several entries* (arXiv:1205.6072v1), §0.25 with (0.10) defines morphisms with several arguments of `A∞` algebras as augmented DG coalgebra maps out of a tensor product of tensor coalgebras; §2.6 with Proposition 2.7 gives their operadic form, again for algebras; §0.2 only remarks that dg-quivers have an external product `⊠` with objects `Ob A × Ob B` and that `A∞` categories are the expected generalisation.

The many-object statement is in Lyubashenko's *Category of A∞-categories* (arXiv math/0210047v7): §3.2 describes cocategory homomorphisms `TA ⊗ TC → TB` by components `φ_{nm}` with `φ₀₀ = 0` over an object map `Ob A × Ob C → Ob B`, and §5.3 calls such a map commuting with the differentials an `A∞` functor in a generalised sense. Citing those two sections for the categorical form at line 716, and keeping the 2015 paper for the one-object Check at line 735, makes each citation say what its source gives.

## C02 — The References have no entry for *A∞-morphisms with several entries*, which §2.5 cites twice

The paper is named at lines 716 and 736 by title only; the References list Lyubashenko's 2003 paper, Lyubashenko–Ovsienko and Lyubashenko–Manzyuk, and not this one. The section numbers cited (§0.2, §0.25, (0.10), §2.6) are those of arXiv:1205.6072v1, which I read. One entry with the journal data (*Theory Appl. Categ.* 30 (2015)), the arXiv id and the words "numbered as in the arXiv version" would let a reader find the passages; a supplier addition may add such an entry to this list.

## C03 — Under the unsuspension of Convention 8, the `k = l = 1` equation carries an overall sign `(−1)^{|f||g|}`, so "is `m₁ F^{(1,1)}(f, g) ± …`" (lines 723–727) fails as written when `f` and `g` both have odd degree

An implementer who unsuspends as Convention 8 does for one entry, `F^{(k,l)} = s⁻¹ ∘ φ_{kl} ∘ (s^{⊗k} ⊗ s^{⊗l})`, cannot reach the stated form, whose leading term has coefficient `+1`. The computation: the length-two part of `φ(sf ⊗ sg)` is `φ₁₀(sf) ⊗ φ₀₁(sg) + (−1)^{(|f|−1)(|g|−1)} φ₀₁(sg) ⊗ φ₁₀(sf)`, from the coproduct of the tensor product of coalgebras, and `b₂(sx ⊗ sy) = (−1)^{|x|} s m₂(x, y)`, `φ₁₁(sf ⊗ sg) = (−1)^{|f|} s F^{(1,1)}(f, g)`. With `D = F^{(0,1)}(g) ∘ F^{(1,0)}(f) − (−1)^{|f||g|} F^{(1,0)}(f) ∘ F^{(0,1)}(g)`, the difference the text names, the equation is

    D = (−1)^{|f||g|} ( m₁F^{(1,1)}(f, g) + F^{(1,1)}(m₁f, g) + (−1)^{|f|} F^{(1,1)}(f, m₁g) ).

The side of the composites and their relative sign are as the text says, and the consequence on cohomology is unaffected. Writing "is `(−1)^{|f||g|}` times the differential of `F^{(1,1)}`", or "`±(m₁ F^{(1,1)}(f, g) ± …)`" with the unsuspension of `F^{(1,1)}` named, makes the target provable as stated.

## C04 — Untouched text: §0.2 (README line 294) names `TauCeti.ReducedTensorWords.coalgHomEquivTaylor`, which the pinned Tau Ceti does not declare

§2.5 rests on §0.2 for the correspondence between coalgebra maps and their Taylor coefficients, and that name occurs nowhere at the pin. The pin has `LinearMap.IsConilpotent.coalgHomEquiv` (`TauCeti/LinearAlgebra/TensorCoalgebra/Cofree.lean`). The open pull request #5319, which also changes this folder, already writes that name at this place, so nothing is asked here.

## N01 — The Downstream consumers list does not name WrappedFukayaCategoriesDictionary, the roadmap that uses §2.5

One entry naming §2.5 and the other sections that roadmap uses (§§2.3, 2.4, 5.2, 7.3) would let a reader of this roadmap find its user.

## N02 — "go to an element of `C(F(X_0, Y_0), F(X_k, Y_l))` of degree `1 − k − l`" (line 709) reads as the degree of the value

"components, multilinear maps of degree `1 − k − l` into `C(…)`" says what is meant, as the third Check reads it.

## N03 — Untouched text: the References link for *Category of A∞-categories* (line 2265) returns 404

arXiv math/0210047 is an open copy.

## Questions for the author

- Does the published version of *A∞-morphisms with several entries* (*Theory Appl. Categ.* 30) keep the arXiv numbering §0.25, (0.10), §2.6? I could read only arXiv v1: the journal's host is not one the sources service reads.

## Previous review

The previous review of this head had no finding. Its four small corrections and three format notes concern text this head has not changed; I rechecked each and they stand as C01–C04 and N01–N03 above, except that the journal numbering it gave for the 2015 paper is now a question, since I could not read that version.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §2.5: degrees of components | `k + l = 1`; `k = l = 1` | `s^{⊗(k+l)}` degree `−(k+l)`, `s⁻¹` degree `+1`: `1−k−l` = `0`, resp. `−1` | agrees |
| §2.5: empty strings | `k = l = 0` | excluded in text; Lyu15 §0.25: restriction to `T⁰ ⊗ T⁰` vanishes; Lyu03 §3.2: `φ₀₀ = 0` | agrees |
| §2.5: `F(−, Y)` is an `A∞` functor | string of `B` empty at `Y` | `Δ(1_Y) = 1_Y ⊗ 1_Y`, `b(1_Y) = 0`: `Tᶜ(sA) ⊗ k·1_Y ≅ Tᶜ(sA)` as DG coalgebras; restriction is a DG coalgebra map | agrees |
| §2.5: `k = l = 1` equation | `\|f\|, \|g\|` odd; `\|f\|` even | `D = (−1)^{\|f\|\|g\|}(m₁F¹¹ + F¹¹(m₁f,g) + (−1)^{\|f\|}F¹¹(f,m₁g))`; text: leading `+m₁F¹¹`; odd–odd factor `−1` | C03 |
| §2.5: cohomology consequence | `f`, `g` cycles | `D = ±m₁F¹¹(f,g)`, exact: `[F⁰¹g][F¹⁰f] = (−1)^{\|f\|\|g\|}[F¹⁰f][F⁰¹g]` | agrees |
| §2.5: pre- and postcomposition | identities; `Ĝ ⊗ Ĥ` | `Ĝ`, `Ĥ` of degree 0: tensor is a coalgebra map commuting with `b⊗1+1⊗b`, no sign; identities return `F` | agrees |
| Check 2 (DG functor out of `A ⊗ B`) | odd–odd; even; `(k,l) = (2,1)` | Keller order: `(id⊗g)(f⊗id) = (−1)^{\|f\|\|g\|} f⊗g`, `(f⊗id)(id⊗g) = f⊗g`; `D = 0`; unsigned difference `−2 f⊗g`; `(2,1)`: every term `0` | agrees |
| Check 2 against the pin | `dgComp_dgTensorHom` | diagrammatic sign `(−1)^{q p′}`: `(f⊗id)≫(id⊗g)` sign `+`, `(id⊗g)≫(f⊗id)` sign `(−1)^{\|f\|\|g\|}`; via Convention 7 the Keller values above | agrees |
| Check 1 (one object) | one-object categories | `⊠ = ⊗` when `Ob = {∗}` (Lyu15 §0.2); morphisms with 2 arguments are augmented DG coalgebra maps (§0.25) | agrees |
| Check 3 | `k + l = 1` | `1 − 1 = 0`; `F^{(1,0)}`, `F^{(0,1)}` are the arity-one parts of `F(−,Y)`, `F(X,−)` | agrees |
| Locators of line 716 | Lyu15 arXiv v1; Lyu03 arXiv v7 | §0.25, (0.10), §2.6, Prop. 2.7: algebras; §0.2: remark on `⊠`; categories: Lyu03 §3.2, §5.3 | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.5 | no other roadmap (Conventions 5, 8; §§0.2, 2.3; Tau Ceti `TauCeti.tensorEnrichedCategory`) | own units at this head; the declaration at the pin | yes | §0.2's Lean name: C04 |

- Changed passages: §2.5 only, 43 lines added and none removed; 12 layers before and after; no list line added; `Suggested.lean` unchanged; no change outside the three folders the pull request owns (the outside diff is empty).
- Source locators checked: 5 in Lyu15 arXiv v1 (§0.2 at lines 86–101, §0.25 and (0.10) at lines 526–555, §2.6 and Proposition 2.7 at lines 3642–3678) and 2 in Lyu03 arXiv v7 (§3.2 at lines 444–459, §5.3 at lines 885–892). The locators of §2.5 are those the consumer's README gives (its §7.1 and its DGAInfinity contract).
- Library declarations opened at the pin: `TauCeti.tensorEnrichedCategory` (`TauCeti/CategoryTheory/Enriched/TensorProduct.lean`), `TauCeti.dgComp_dgTensorHom` (`TauCeti/CategoryTheory/DG/TensorProduct.lean`), `LinearMap.IsConilpotent.coalgHomEquiv` (`TauCeti/LinearAlgebra/TensorCoalgebra/Cofree.lean`); `coalgHomEquivTaylor` occurs nowhere in the pin.
- Cross-roadmap citations resolved: the consumer's three citations of §2.5 (its §7.1, its scope paragraph, its DGAInfinity contract) match the section: object map, components and degrees, coalgebra-map form, one-entry restriction, composites on cohomology.
- Duplication by object: a search of every roadmap on main and at the open heads, and of the pinned Tau Ceti and Mathlib, for functors with two or several entries, multifunctors and bifunctors of `A∞` categories finds no other statement of the notion. The other open pull requests that change this folder (#3364, #5319, #5417) add no §2.5; #5319 adds a §8.5 in another layer.
- Dependency check: `depcheck: 36 roadmaps, 145 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: three `sorry` warnings (lines 101, 114, 125), nothing else.
- Downstream use: the consumer's Künneth functor as a functor with two entries, 5 clauses: object map `Ob A × Ob B → Ob C` → §2.5; components `F^{(k,l)}` of degree `1 − k − l` → §2.5; coalgebra map intertwining `b ⊗ 1 + 1 ⊗ b` with `b` → §2.5 with Convention 8 and §0.2; one-entry restrictions → §2.5 with §2.3; composites agreeing up to the Koszul sign on cohomology → §2.5 (overall sign of the equation: C03).

Overlap check: read LocalizationOfDGCategories (open), HochschildHomologyAndHKR, ZigzagPreprojective, RationalHomotopyModels (main); nothing shared. LocalizationOfDGCategories treats several variables through the derived tensor product of DG categories and DG multifunctors, not through `A∞` functors with two entries.

Source independence: changed passages only: 6 passages of §2.5 (two paragraphs, three Checks, the citation sentence) compared with 2 sources (Lyu15 arXiv v1; Lyu03 arXiv v7), none shared beyond standard terms; largest share Lyu15, 5 of 5 locators in the changed passages; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the headlines are Kadeishvili's minimal-model theorem, homotopy inversion of `A∞` quasi-isomorphisms, Keller's derived Morita theory (1994) and Koszul duality; §2.5 is the notion (Lyubashenko 2003, 2015) in which Ganatra–Pardon–Shende state the Künneth functor of wrapped Fukaya categories. Rests on the README overview and the consumer's §7.1.

## Not verifiable

- The seeded-sample targets (§§0.1, 0.4, 1.2, 1.3, 5.3, 6.2, 8.2–8.4, 9.3, 9.4, 10.5, 11.1, 11.3, 11.4) lie in untouched text the change does not affect; they were not read against their sources in this review of the change.
- The journal version of *A∞-morphisms with several entries* (*Theory Appl. Categ.* 30): its host is not one the sources service reads; arXiv v1 was read instead.
- Ganatra–Pardon–Shende, cited by the consumer for the Künneth functor, was not read: it is outside this folder.

Automatic checks set aside as false positives: the citation lead that §0.1's `TauCetiRoadmap.DGAInfinity.InternalGrading.IsHomogeneous` is declared nowhere, although `Suggested.lean` declares it at line 81 inside the namespace `TauCetiRoadmap.DGAInfinity`.

## Source issues

- none

## For the human reviewers

- none

# Review of DGAInfinity (pull request #6850 at 030ec59)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 33 changed lines since `ecfde0d`. The only change is the supplier addition §5.6 at the end of Layer 5: `H⁰(tw A)` is triangulated, with the cone description, the reduction of a twisted object to iterated cones, the full-subcategory clause and the comparison with the DG case. I checked each of these, the route through modules and the Check against Keller's *Introduction*, Sections 4.2, 7.2, 7.5 and 7.6, and against the pinned Tau Ceti. All of them hold at the roadmap's generality (a commutative ring, strict identities), and no other roadmap, Mathlib or Tau Ceti already states this result. There are no findings, so the verdict is accepted, with three small corrections and two format notes, none of them blocking: the main one is that a different §5.6 added by another open pull request means this section must be renumbered when that pull request merges. Nothing is left for a human to decide.

## C01 — Another open pull request adds a different §5.6 to DGAInfinity, so the second to merge has to renumber its section and the citations of it

The TensorTriangularGeometryDictionary pull request (#6567) adds `### 5.6 Compact objects form a thick subcategory` to DGAInfinity at the same place, the end of Layer 5 (line 1168 of its head's DGAInfinity README). It cites that section from its own README at lines 761, 764, 868 and 1406. This pull request's description puts that pull request first in the shared-folder order for `DGAInfinity`. So when this one is rebased, the section added here becomes §5.7. The citations of it in TriangulatedGenerationAndDecompositionsDictionary also change: the 9.1 preamble (line 1024), 9.1(i) (line 1042), the *Needs:* line of 9.1 (line 1048), the Layer 9 Dependencies (line 1072) and the supplier-contract entry (line 1288). The second to merge renumbers its addition and its citations.

## C02 — The description says the change adds several sections to DGAInfinity, but it adds one, and the description does not name it

The sentence "Supplier additions: `TauCetiRoadmap/DGAInfinity` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)" describes a plural change, but the head adds one section. A reader of the description cannot tell which statement DGAInfinity gains. Suggested text: "Supplier addition: `TauCetiRoadmap/DGAInfinity` §5.6, the triangulated homotopy category of `A∞` twisted objects, at the end of Layer 5, cited from 9.1; nothing else in that folder changes."

## C03 — The route in §5.6 cites §2.4 for strictly unital `A∞` modules, but strictly unital modules are defined in §5.1

At line 1228 the route opens with "The DG category of strictly unital right `A∞` modules (§2.4)". §2.4 defines right `A∞` modules over an `A∞` category and their DG category without any unitality condition. "Strictly unital `A∞` modules" are first defined in §5.1. A reader who follows the pointer does not find the object it names. The *Needs:* line already lists §5.1, so the fix is only to write "(§§2.4, 5.1)" there.

## N01 — The *Needs:* line of §5.6 (line 1238) ends "Tau Ceti as above", but the section names no Tau Ceti declaration

It could name what the route uses: `TauCeti.AInfinityRightModule.yonedaHomotopyEquiv`, the Yoneda lemma over a commutative ring behind the quasi-full-faithfulness step, and `TauCeti.DGTwistedObject.isTriangulated_oneSided`, reached through §5.4. Or it could say "Tau Ceti as in §§2.4, 5.4".

## N02 — A suggested extra Check: the only Check of §5.6 has `m_n = 0` for `n ≥ 3`, where §5.4 already decides everything

A Check that involves the higher operations would test what is new here. One option: the inclusion `Y → Cone(f)` is closed in `tw A`. By Keller's formula for the twisted `m₁`, its value is `−m₂(δ_Cone, e) + m₂(e, δ_Y) = 0`, and every term `m_n(…, e, …)` with `n ≥ 3` vanishes only because the identities are strict. The check shows why the section assumes strict identities.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.6: `H⁰(tw A)` triangulated, over commutative `k`, strict identities | `A` = field `k` with only `m₂`; `A` = `ℤ`, one object; `A` empty | `k`: `K^b(f.d. vect)` ≃ graded vect; `ℤ`: `K^b(f.g. free ℤ-modules)`; empty: zero category, all triangulated | holds | none |
| §5.6: cone of closed degree-0 `f` on `Y ⊕ X[1]`, triangles iso to cone triangles | `A = k`; `f = 0`, `f = id_k` | `Cone(0) = k ⊕ k[1]`, total cohomology of dimension 2; `End(Cone(id))` in `H⁰` is 0, a zero object | holds | none |
| §5.6: the triangle maps are closed (uses strict identities) | Keller 7.6, the even-degree twisted `m₁` on the identity block | `m₁(e) − m₂(δ_Y, e) + m₂(e, δ_Y) = 0 − δ_Y + δ_Y = 0`; `m_n(…e…) = 0`, `n ≠ 2`, removes higher terms | holds | N02 |
| §5.6: `r ≥ 1` terms give `r − 1` cones, splitting off the last term | `r = 0, 1, 2`, with Keller's `δ_ij = 0` for `i ≥ j` | `r=0`: empty object, zero; `r=1`: `(A, n)`, 0 cones; `r=2`: `Cone(δ₁₂ : A₂[−1] → A₁)`, 1 cone; the last term receives no `δ` | holds | none |
| §5.6: `tw A′ → tw A` strict and fully faithful; essential image the least iso-closed triangulated subcategory containing `A′` | `A′ = ∅`; `A′ = A` | `∅`: image = zero objects, the least such; `A′ = A`: objects are iterated cones, image = all of `H⁰(tw A)` | holds | none |
| §5.6: DG case = §5.4 under the comparison of §5.2 | one-object DG `k` | (7.1) gives `dδ − δ² = 0`; with `δ_BK = −δ`: `dδ_BK + δ_BK² = 0`, Tau Ceti's equation (Convention 10) | consistent | none |
| §5.6 route: the homotopy category is `D_∞(A)` over a field only | Keller Intro 4.2 Theorem and the remark after it | over a field every quasi-isomorphism is a homotopy equivalence; over a ring this fails; the route claims it over a field only | holds | none |
| §5.6 route: Yoneda is quasi-fully faithful on `tw A` over a ring | Tau Ceti Yoneda lemma; finite level filtration | `yonedaHomotopyEquiv`: `CommRing R`, strict unit, `m₂(x, e) = x`; on graded pieces it is Yoneda on `ZA`; finite filtration gives a quasi-isomorphism | holds | C03, N01 |
| §5.6 route: Keller's `Y₂` extends Yoneda to `tw A` | Keller 7.6, last paragraph | `B ↦ ⊕ Y A_i` with `m_n = Σ (−1)^{t(t−1)/2} m_{n+t}(δ^{⊗t} ⊗ 1)`; the components on morphisms carry `δ`, so cones go to module cones | holds | none |
| §5.6 Check | `A = k`; cones of `0` and `id` | `H⁰(tw k)` ≃ graded vect via cohomology; `dim(k ⊕ k[1]) = 2 ≠ 1`; `Cone(id) ≅ 0` | true | N02 |
| §5.6 placement and id | Layer 5 on main ends at §5.5; old uses of "§5.6" | next free id 5.6; old "§5.6" mentions are GrothendieckEulerForms' (lines 1768, 1772); another open head adds a different §5.6 | placed by the rule; id clash | C01 |
| Headline: Kadeishvili (unchanged) | `Λ(a,b,c)`, `dc = ab`, degrees 1 | `a² = 0`; `h(ab) = c`; `m₃([a],[a],[b]) = ±[ac]`; degree-2 coboundaries = `span(ab)`, so `[ac] ≠ 0` | holds | none |
| Headline: `A∞` Whitehead, unit strictification (unchanged) | complexes (`m_{≥2} = 0`) over a field and over `ℤ` | over a field a quasi-isomorphism splits, giving a homotopy inverse; `(ℤ →2 ℤ) → ℤ/2`: `Hom(ℤ/2, ℤ) = 0`, no inverse (Convention 12's caveat) | holds | none |
| Headline: Keller's derived Morita (unchanged) | `C = k[x]`, `G = k[x] ⊕ k[x][1]` | `End(G)` = graded 2×2 matrices over `k[x]`; `D(k[x]) ≃ D(End G)`, compact ↔ perfect | holds | none |
| Headline: relative Koszul duality (unchanged) | `S = k`, `A = k[x]/(x²)` | `A! = k[y]`; `Ext_A(k, k) = k[y]`, `y` in degree 1; Koszul | holds | none |

Supplier citations of the changed section (§5.6 cites no other roadmap; its internal citations and the consumer's citation of it):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| DGAInfinity §5.6 | DGAInfinity §2.3 | yes | yes | strict identities, full subcategories, strict `A∞` functors, `H⁰` |
| DGAInfinity §5.6 | DGAInfinity §2.4 | yes | yes, except unitality | DG category of modules, quasi-fully faithful Yoneda functor; strictly unital modules are in §5.1 (C03) |
| DGAInfinity §5.6 | DGAInfinity §5.1 | yes | yes | strictly unital modules; `D_∞(A)` = homotopy category over a field |
| DGAInfinity §5.6 | DGAInfinity §5.2 | yes | yes | `ZA`, `tw A` with one-sided objects, DG comparison under `δ = −α` |
| DGAInfinity §5.6 | DGAInfinity §5.4 | yes | yes | one-sided DG twisted objects triangulated, least iso-closed envelope |
| TriangulatedGenerationAndDecompositionsDictionary 9.1 | DGAInfinity §5.6 | yes | yes | triangulated `H⁰(tw C)` and the full-subcategory clause, as 9.1(i) uses them |

Downstream use (for the one consumer of the addition): TriangulatedGenerationAndDecompositionsDictionary 9.1(i) for an `A∞` category `C`, 4 clauses: triangulated `H⁰(tw C)` → DGAInfinity §5.6; twisted objects over the full subcategory on `𝒢` → §5.2 with the full subcategory of §2.3; the least iso-closed triangulated subcategory containing `𝒢` → §5.6, full-subcategory clause; objects of `C` as one-term twisted objects → §5.2 (`A ⊂ ZA`, Keller 7.6).

- Source locators checked against the text: 4 (Keller, *Introduction*, Section 7.5 Theorem with the field hypothesis of 7.2; Section 7.6; Section 4.2 Theorem; Drinfeld, Section 2.4, for wording).
- Library declarations opened at the pin: `TauCeti.AInfinityRightModule.yonedaHomotopyEquiv` (TauCeti/Algebra/Homology/AInfinity/Module/Right/Yoneda.lean, line 579, over `CommRing R`); `TauCeti.AInfinityHomotopyCategory` (TauCeti/CategoryTheory/AInfinity/HomotopyCategory.lean, line 396); `TauCeti.AInfinityCategory` (TauCeti/CategoryTheory/AInfinity/Basic.lean). A search of the pinned Tau Ceti finds no `A∞` twisted objects, so the section duplicates nothing.
- Cross-roadmap citations resolved: 9 (TriangulatedGenerationAndDecompositionsDictionary lines 1024, 1042, 1048, 1072, 1288 against §5.6; the TensorTriangularGeometryDictionary head's DGAInfinity §5.6 and its four citations; WrappedFukayaCategoriesDictionary §6.5 and FukayaTheory against DGAInfinity Layer 5).
- Duplication: a search of the open heads and of main for `A∞` twisted objects with a triangulated `H⁰` finds only this section and its consumer.
- Overlap check: read LocalizationOfDGCategories, HochschildHomologyAndHKR (main and the open heads), ZigzagPreprojective and RationalHomotopyModels; nothing shared. WrappedFukayaCategoriesDictionary and FukayaTheory cite DGAInfinity for twisted complexes and own none.
- Automatic checks: all passed. The only note is the whole-Mathlib import, which is never a finding.
- Elaboration of `Suggested.lean`, which the diff does not change: three `sorry` warnings and nothing else.
- Dependency check: `depcheck: 38 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Source independence: 7 passages compared with 2 sources (KellerIntro2001, Drinfeld2004), changed passages only. None is shared beyond forced terms and formulas: "strict fully faithful `A∞` functor", "`X → Y → Cone(f) → X[1]`", "closed degree-zero morphism". The largest share is KellerIntro2001, about 18 of roughly 64 numbered locators in a rough count. Contents were not compared, because the diff adds, removes or reorders no layer.

Research link: §5.6 is the `A∞` form of the Bondal–Kapranov envelope. Over a field it is Keller's equivalence `H⁰(tw A) ≃ tria A` (Keller 2001, Theorem 7.5). The consumer's split generation of wrapped Fukaya categories (Ganatra–Pardon–Shende 2024, Sections 2.2, A.3) is stated in it. Rests on Keller's text and the two READMEs.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

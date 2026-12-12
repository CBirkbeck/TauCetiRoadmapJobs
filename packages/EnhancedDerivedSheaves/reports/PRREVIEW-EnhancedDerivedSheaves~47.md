# Review of EnhancedDerivedSheaves (pull request #5481 at 0b329ad)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 36 changed lines since `d39b787`. They are one supplier addition, §E5:abstract.6, and one line in the list of downstream consumers. Both findings of the previous review are repaired: the involution of `Cat∞` now has a route whose inputs are supplied (opposites of marked simplicial sets and the localization comparison), and the pairings, their duality functors and the symmetric monoidal duality pairing are stated as targets of the section. The statements, the eighteen HA locators and the six Checks were verified. Accepted, with one small correction and two format notes, none blocking. One question of ownership against an open pull request is left to the human reviewers.

## C01 — The route to *pairingDualityFunctor* does not say why the structure on the source `Cᵒᵖ` of the lax duality functor is the one of *oppositeSymmetricMonoidal*

In the paragraph on pairings (README line 1605) the lax functor `D_λ : Cᵒᵖ → D` is stated "for the structure of *oppositeSymmetricMonoidal* on the source", that is, the structure obtained from the involution R. The route it cites, HA Remark 5.2.2.25, produces a lax functor out of `(Cᵒᵖ)^⊗` with another description: the second factor of the symmetric monoidal refinement of the twisted-arrow pairing `TwArr(C)^⊗ → C^⊗ × (Cᵒᵖ)^⊗`, obtained by regarding `C ↦ (TwArr(C) → C × Cᵒᵖ)` as a product-preserving functor to pairings (HA Example 5.2.2.23, p. 829). The two structures agree: the second projection of that functor is `C ↦ Cᵒᵖ`, which is induced by the same opposite functor on models as R. But the route does not say so, and an implementer has to supply the comparison before the statement as written is reached.

One clause in the route would do, for example: "the symmetric monoidal structure that the twisted-arrow pairing gives `Cᵒᵖ` is that of *oppositeSymmetricMonoidal*, both being induced by the opposite functor on models".

## N01 — Two open pull requests add a §E5:abstract.6 to this roadmap

#3923 adds a different §E5:abstract.6 (bar and cobar resolutions of an adjunction) at the same place; the second to merge renumbers its addition and its citations. The description now says this and names the order, so nothing needs changing here.

## N02 — Twelve of the section's HA locators appear in neither README outside the section itself

The entry for §E5:abstract.6 in StefanichRings' supplier contracts gives six HA locators (Remarks 2.4.2.7, 5.2.2.19, 5.2.2.25, 5.2.5.8, 5.2.5.10 and Corollary 7.3.2.7). The twelve for pairings, twisted arrows and the duality pairing (Definitions 5.2.1.5, 5.2.1.8, 5.2.2.20, 5.2.5.5; Constructions 5.2.1.1, 5.2.1.9, 5.2.1.24, 5.2.5.27; Proposition 5.2.1.3; Remark 5.2.1.28; Variant 5.2.2.24; Lemma 5.2.5.36) stand only in the new section. All twelve were opened in HA and are correct, with the printed pages given, so this is a point of form only; the consumer's entry could mention pairings with these locators.

## Verified sound

Previous findings, at this head:

- R01 (involution of `Cat∞` built from an unsupplied realization homeomorphism): repaired. The section now reads "Here R is constructed without geometric realization (*oppositeInvolution*)", through the opposite of marked simplicial sets and the supplied localization comparison; *oppositeInvolution* is a target and the *Needs* line cites E0.3 and E0.5 for the inputs.
- R02 (pairings unowned): repaired. The new paragraph "Pairings and their duality functors" states pairings, left representability, the duality functor, pairings of symmetric monoidal ∞-categories, the lax refinement and the duality pairing as targets (*pairingDualityFunctor*, *dualityPairing*), with locators, and says the twisted-arrow constructions of the route "are made here".
- C01 (order against #3923): repaired in the description. N01 (consumer entry): repaired, README line 3072.

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| *oppositeInvolution*: `Map^♯(Xᵒᵖ, Zᵒᵖ) ≅ Map^♯(X, Z)ᵒᵖ` | n-simplices, with Tau Ceti `MarkedSSet.mapSharp` (maps `Δ[n]^♯ × X → Y`) | maps `Δ[n]^♯ × Xᵒᵖ → Zᵒᵖ` = maps `(Δ[n]ᵒᵖ)^♯ × X → Z`; `Δ[n]ᵒᵖ ≅ Δ[n]` reverses faces | opposite simplicial set: true |
| *oppositeInvolution*: weak equivalences preserved | `Z = C^♮`; `C = Δ[1]`, a Kan complex | `(C^♮)ᵒᵖ = (Cᵒᵖ)^♮` (same equivalences); every fibrant object is an opposite; `Kᵒᵖ` Kan with the same homotopy groups | true; op∘op = id strictly, so `R∘R ≃ id` |
| *oppositeInvolution*: inputs | G2.11 via F6.5 | marked categorical model with mapping-space test; relative localization universal property; Dwyer–Kan comparison with `N(M^cf)`; all marked simplicial sets cofibrant | supplied |
| *oppositeSymmetricMonoidal*, Check 1 | `Spaces`, cartesian; ∅; a 2-point set | `Spacesᵒᵖ`: `×` is the coproduct, `∗` initial, so cocartesian; ∅ has no unit; `ℤ/2` and `({0,1}, ·)` on two points | true |
| *oppositeSymmetricMonoidal*, Check 2 | any C | unit unchanged; `R∘R ≃ id` gives back C | true |
| *commutativeCoalgebras* | HA Rem. 5.2.2.19 | HA: `coAlg(C) = Alg(Cᵒᵖ)ᵒᵖ`; README: `CAlg(Cᵒᵖ)ᵒᵖ` | commutative analogue, as said |
| *oplaxLeftAdjoint* | F = id; `Δ : D∞(k) → D∞(k)²`, `L = ⊕` | id: identities; unit `(k,k) ↦ k⊕k`, counit the fold, comultiplication `e_i ↦ e_i⊗e_i` | both Checks true |
| *oplaxLeftAdjoint*, locator | HA Cor. 7.3.2.7, p. 1292 | hypotheses: coCartesian fibrations over `O^⊗`, fibrewise right adjoints; `Fᵒᵖ ⊣ Lᵒᵖ` fibrewise | applies; relative right adjoint is a map of ∞-operads |
| pairings, left universal, `D_λ` | HA Def. 5.2.1.5, 5.2.1.8, Constr. 5.2.1.9, p. 807 | right fibration `M → C × D`; final in `M ×_C {X}`; `Map_D(Y, D_λ(X)) ≃` fibre over `(X, Y)` | agree with HA |
| pairing of symmetric monoidal ∞-categories | HA Def. 5.2.2.20, p. 829, `O = Comm` | O-monoidal functor, categorical fibration, right fibration over each colour; `Comm` has one colour ⟨1⟩ | agrees |
| *pairingDualityFunctor*, lax refinement | HA Rem. 5.2.2.25, p. 830; Constr. 5.2.1.24, p. 819; Var. 5.2.2.24, p. 829; Rem. 5.2.1.28, p. 820 | left representable ⇒ `D_λ` lax `E_k`-monoidal; route through `TwArr_λ(C)` and the localization L | correct; source structure identified in C01 |
| *dualityPairing* | HA Def. 5.2.5.5, p. 860; Constr. 5.2.5.27, p. 866; Lemma 5.2.5.36, p. 869 | fibre `Map(X⊗Y, 1)`; `E_k` pairing `D(C)^⊗ → C^⊗ × (C^rev)^⊗`; k = ∞ used in the Lemma's proof; `C^rev ≃ C` for `E_∞` | correct |
| *internalDualLax*, left universal object | closed C | `Map(Y, [X,1]) ≃ Map(Y⊗X, 1) ≃ Map(X⊗Y, 1)`; evaluation after symmetry lies over `(X, [X,1])` | true |
| *internalDualLax*, dualizable case | X dualizable; Y dualizable | `[X⊗Y,1] ≃ [X,[Y,1]] ≃ X^∨⊗[Y,1]`; `[X, Y^∨] ≃ [X,1]⊗Y^∨` | equivalence in both cases |
| *internalDualLax*, Check 1 | `k⊕k`, `e_i ↦ e_i⊗e_i` | `e_i^* e_j^* = δ_ij e_i^*`; unit = fold^* = (1,1) | `k × k`: true |
| *internalDualLax*, Check 2 | `X = Y = ⊕_ℕ k` | `(a)⊗(b) ↦ (a_i b_j)`; image = finite-rank matrices; identity has infinite rank | lax, not strong: true |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| E5:abstract.6 | E5:abstract.1 (*OMonoidalCategory*, *laxMonoidalFunctors*) | yes | yes | lax maps over `O^⊗` |
| E5:abstract.6 | E5:abstract.2 (*commutativeAlgebras*) | yes | yes | |
| E5:abstract.6 | E5:abstract.3 → BordismFormalGroups F6.5 → GeneralizedCohomology G2.11 (relative adjunctions, tensor-compatible localization) | yes, on main | yes | relative right adjoint over `N(Fin_∗)` preserves inert edges (HA 7.3.2.6/7) |
| E5:abstract.6 | E0.7 → F6.5 → G2.11 (general straightening) | yes | yes | identification with `Fun(S, Cat∞)` |
| E5:abstract.6 | E0.5 → F6.5 → G2.11 (`Cat∞`, space-valued straightening, Yoneda) | yes | yes | right fibrations ↔ `Fun(Sᵒᵖ, Spaces)` |
| E5:abstract.6 | E0.3 → F6.5 → G2.11 (marked categorical model, localization universal property, Dwyer–Kan comparison) | yes | yes | under "Marked fibrations and Kan extensions" and "Coherent model diagrams and stable enhancements" |
| E5:abstract.6 | E0.2 → F6.5 → G2.11 (Joyal model) | yes | yes | categorical fibrations |
| E5:abstract.6 | Mathlib `SSet.opFunctor` | yes, `Mathlib/AlgebraicTopology/SimplicialSet/Op.lean` | yes | covariant involution of `SSet` |

- Added list line (README line 3072): true. StefanichRings cites §E5:abstract.6 in its Conventions and in §§4.2, 4.3 and 4.5; the line names only the section and its user and carries no statement.
- Downstream use: StefanichRings §4.2, "`(B/A)^!_m` is a commutative coalgebra whose internal dual is `(B/A)_m`", 4 clauses: coalgebra category → *commutativeCoalgebras*; oplax left adjoint → *oplaxLeftAdjoint*; closedness → PresentableNCategories; dual algebra → *internalDualLax_coalgebras* (through *pairingDualityFunctor*, *dualityPairing*).
- Source locators checked against HA's text: 18 (HA lines 11127, 31404, 30500, 30538, 30595, 30603, 30610, 31074, 31122, 31424, 31444, 31463, 32543, 32565, 32587, 32755, 32863, 49482); printed page equals the page marker (running heads read on pp. 807, 829, 830, 860, 861, 866). The seeded sample (Sections 0.1–0.4) lies outside the change.
- Library declarations opened at the pins: Mathlib `SSet.opFunctor`; Tau Ceti `MarkedSSet.mapSharp`, `MarkedSSet.mapFlat` (`TauCeti/AlgebraicTopology/SimplicialSet/Marked/MappingSpace.lean`). Neither library has an opposite of marked simplicial sets, an involution of `SSet.catInfty`, twisted arrows of simplicial sets, or coalgebras in quasicategories.
- Duplication: searched main and the open heads for twisted arrows, pairings, duality pairings, commutative coalgebras, oplax and opposite structures. On main only HabiroCohomologyFoundations mentions oplax symmetric monoidal functors, in an inherited request for the dual-fibration model, a different statement. The open new roadmap Straightening (in #5273), §§7.1–7.2, plans twisted arrows and the involution of `Cat∞` (see the human reviewers' section).
- Record: no layer, item or id removed or renumbered; 36 insertions, 0 deletions; the section stands after §E5:abstract.5 and before the layer's Examples; no record line; no file changed outside the two folders the pull request owns.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged): 10 warnings, each `declaration uses sorry`. The change adds no declaration; the layer has none in the file.

Overlap check: read PresentableNCategories, QuasicoherentSheavesOnPrestacks and Straightening (open), DerivedModuleAlgebra, AnalyticStacks, GeneralizedCohomology and BordismFormalGroups (main). Shared: twisted arrows and the involution of `Cat∞`, with the open Straightening §§7.1–7.2; EnhancedDerivedSheaves is on main and cannot cite an open roadmap, so the object stays stated here and the open roadmap is the one to cite or narrow. The id §E5:abstract.6 is also added by #3923 (N01). No cited id is dropped by an open pull request, and this one drops none.

Source independence: changed passages only, 9 passages compared with 1 source (HA Rem. 2.4.2.7, Rem. 5.2.2.19, Def. 5.2.1.5/5.2.1.8, Constr. 5.2.1.9, Def. 5.2.2.20, Rem. 5.2.2.25, Def. 5.2.5.5, Rem. 5.2.5.10, Cor. 7.3.2.7); nothing shared beyond forced terms ("left universal", "left representable", "pairing of symmetric monoidal ∞-categories", the formulas), longest shared run 6 words. Largest share: Stacks, 67 source mentions by name (HA 62, BS-proet 55, HTT 46, BS17 43). Contents not compared, since the change adds no layer.

Research link: the completion and descent layers carry out Bhatt–Scholze's pro-étale theory (2015) and perfect h-descent (2017). The added section supplies Lurie's opposite symmetric monoidal structures, coalgebras, pairings and duality functors (Higher Algebra, 2017, §§2.4.2, 5.2, 7.3.2), used by StefanichRings for the coalgebras of suave maps of Scholze–Stefanich Gestalten. Rests on the README, HA and StefanichRings' README.

## Not verifiable

- A conflict between this head and the draft #1330 was not examined beyond the computed overlap report: that head is not available here.

## Source issues

- **Misprint** in HA at Remark 5.2.2.25, p. 830: the source says a pairing whose underlying pairing is "left dualizable" has a lax duality functor; it should be "left representable", as in the remark's first sentence; affects nothing.

## For the human reviewers

- Ownership: the open pull request #5273 (new roadmap Straightening, §§7.1–7.2) also plans twisted arrows and the involution `C ↦ Cᵒᵖ` of `Cat∞`, by another route (Kerodon §8.6.7). §E5:abstract.6 here constructs both too (README lines 1587 and 1605).
- Form: twelve HA locators of the new section (README line 1605) are given by neither README outside the section; all were verified in HA, and the point was treated as form (N02), not as a finding.

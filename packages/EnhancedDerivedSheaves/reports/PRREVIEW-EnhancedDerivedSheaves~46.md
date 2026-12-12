# Review of EnhancedDerivedSheaves (pull request #5481 at 94d6163)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 31 changed lines since `d39b787`. They are one supplier addition, §E5:abstract.6. Its statements, its six HA locators and its six Checks are correct as stated. But two of its proof routes rest on constructions that no target here, no supplier section and no pinned declaration provides. The first is the involution of `Cat∞`, which the definition of the opposite symmetric monoidal structure needs (R01). The second is HA's theory of pairings, used for the lax internal dual (R02). There is one small correction (another open revision of this roadmap adds a different §E5:abstract.6 at the same place) and one format note. Nothing is left for a human to decide.

## R01 (P2) — The involution of `Cat∞`, which defines the opposite symmetric monoidal structure, is to be built from a realization homeomorphism and a topological comparison that nobody provides

*oppositeSymmetricMonoidal* is defined by composing C, viewed as a commutative monoid in `Cat∞`, with an involution of `Cat∞`. That involution is data the whole section depends on. The text says it "is constructed here", "read through the canonical homeomorphism `|K| ≅ |Kᵒᵖ|` of geometric realizations" (README line 1587). But nothing states or supplies what that construction needs. Sending F to `Fᵒᵖ` identifies `Fun(Cᵒᵖ, Dᵒᵖ)^≃` with the opposite simplicial set `(Fun(C, D)^≃)ᵒᵖ`, not with `Fun(C, D)^≃`. So the construction needs two inputs:

- a homeomorphism `|K| ≅ |Kᵒᵖ|` that is natural in K and compatible with finite products;
- the equivalence between `Cat∞` (Tau Ceti `SSet.catInfty`, the simplicial nerve of the core-enriched category) and the nerve of the topological category whose mapping spaces are `|Fun(C, D)^≃|` (HA Remark 2.4.2.7, p. 294, works with exactly this pair). That equivalence needs `K → Sing|K|` to be a weak equivalence for Kan complexes.

At the pin, Mathlib's `Mathlib/AlgebraicTopology/SimplicialSet/Op.lean` lists the identification of the realization of `X.op` with that of X as a TODO, and `Mathlib/AlgebraicTopology/SingularSet.lean` lists the Quillen equivalence `SSet.toTop ⊣ TopCat.toSSet` as a TODO. Tau Ceti has `SSet.catInfty` but no involution of it. No roadmap on main mentions either input. The section's *Needs* line (line 1614) cites only Mathlib `SSet.opFunctor` for it, and that covers objects alone.

The smallest repair: state the involution of `Cat∞` as a target of this section, with HA Remark 2.4.2.7 as its locator and the two inputs above as part of its statement. Then list them, and whatever supplies them, in the *Needs* line. Alternatively, give a route whose inputs a cited section or a pinned declaration provides.

## R02 (P2) — The route to *internalDualLax* relies on HA's theory of pairings of ∞-categories, which no section here or in a supplier provides

The paragraph on internal duals (line 1605) asserts two things as facts: that the duality pairing of C "is a pairing of symmetric monoidal ∞-categories" and that it "is left representable by `[X, 1]`". The lax structure is then obtained from HA Remark 5.2.2.25. An implementer therefore needs the following from HA, none of which this roadmap, BordismFormalGroups F6.5 or GeneralizedCohomology G2.11 states, and none of which the *Needs* line lists:

- pairings of ∞-categories and left representability (Definitions 5.2.1.5 and 5.2.1.8);
- the duality functor of a representable pairing (Construction 5.2.1.9, through twisted arrows and the localization of Remark 5.2.1.28);
- pairings of O-monoidal ∞-categories (Definition 5.2.2.20);
- the symmetric monoidal refinement of the duality pairing.

HA builds that refinement in Construction 5.2.5.27 (p. 866) and uses it at k = ∞ in the proof of Lemma 5.2.5.36 (p. 869). The README's locators, Remarks 5.2.5.8 and 5.2.5.10, give only the monoidal case. The statement itself is sound: the structure maps, their invertibility on dualizable objects and both Checks were verified (table below).

The smallest repair: name these as targets of this section, with the HA locators above, and list them in the *Needs* line. Alternatively, give a route to the lax structure on `X ↦ [X, 1]` through constructions that are supplied.

## C01 — Another open revision of this roadmap adds a different §E5:abstract.6 at the same place, and the description states no order

Pull request #3923 ("bar and cobar resolutions of an adjunction") adds `### E5:abstract.6 Bar and cobar resolutions of an adjunction` right after §E5:abstract.5, where this pull request adds its own §E5:abstract.6. The two heads conflict in `README.md`. The second to merge renumbers its addition and its citations; for this pull request those citations are StefanichRings' Conventions, §§4.2, 4.3, 4.5 and its supplier contracts. The merge-order paragraph names only PresentableNCategories. It would help to say which of the two goes first.

## N01 — The downstream-consumer list does not name StefanichRings

`## Downstream consumers` (lines 3053–3067) has per-section entries such as the one for §E5:presentability.6. It has none for §E5:abstract.6, so a reader of this roadmap cannot see who uses the new section. One entry in the existing form would fix this: "Section E5:abstract.6 (opposite symmetric monoidal structures, oplax left adjoints, internal duals): `StefanichRings` (Conventions, §§4.2, 4.3, 4.5)".

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| *oppositeSymmetricMonoidal*, Check 1 | C = `Spaces`, cartesian | In `Spacesᵒᵖ`, `X ⊗ Y = X × Y` is the coproduct and `∗` is initial, so the structure is cocartesian; `CAlg(Spacesᵒᵖ) ≃ Spacesᵒᵖ` (HA Cor. 2.4.3.10) | true; coalgebras = `Spaces` via the diagonal |
| same Check, `CAlg(Spaces)` side | ∅; the 2-point set | ∅ has no unit `∗ → ∅`; on {a, b}, `ℤ/2` and `({0,1}, ·)` are non-isomorphic commutative monoids | the forgetful functor is not an equivalence: true |
| *oppositeSymmetricMonoidal*, Check 2; the involution | C = Δ[0]; C = Vect_k | `R∘R ≃ id`; unit unchanged; `Fun(Cᵒᵖ, Dᵒᵖ)^≃ ≅ (Fun(C, D)^≃)ᵒᵖ`, not `Fun(C, D)^≃` | Check true; the involution needs `K ≃ Kᵒᵖ` functorially (R01) |
| *commutativeCoalgebras* | HA Rem. 5.2.2.19, p. 828 | HA: `coAlg(C) = Alg(Cᵒᵖ)ᵒᵖ`; README: `CAlg(Cᵒᵖ)ᵒᵖ`; for Vect_k this gives cocommutative coalgebras | agrees |
| *oplaxLeftAdjoint* | `F = Δ : D∞(k) → D∞(k)²`, `L = ⊕`; F = id | counit `k⊕k → k` is the fold; mate `(a⊗c)⊕(b⊗d) → (a⊕b)⊗(c⊕d)` at all = k gives `e_i ↦ e_i⊗e_i`; for id, all identities | both Checks true |
| *oplaxLeftAdjoint*, locator | HA Cor. 7.3.2.7, p. 1292 | hypotheses: coCartesian p, q over `O^⊗` and fibrewise right adjoints; `Fᵒᵖ ⊣ Lᵒᵖ` fibrewise over each ⟨n⟩ | applies; the right adjoint is a map of ∞-operads |
| *internalDualLax*, Check 2 | `X = Y = ⊕_ℕ k` | `[X,k] = ∏_ℕ k`; `(a)⊗(b) ↦ (a_i b_j)`; image = finite sums of rank-one matrices = finite rank; the identity matrix has infinite rank | lax, not strong: true |
| *internalDualLax*, Check 1 | `X = k⊕k`, comultiplication `e_i ↦ e_i⊗e_i` | `e_i^* e_j^* = δ_ij e_i^*`; the unit is fold^* = (1, 1) | `k × k` componentwise: true |
| *internalDualLax*, dualizable case | X dualizable | `[X⊗Y,1] ≃ [X,[Y,1]] ≃ X^∨⊗[Y,1] = [X,1]⊗[Y,1]` | equivalence: true (HA Rem. 5.2.5.10, p. 861) |
| *internalDualLax*, locators | HA Rem. 5.2.2.25 p. 830; 5.2.5.8 p. 860; 5.2.5.10 p. 861 | lax `E_k` duality functor for a left-representable pairing; presentable ⇒ representable; `∨D⊗∨C → ∨(C⊗D)` | correct; the `E∞` pairing is in Constr. 5.2.5.27 (R02) |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| E5:abstract.6 | EnhancedDerivedSheaves E5:abstract.1 (*OMonoidalCategory*, *laxMonoidalFunctors*) | yes, line 1441 | yes | lax maps over `O^⊗` |
| E5:abstract.6 | EnhancedDerivedSheaves E5:abstract.2 (*commutativeAlgebras*) | yes, line 1457 | yes | |
| E5:abstract.6 | E5:abstract.3 relative adjunctions → BordismFormalGroups F6.5 → GeneralizedCohomology §2.11 | yes (G2.11, main) | yes | relative right adjoint over `N(Fin_∗)` preserves inert edges, HA 7.3.2.6/7 |
| E5:abstract.6 | E0.7 general straightening → BordismFormalGroups F6.5 | yes | yes | restricted to `N(Fin_∗)` in E0.7 |
| E5:abstract.6 | E0.5 `Cat∞` (Tau Ceti `SSet.catInfty`) | yes | object yes; involution no | R01 |
| E5:abstract.6 | Mathlib `SSet.opFunctor` | yes, `SimplicialSet/Op.lean` | on objects only | R01 |

- Downstream use: StefanichRings §4.2, "`(B/A)^!_m` is a commutative coalgebra whose internal dual is `(B/A)_m`", 4 clauses: coalgebra category → *commutativeCoalgebras*; oplax left adjoint of `f^*_m` → *oplaxLeftAdjoint*; closedness of `A_{m+1}` → presentability (PresentableNCategories §3.5); dual algebra → *internalDualLax_coalgebras*. Each provider exists, but R01 and R02 apply.
- Source locators checked against HA's text: 8 (Rem. 2.4.2.7; Rem. 5.2.2.19; Rem. 5.2.2.25; Rem. 5.2.5.8; Rem. 5.2.5.10; Cor. 7.3.2.7; and Constr. 5.2.5.27 with Lemma 5.2.5.36 for R02). The seeded sample (Sections 0.1–0.4) lies outside the change and was not re-verified.
- Library declarations opened at the pins: Mathlib `SSet.opFunctor` and its TODO; Mathlib `sSetTopAdj` and its TODO; Tau Ceti `SSet.catInfty`, `SSet.CatInftyΔ`, `SSet.SymmetricMonoidal`. No involution, coalgebra or oplax construction exists for quasicategories in either library.
- Cross-roadmap citations resolved: 5 (see the table); consumer citations in StefanichRings: 6 places, all to the added section.
- Duplication: the opposite structure, commutative coalgebras, oplax left adjoints and the lax internal dual were searched by object across main and the open heads. Only this pull request has them. RefinedTraceMethods §2.14 covers coalgebras of an endofunctor, a different object; Mathlib's monoidal opposites and adjunction mates are 1-categorical.
- Record: no layer, item or id removed or renumbered; no list line added; no file changed outside the two folders the pull request owns.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 166 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` (unchanged by the change): 10 warnings, each `declaration uses sorry`. The change adds no declaration; E5:abstract has none, as the module docstring says.

Overlap check: read PresentableNCategories and QuasicoherentSheavesOnPrestacks (open), DerivedModuleAlgebra, AnalyticStacks and RefinedTraceMethods (main), and searched the open DerivedInfinityCategories and PresheavesAndCompletions heads; nothing shared with the added section. The id §E5:abstract.6 is also added by #3923 (C01). No cited id is dropped by an open pull request, and this one drops none.

Source independence: changed passages only, 7 passages compared with 1 source (HA Rem. 2.4.2.7, 5.2.2.19, 5.2.2.25, Def. 5.2.5.5, Rem. 5.2.5.10, Cor. 7.3.2.7, Constr. 5.2.5.9); nothing shared beyond forced phrases ("the canonical homeomorphism", "duality pairing", the formulas). Largest share: Stacks, 67 of about 318 source mentions counted by name (HA 54, BS-proet 55, HTT 48). Contents not compared, since the change adds no layer.

Research link: the roadmap's completion and descent layers carry out Bhatt–Scholze's pro-étale theory (2015) and the perfect h-descent of Bhatt–Scholze (2017). The added section supplies Lurie's opposite symmetric monoidal structures, coalgebras and duality functors (Higher Algebra, 2017, §§2.4.2, 5.2.2, 5.2.5, 7.3.2), which StefanichRings uses for the coalgebras of suave maps of Scholze–Stefanich Gestalten. This rests on the README's summary, on HA, and on StefanichRings' README.

## Not verifiable

- A conflict between this head and the draft #1330 was not checked: that head is not available here.

## Source issues

- none

## For the human reviewers

- none

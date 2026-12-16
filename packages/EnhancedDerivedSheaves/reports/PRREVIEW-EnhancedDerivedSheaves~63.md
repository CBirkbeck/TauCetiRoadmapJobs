# Review of EnhancedDerivedSheaves (pull request #6633 at 7a51bef)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `05dde72`. The change is a supplier addition, one new section §E5:presentability.7 (pointed objects of a presentable ∞-category and the smash product), and the folder's text is the same as at the previously reviewed head, which had no finding. I recomputed its statements and Checks, read its four locators in Higher Algebra and in Robalo, resolved its internal citations and the consuming roadmap's citations of it, and ran the dependency check and the elaboration. No finding: the statements are true at the stated generality, sourced at the stated locators, stated nowhere else, and cover what MotivicHomotopyAndCobordismDictionary 3.3 and 11.1 use. There are three small corrections and two format notes, none blocking, all carried over unrepaired from the previous review. Nothing is left for a human to decide.

## C01 — Another open pull request also adds a section numbered §E5:presentability.7

The pull request that adds PresentableNCategories gives the same id to a different new section of this layer ("The internal Hom of PrL", followed there by a §E5:presentability.8). The second to merge renumbers its addition and its citations; for this pull request those are the nine citations of §E5:presentability.7 in MotivicHomotopyAndCobordismDictionary's README. The description already says so, and nothing needs to change now.

## C02 — The proof route of the smash product credits §E5:abstract.2 with the adjunction on commutative algebras, which that section does not state

The proof route (line 1891) says a symmetric monoidal left adjoint "stays left adjoint on them (§E5:abstract.2)". §E5:abstract.2 defines operadic and commutative algebras, modules with extension of scalars, and the monoidal envelope; it states no adjunction between ∞-categories of algebras. That step is the relative-adjunction statement (HA §7.3.2) which §E5:abstract.3 takes from BordismFormalGroups F6.5. The Needs line already lists §E5:abstract.3, so no dependency changes. Writing the parenthesis as "§E5:abstract.2 for the algebras, §E5:abstract.3 for the relative adjunction" would send an implementer to the right place.

## C03 — Untouched text: References, the Robalo entry does not say which version its locators follow

The new citation "Robalo Corollary 5.4 and Remark 5.5, p. 99" follows arXiv:1206.3645v3, as do the older Robalo locators of §E5:presentability.2 (Proposition 4.10, Proposition 4.21). The References entry leads with the Adv. Math. 269 (2015) version and names no arXiv version, so a reader holding the journal cannot tell whether "p. 99" is theirs. A sentence at the end of the entry, "Numbers and pages follow arXiv v3", as the Mathew entry does for its source, would pin every Robalo locator.

## N01 — "with a terminal object ∗" reads as an extra hypothesis

In the first sentence of §E5:presentability.7: every presentable ∞-category has small limits (§E3.2), so the clause restricts nothing. "with its terminal object ∗" would say the same.

## N02 — Downstream consumers does not record the new section's consumer

The list names consumers of single sections (§E5:presentability.5 and .6). An entry of the same form for §E5:presentability.7, used by `MotivicHomotopyAndCobordismDictionary` (3.3 and 11.1), would keep the record complete.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| *pointedObjects* (arrows with terminal source; coslice under ∗) | C = Spaces; C = Δ[0]; C pointed | Spaces_∗, ∗₊ = S⁰ with 2 points; Δ[0]_∗ ≃ Δ[0]; C_∗ → C an equivalence, X₊ = X ⊔ 0 ≃ X | holds; Checks 1, 2 true | none |
| Check: the source must be terminal | objects under S⁰ in Spaces | initial id_{S⁰}, terminal S⁰ → ∗; a map between them needs ∗ → S⁰ with S⁰ → ∗ → S⁰ the identity: none | Check true | none |
| *plusAdjunction* | X = ∅, ∗, a points; Y pointed with b points | ∅₊ = ∗, the zero object; ∗₊ = S⁰; pointed maps X₊ → Y number bᵃ, as maps X → Y | holds | none |
| *pointedObjects_tensor*, idempotence of (Spaces_∗, S⁰) | C = Spaces, Sp, Δ[0] | S ⊗ S_∗ ≃ S_∗; Sp ⊗ S_∗ ≃ Sp ≃ Sp_∗; S_∗ ⊗ S_∗ ≃ (S_∗)_∗ ≃ S_∗; S → S_∗ no equivalence (∅ ↦ ∗) | holds (HA Ex. 4.8.1.21, Prop. 4.8.2.11) | none |
| *smashProduct*: unit 1₊; (−)₊ symmetric monoidal | Spaces with ×, a = 2, b = 3; a = 0; C = D∞(R) | (X × Y)₊ has ab + 1 = 7 points; 0·b + 1 = 1; unit ∗ ⊔ ∗ = S⁰; D∞(R): 1₊ = R ⊔ 0 = R | holds (Robalo Cor. 5.4) | none |
| Check: forgetful Spaces_∗ → Spaces is not symmetric monoidal | S⁰ ∧ S⁰ against S⁰ × S⁰ | 1·1 + 1 = 2 points against 2·2 = 4 | Check true | none |
| *smashProduct_universal* | C = Spaces, D = Spaces_∗; negative control D = Spaces (unpointed) | id ↔ (−)₊; unpointed D: a colimit-preserving monoidal F̃ has F̃(0) = ∅ and F̃(S⁰) = ∗, but S⁰ → 0 gives ∗ → ∅: no such F̃, while id on the other side exists | pointedness of D needed, and stated | none |
| *smashExtension_cofibre* | F = (−)₊ on Spaces; u = id_∗; F = Σ^∞₊; C pointed | cofib(S⁰ → X₊) = (X, u); cofib(id_{S⁰}) = ∗; cofib(S → Σ^∞₊X) = Σ^∞(X, u); cofib(0 → FX) = FX | holds; Check 3 true | none |
| proof route: u as a pushout in C_∗ | underlying objects | (X ⊔ ∗) ⊔_{∗ ⊔ ∗} ∗ ≃ X, pointed by u; F̃ gives F(X) ⊔_{F(∗)} 0 | holds | none |
| proof route: adjunction on CAlg credited to §E5:abstract.2 | text of §E5:abstract.2 and .3 | .2: algebras, modules, envelope, no algebra adjunction; .3: "relative adjunctions", HA §7.3.2 | true, pointer imprecise | C02 |
| seeded 0.1 (HA 1.3.5.9, 1.3.5.21; Stacks 19.12.6, tag 079P) | text at the locators | D(A) stable (HA line 4743); presentable with t-structure (HA line 4874); K-injective resolutions in a Grothendieck category (StacksInjectives line 883) | locators hold | untouched |
| seeded 0.3 (HA Prop. 4.1.7.4, p. 486) | text at the locator | monoidal localization at a tensor-stable class, printed page 486 (HA line 18583) | locator holds | untouched |
| seeded 0.2, 0.4 | section-level locators, unchanged since the previous review | not reread this round; the text is identical to the head read then | untouched | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §E5:presentability.7, pointed objects | EnhancedDerivedSheaves §E0.3 | yes | yes: functor quasicategories, full subcategories | own section |
| §E5:presentability.7, pointed objects | EnhancedDerivedSheaves §E0.4 | yes | yes: limits, colimits, zero objects | own section |
| §E5:presentability.7, pointed objects | EnhancedDerivedSheaves §E3.2 (*adjointFunctorTheorem*) | yes | yes | own section |
| §E5:presentability.7, both units | EnhancedDerivedSheaves §E5:presentability.2 (*PrL*, *presentableTensor*) | yes | yes | own section |
| §E5:presentability.7, pointed objects | Tau Ceti `SSet.coslice` | yes, `TauCeti/AlgebraicTopology/SimplicialSet/Coslice.lean` | yes: coslice under a diagram `p : K ⟶ C` | library |
| §E5:presentability.7, smash product | EnhancedDerivedSheaves §E5:abstract.2 (*commutativeAlgebras*) | yes | algebras yes; adjunction on them no | C02 |
| §E5:presentability.7, smash product | EnhancedDerivedSheaves §E5:abstract.3 | yes | yes: tensor-compatible localization, relative adjunctions | own section |
| MotivicHomotopyAndCobordismDictionary 3.3, 11.1 | EnhancedDerivedSheaves §E5:presentability.7 | yes | yes: C_∗, (−)₊, ∧ with unit ∗ ⊔ ∗, universal property | consumer |

- Source locators checked against the text this round: the change's 4 (HA Example 4.8.1.21, printed p. 715, HA line 27230; HA Proposition 4.8.2.11, p. 720, HA line 27413; Robalo Corollary 5.4 and Remark 5.5, printed p. 99 of arXiv v3, Robalo lines 4570 and 4578) and 4 of the seeded sample (HA lines 4743, 4874, 18583; StacksInjectives line 883).
- Library declarations opened: Tau Ceti `SSet.coslice` (`TauCeti/AlgebraicTopology/SimplicialSet/Coslice.lean`). The pinned Tau Ceti's "smash product" files are Hopf-algebra smash products, a different object.
- Cross-roadmap citations resolved: 9 citations of §E5:presentability.7 in MotivicHomotopyAndCobordismDictionary's README; 6 internal sections cited by the new section, all present.
- Automatic checks: all passed. Dependency check output: `depcheck: 37 roadmaps, 151 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the pull request) gives 10 `sorry` warnings and no error.
- Form of the addition: at the end of Layer E5:presentability with the next free id; 28 insertions and 0 deletions; no HTML comment, link, hidden character, record line or gap wording in the added text; no line added to the README's lists; nothing changed outside the pull request's three folders.
- The pull request's text against the head: "gains §E5:presentability.7 … at the end of its layer, and nothing else there changes" holds; the shared id with the PresentableNCategories pull request is stated.
- Downstream use (the consumer's statement, since the change adds no headline): smash product on H•(S) and factorization through (−)₊, 5 clauses: C_∗ → *pointedObjects*; (−)₊ ⊣ forget → *plusAdjunction*; ∧ with unit ∗ ⊔ ∗ and (−)₊ symmetric monoidal → *smashProduct*; factorization for pointed targets → *smashProduct_universal*; value on u → *smashExtension_cofibre*.

Overlap check: read QuasicoherentSheavesOnPrestacks, PresentableNCategories, DerivedInfinityCategories, PresheavesAndCompletions, PresentableInfinityCategories, DerivedModuleAlgebra, AnalyticStacks, SolidAnalyticRings; none states C_∗ ≃ C ⊗ Spaces_∗, the idempotence of (Spaces_∗, S⁰) or the universal property of the smash product. Owner of these presentable statements: EnhancedDerivedSheaves, which is on main and so earlier than every open roadmap. The one shared item is the id §E5:presentability.7 itself (C01).

Source independence: changed passages only; 6 passages compared with 2 sources (HA Example 4.8.1.21 and Proposition 4.8.2.11; Robalo p. 99: the paragraph before Corollary 5.4, the corollary, Remark 5.5 and the sentence after it), none reproduced; longest shared run 7 words ("full subcategory of Fun(Δ¹, C) spanned by"), forced by the definition. Of the change's 4 locators HA has 2 and Robalo 2. Arrangement not compared: no layer added, removed or reordered.

Research link: the README's purpose is enhanced derived categories for descent and adic reconstruction (Bhatt–Scholze, pro-étale topology, 2013; Liu–Zheng, enhanced six operations, 2012). The new section is the input to Robalo's (2015) construction of SH(S) by inverting T in pointed motivic spaces. Rests on the README and Robalo §5.2.

## Not verifiable

- Robalo, Adv. Math. 269 (2015), the published version: behind a paywall, so its numbering was not compared with arXiv v3, which the locators follow.

## Source issues

- **Misprint** in Robalo at Remark 5.5, p. 99 (arXiv v3): the source says the extension sends a pointed object u to the cofibre of u, taken in D; it should be the cofibre of F(u) : F(∗) → F(X); affects nothing.

## For the human reviewers

- none

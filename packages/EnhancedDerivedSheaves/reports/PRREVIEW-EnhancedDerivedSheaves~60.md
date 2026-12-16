# Review of EnhancedDerivedSheaves (pull request #6633 at 44e033d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `05dde72`. The change is a supplier addition: one new section, §E5:presentability.7 (pointed objects of a presentable ∞-category and the smash product). I checked its statements and Checks by computation, read its four locators in Higher Algebra and in Robalo, resolved its internal citations and the consuming roadmap's citations of it, and ran the dependency check and the elaboration. No finding: every statement is true at the stated generality, sourced at the stated locators, owned nowhere else, and sufficient for MotivicHomotopyAndCobordismDictionary §§3.3 and 11.1. There are three small corrections and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — Another open pull request also adds a section numbered §E5:presentability.7

The pull request that adds PresentableNCategories gives the same id to a different new section of this layer ("The internal Hom of PrL"). Whichever of the two merges second renumbers its addition and its citations. For this pull request, that means the nine citations of §E5:presentability.7 in MotivicHomotopyAndCobordismDictionary's README. The description already says so.

## C02 — The proof route of the smash product credits §E5:abstract.2 with the adjunction on commutative algebras, which that section does not state

The proof route says that a symmetric monoidal left adjoint "stays left adjoint on them (§E5:abstract.2)". §E5:abstract.2 defines operadic and commutative algebras, modules with extension of scalars, and the monoidal envelope. It states no adjunction between ∞-categories of algebras. That adjunction is the relative-adjunction statement (HA Corollary 7.3.2.7 with Remark 7.3.2.13), which §E5:abstract.3 takes from BordismFormalGroups F6.5. The Needs line already lists §E5:abstract.3, so this changes nothing in the dependencies. Pointing the parenthesis at "§E5:abstract.2 for the algebras, §E5:abstract.3 for the relative adjunction" would send an implementer to the right place.

## C03 — Untouched text: References, the Robalo entry does not say which version its locators follow

The new citation "Robalo Corollary 5.4 and Remark 5.5, p. 99" follows arXiv:1206.3645v3 (17 June 2013), and so do the older Robalo locators in the formal-inversion target of §E5:presentability.2: Proposition 4.10 is on p. 75 there, and Proposition 4.21 on p. 90. That version is the last on arXiv, and its title page does not carry the journal title. The entry, however, leads with the Adv. Math. 269 (2015) version and names no arXiv version. The Mathew entry handles the same situation with "Numbers follow v2". A sentence appended to the end of the Robalo entry, "Numbers and pages follow arXiv v3", would pin every Robalo locator in the README.

## N01 — The new section's "with a terminal object ∗" reads as an extra hypothesis

Every presentable ∞-category has all small limits (§E3.2), so the clause restricts nothing. "with its terminal object ∗" would say the same.

## N02 — Downstream consumers does not record the new section's consumer

The list names consumers of single sections, for example §E5:presentability.5 and .6. An entry in the same form for §E5:presentability.7, used by `MotivicHomotopyAndCobordismDictionary` (§§3.3 and 11.1), would keep the record complete. The supplier-addition rules allow such a line.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| *pointedObjects* (C_∗ as arrows from a terminal object) | C = Spaces; C = Δ[0]; C = Sp (pointed) | Spaces_∗ with ∗₊ = S⁰ of two points; Δ[0]_∗ ≃ Δ[0]; Sp_∗ → Sp an equivalence | holds; first two Checks true | none |
| Check: the source must be terminal | objects under S⁰ in Spaces | initial id_{S⁰}, terminal S⁰ → ∗; a map terminal → initial would factor id_{S⁰} through ∗: none exists | Check true | none |
| *plusAdjunction* | X = ∅, ∗, finite set of a points; Y a pointed set of b points | ∅₊ = ∗ (zero object); ∗₊ = S⁰; pointed maps X₊ → Y: bᵃ = maps X → Y | holds | none |
| *pointedObjects_tensor* | C = Δ[0], Spaces, Sp | Δ[0] ⊗ S∗ ≃ Δ[0] ≃ Δ[0]_∗; S ⊗ S∗ ≃ S∗; Sp ⊗ S∗ ≃ Sp ≃ Sp_∗ | holds (HA Ex. 4.8.1.21) | none |
| (S∗, S⁰) idempotent; C ↦ C_∗ left adjoint to the pointed inclusion | S∗ ⊗ S∗; unit S → S∗; C = Sp | S∗ ⊗ S∗ ≃ (S∗)_∗ ≃ S∗; S → S∗ not an equivalence (∅ ≠ ∗); Sp → Sp_∗ an equivalence | holds (HA Prop. 4.8.2.11) | none |
| *smashProduct*: unit 1₊, ∗ ⊔ ∗ if cartesian, (−)₊ symmetric monoidal | C = Spaces (×), a = 2, b = 3; a = 0; C = D∞(R) | X₊ ∧ Y₊ = (X×Y)₊: 7 points, and 1 for a = 0; unit S⁰; D∞(R): 1₊ = R ⊔ 0 = R, ∧ = ⊗ᴸ | holds (Robalo Cor. 5.4) | none |
| Check: forgetful S∗ → S is not symmetric monoidal | S⁰ ∧ S⁰ against S⁰ × S⁰; units | 2 points against 4; units S⁰ against ∗ | Check true | none |
| *smashProduct_universal* | C = Spaces, D = S∗; D = Δ[0]; negative control D = Spaces | id ↔ (−)₊; both sides contractible; D unpointed: F(S⁰) = ∗ would map to F(0) = ∅, so the source is empty and the target contractible | pointedness of D needed; present | none |
| *smashExtension_cofibre* | F = (−)₊ : S → S∗; u = id_∗; F = Σ^∞₊ : S → Sp; C pointed | cofib(S⁰ → X₊) ≃ (X, u); cofib(id_{S⁰}) = 0; cofib(S → Σ^∞₊X) = Σ^∞X; cofib(0 → FX) = FX | holds (Robalo Rem. 5.5); third Check true | none |
| pointed C: the smash product is the tensor product of C | C = D∞(R), Sp | C_∗ ≃ C; 1₊ = 1 ⊔ 0 ≃ 1 | holds | none |
| proof route: adjunction on CAlg | §E5:abstract.2 text; HA 7.3.2 | §E5:abstract.2 has no algebra adjunction; HA Cor. 7.3.2.7 and Rem. 7.3.2.13 give it | true, pointer imprecise | C02 |
| seeded 0.1 (HA 1.3.5.8, 1.3.5.9, 1.3.5.21; Stacks 19.12.6, 079P) | nonzero A; shift convention | H⁰(A[0]) = A, H⁻¹(A[1]) = A; 079P: termwise mono into injectives, K-injective, functorial; HA p. 125 | locators verified | untouched |
| seeded 0.2 (Stacks 079P, §21.17) | Λ = ℤ/4, sheaf ℤ/2; X = Spec k ⊔ Spec k | Tor_i^{ℤ/4}(ℤ/2, ℤ/2) = ℤ/2 for all i ≥ 0 (periodic by 2); presheaf sections Λ⁴ against sheaf Λ² | Checks true | untouched |
| seeded 0.3 (Stacks 07KW, 07KY, 091D, 091V, 0920, 0G1U, 0923; HA 4.1.7.4, p. 486) | ℤ/n ⊗ᴸ ℤ/n; tower ℓ^{i+1}ℤ; ℤ/2 ⊗ ℚ | degrees −1 and 0; lim¹ = ℤ_ℓ/ℤ; ℤ/2 ⊗ ℚ = 0, so ℤ/2 not invertible | tags and page match | untouched |
| seeded 0.4 (Stacks §§21.18–21.19; HA §1.3.4) | identity site morphism; D⁺ | identity adjunction and exchange map; agrees with `Functor.rightDerivedFunctorPlus` | section-level locators | untouched |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §E5:presentability.7, pointed objects | EnhancedDerivedSheaves §E0.3 | yes | yes: `Fun(Δ¹, C)` and full subcategories | own section |
| §E5:presentability.7, pointed objects | EnhancedDerivedSheaves §E0.4 | yes | yes: limits, colimits, zero objects | own section |
| §E5:presentability.7, pointed objects | EnhancedDerivedSheaves §E3.2 (*adjointFunctorTheorem*) | yes | yes | own section |
| §E5:presentability.7, both units | EnhancedDerivedSheaves §E5:presentability.2 (*PrL*, *presentableTensor*) | yes | yes: PrL symmetric monoidal with unit Spaces | own section |
| §E5:presentability.7, pointed objects | Tau Ceti `SSet.coslice` | yes, `TauCeti/AlgebraicTopology/SimplicialSet/Coslice.lean` | yes: coslice under `p : K ⟶ C` | library |
| §E5:presentability.7, smash product | EnhancedDerivedSheaves §E5:abstract.2 (*commutativeAlgebras*) | yes | algebras yes; adjunction on them no | C02 |
| §E5:presentability.7, smash product | EnhancedDerivedSheaves §E5:abstract.3 | yes | yes: tensor-compatible localization, relative adjunctions | own section |
| MotivicHomotopyAndCobordismDictionary 3.3, 11.1 | EnhancedDerivedSheaves §E5:presentability.7 | yes | yes: C_∗, (−)₊, ∧ with unit ∗ ⊔ ∗, universal property | consumer |

- Source locators checked against the text: the change's 4 (HA Ex. 4.8.1.21, p. 715; HA Prop. 4.8.2.11, p. 720; Robalo Cor. 5.4 and Rem. 5.5, p. 99, at HA line 27230, HA line 27413, Robalo line 4570 and Robalo line 4578); 14 of the seeded sample; 4 older Robalo locators, which confirm the arXiv v3 numbering.
- Library declarations opened: Tau Ceti `SSet.coslice` (`TauCeti/AlgebraicTopology/SimplicialSet/Coslice.lean`); 8 declarations of `Suggested.lean` by `#check @`, with every instance binder present.
- Cross-roadmap citations resolved: 9 citations of §E5:presentability.7 in MotivicHomotopyAndCobordismDictionary; 6 internal sections cited by the new section, all present.
- Automatic checks: all passed. Dependency check output: `depcheck: 37 roadmaps, 151 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the pull request) gives 10 `sorry` warnings and no errors.
- Form of the addition: placed at the end of Layer E5:presentability with the next free id; no old line removed or altered; no HTML comment, hidden character, link or gap wording added; no line added to the README's lists; nothing changed outside the pull request's three folders.
- Downstream use: smash product on H•(S) and the factorization through (−)₊ (MotivicHomotopyAndCobordismDictionary 3.3, 11.1), 7 clauses: H(S) presentable → its 3.2; cartesian presentably symmetric monoidal → its 3.2 (i); H•(S) → *pointedObjects*; (−)₊ ⊣ forget → *plusAdjunction*; ∧ with unit ∗ ⊔ ∗ and (−)₊ symmetric monoidal → *smashProduct*; Ω_A → §E3.2 *adjointFunctorTheorem*; factorization for a pointed target → *smashProduct_universal*.
- Headline theorems: the change adds none and touches no `Suggested.lean` declaration; the new section is a README target, not a headline.

Overlap check: read QuasicoherentSheavesOnPrestacks, PresentableNCategories, DerivedInfinityCategories, PresheavesAndCompletions, PresentableInfinityCategories, DerivedModuleAlgebra, AnalyticStacks, SolidAnalyticRings. None states C_∗ ≃ C ⊗ Spaces_∗, the idempotence of (Spaces_∗, S⁰) or the smash product universal property. One object is shared: pointed objects of an ∞-category, which LimitsAndKanExtensions §9.3.2–9.3.3 of the open InfinityCategoryTheory family (not in the merge order) defines in general. The owner of the presentable statements is EnhancedDerivedSheaves: it is on main, so it is earlier than any open roadmap and cannot cite one. PresentableNCategories' own §E5:presentability.8 uses C_∗, which this section supplies.

Source independence: changed passages only; 6 passages compared with 2 sources (HA Example 4.8.1.21 and Proposition 4.8.2.11; Robalo p. 99, the paragraph before Corollary 5.4, Corollary 5.4, Remark 5.5 and the sentence after it). The longest shared run is 7 words ("full subcategory of Fun(Δ¹, C) spanned by"), forced by the definition. The change's locators split evenly, HA 2 of 4 and Robalo 2 of 4. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: the README's goal is enhanced derived categories for descent and adic reconstruction (Bhatt–Scholze 2015, pro-étale topology; Bhatt–Scholze 2017, h-descent; Liu–Zheng 2012, enhanced six operations). The new section is the input to Robalo's 2015 characterization of SH(S) as the inversion of T in pointed motivic spaces. Rests on the README and Robalo §5.2.

## Not verifiable

- Robalo, Adv. Math. 269 (2015), the published version: behind a paywall, so its numbering was not compared with arXiv v3, which the locators follow.

## Source issues

- **Misprint** in Robalo at Remark 5.5, p. 99: the source gives the extension's value as the cofibre of u, a map of C, in D; it should be the cofibre of F(u) : F(∗) → F(X); affects nothing.
- **Misprint** in HA at the proof of Proposition 4.8.2.10, p. 719: the left adjoint of the forgetful functor is described as tensor product with F; it should be tensor product with A; affects nothing.
- **Misprint** in HA at Proposition 4.8.2.15, p. 721: the fully faithful forgetful functor is written on modules over S∗; it should be on modules over τ≤n S; affects nothing.

## For the human reviewers

- none

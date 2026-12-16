# DESIGN-TriangulatedGenerationAndDecompositionsDictionary

## Outcome

- `packages/TriangulatedGenerationAndDecompositionsDictionary/design/README.md`: the roadmap, in 9 layers (1–9) with 15 sections, written in TauCetiRoadmap README shape. Its overview runs 437 words.
- `packages/TriangulatedGenerationAndDecompositionsDictionary/design/plan.json`: 15 targets, 49 API items and 52 tests, with no gaps.
  - The worker's validator (`design.validate_plan`) returns no problems.
  - Its summary line reads: "design of TriangulatedGenerationAndDecompositionsDictionary: 9 layers, 15 targets, 52 tests, 0 gaps".
  - The baseline is Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008, the pins of the content checkout.
- `packages/TriangulatedGenerationAndDecompositionsDictionary/sources.toml`:
  - every locator and `cited_for` entry now matches what the design cites;
  - no work was added or removed (23 works);
  - `sources check` reports 0 problems.
- The dependency check reports 0 problems and has no UPWARD or CYCLE line (output below).

## Coverage: target sections and design sections

| Target § | Design § | Notes |
| --- | --- | --- |
| 1.1 generation levels | 1.1 | adds (iv) thick⟨𝒢⟩ as the union of the bounded levels (Neeman2026 Lemma 0.13), (v) Σ- and summand-closure of Coprod(𝒢[−∞, B]), and an empty-class Check |
| 1.2 strong generators, generation time, Rouquier dimension | 1.2 | fact 3 replaced by invariance under triangulated equivalences; the D(k) Check no longer needs DGAInfinity |
| 2.1 semiorthogonal decompositions | 2.1 | adds the ⋆ form of (b), grouping and refinement (iv), and a negative control without condition (a) |
| 2.2 admissible subcategories | 2.2 | adds (iii), the hull of right admissible pieces, which 3.1(iii) uses |
| 2.3 infinitely many strata | 2.3 | adds EnhancedDerivedSheaves §§E0.5, E0.7 for Cat∞ and its limits; C_i = 0 when S_i is empty |
| 3.1 exceptional collections | 3.1 | fullness is triangulated generation, with (iii) giving thick generation in the Hom-finite case; adds (vi), length rk K₀ ⇒ maximal (Krah2024 p. 2) |
| 3.2 residual components | 3.2 | the ℙ¹ Check is replaced by the quiver collection (P₁) |
| 4.1 phantoms | 4.1 | T essentially small is now a standing hypothesis (K₀ needs it) |
| 5.1 categorical resolutions | 5.1 | Example: KuznetsovShinder2025 degree-one del Pezzo threefold |
| 6.1 silting | 6.1 | tilting objects are stated here (change 1); the classical-tilting comparison uses only TiltingTheory §T2.1 |
| 7.1 generated t-structure | 7.1 | summand closure by a swindle with cones (change 6); explicit `le n`/`ge n`; uniqueness; stability when Σ⁻¹A ⊆ A |
| 7.2 approximability | 7.2 | Neeman2024Acta locator corrected (change 7) |
| 7.3 relative homological functors | 7.3 | uses Mathlib in place of NoncommutativeFlatness; adds (iii), finiteness on a classical generator, and a non-self-duality Check |
| 8.1 complexity, entropy | 8.1 | adds the D^b(k) lower bound and δ_t(0, E) = ∞ |
| 9.1 DG/A∞ generation | 9.1 | (i) is Tau Ceti's `TauCeti.DGTwistedObject.isLeast_isoClosure_oneSided`; split generation needs no idempotent completion to state |

Every item of the target's "What it owns" list has a section, and nothing in the target is dropped. No targets were merged into this one.

## Changes against the target, with reasons

1. **Tilting objects are stated in 6.1, not cited from TiltingTheory §T0.0a.**
   - §T0.0a (`IsTiltingObject`) exists only in the open pull request #6445. That pull request revises TiltingTheory, a roadmap on main, and an open revision of an existing roadmap is never a dependency.
   - On main, TiltingTheory's scope leaves out silting and "general tilting-object theory", so main has no owner. The target's Risk 1 named this fallback.
   - 6.1 states pretilting and tilting next to presilting and silting, from AiharaIyama2012 Def 2.1. §T0.0a at the #6445 head (fc44360) asks for Hom(T, Σⁿ T) = 0 for n ≠ 0 and thick(T) = 𝒟, which is the same predicate.
   - Overlap risk: whichever merges second should cite the other. Since TiltingTheory is on main, a later revision of this roadmap should then cite §T0.0a and keep silting.
2. **The classical-tilting Check of 6.1 no longer cites TiltingTheory §T3.3.**
   - At the #6445 head, §T3.3 keeps its id but no longer states thick(T) = Perf(A), so the citation would break when #6445 merges.
   - The Check now proves the step from §T2.1's definition: finite projective dimension and a finite add(T)-coresolution of A. That definition is the same on main and at the #6445 head.
3. **NoncommutativeFlatness §§0.1, 2.4 are not suppliers.**
   - 7.3(ii) uses Mathlib's `Functor.IsHomological` directly, for functors to `ModuleCat R`, and on `Cᵒᵖ` for cohomological ones.
   - NoncommutativeFlatness §2.4 itself characterizes cohomological functors this way (`TauCeti.ModCat.flat_iff_isHomological`, "`Functor.IsHomological` on `Cᵒᵖ`").
   - 7.3 needs no modules over a linear category.
4. **GrothendieckEulerForms §2.4 is cited through the library.** Its subject, `TauCeti.TriangulatedK0`, is at the Tau Ceti pin (`TauCeti/CategoryTheory/GrothendieckGroup/Triangulated/Basic.lean:154`), together with `of_distTriang` (:169), `of_shift_one` (:208) and `map` (:349). The design cites these declarations.
5. **1.2 changes.**
   - Target fact 3 (Rouquier dimension 0 ⇔ T = smd(add(G[−∞, ∞]))) is only the definition of ⟨G⟩₁ unwound. It is replaced by (iii), invariance under triangulated equivalences, which consumers that compare categories need.
   - The last Check no longer cites DGAInfinity §5.5: thick⟨k⟩ in D(k) is computed directly as the complexes with finite-dimensional total cohomology.
   - The Neeman2017 Remark now carries the hypotheses of Thm 2.1: X is quasi-compact and separated, *and* covered by open affines Spec R_i with each R_i of finite global dimension. The target stated only the first.
6. **7.1(i): summands come from a swindle with cones.**
   - The target cited Tau Ceti's swindle `CategoryTheory.ObjectProperty.isStableUnderRetracts_of_isClosedUnderCoproducts_nat`. That lemma assumes `[P.IsTriangulatedClosed₁]` (`TauCeti/CategoryTheory/Triangulated/LocalizingClosure.lean:82`), closure under fibres, which the aisle Coprod(A) lacks.
   - The README gives the argument: for X ⊕ Y ∈ Coprod(A), W = ∐_ℕ (X ⊕ Y) satisfies X ⊕ W ≅ W, and X is the cone of the split inclusion W → X ⊕ W. Coprod(A) is closed under cones, since ΣA ⊆ A.
7. **7.2 locator.**
   - Neeman2024Acta Reminder 3.1 concerns D_qc,Z and is not the definition. It is replaced by Neeman2026 Def 0.25 (pp. 10–11) for the definition, and by Neeman2024Acta Thm 3.2(iv) and Remarks 8.1–8.2 for the D_qc,Z Remark (weakly approximable, not approximable in general).
   - 7.2(ii) now also proves the Hom half of the monotonicity in A.
8. **Fullness of an exceptional collection** is T = tri⟨E₁, …, E_n⟩ (BondalOrlov1995 Def 2.2, Kuznetsov2014 Section 1.1). The target used the thick closure.
   - 3.1(iii) shows that the two agree when T is Hom-finite, because the hull is then admissible and hence thick by 2.2(i).
   - With this reading, the K₀ basis (iv) follows from 2.1(v) with no further step.
9. **3.2: the ℙ¹ Check is dropped.**
   - It used D^b(coh ℙ¹) = ⟨O(−1), O⟩, a case of Beilinson's theorem that no roadmap owns (target Risk 5).
   - It is replaced by the residual component of (P₁) for the quiver 1 → 2, namely tri⟨P₂⟩, against tri⟨S₁⟩ for (P₂). This shows the dependence on the collection with no unowned input.
10. **Added facts used downstream inside the roadmap:**
    - 2.1(i), the ⋆ form;
    - 2.1(iv), grouping and refinement;
    - 2.2(iii), hulls of right admissible pieces;
    - 3.1(vi), maximal length from the rank;
    - 7.3(iii), finiteness checked on one classical generator (Neeman2026 Remark 0.2).
11. **Locators dropped because nothing cites them:**
    - Kuznetsov2014 Prop 3.7 and Section 5.2 (the HH-phantom definitions come from GorchinskiyOrlov2013);
    - FarguesScholze2021 Prop VII.6.7;
    - Neeman2017 Remark 1.4 and Observation 1.5.
12. **2.3: VStackSheavesAndLisseCategories instance confirmed.** The target asked the design to confirm this.
    - VStackSheavesAndLisseCategories §VS4.3 (its bold item VS4.4) gives:
      - a finite Harder–Narasimhan semiorthogonal decomposition on each quasi-compact open U, whose pieces are the images of the fully faithful left adjoints L_b of i_b*;
      - arbitrary opens through compatible quasi-compact exhaustions.
    - Compatibility in 2.3 follows. For U ⊆ V and b ∈ U, the functor j_♮ L_b^U is left adjoint to i_b^(U)* j* = i_b^(V)*, so j_♮ L_b^U ≅ L_b^V by uniqueness of adjoints, and j_♮ carries the U-piece of b onto its V-piece.
    - Convergence, D(Bun_G) ≃ lim_U D(U), is FarguesScholze2021 Prop VII.7.4 and Thm V.0.1. VStackSheavesAndLisseCategories expresses it only through exhaustions, so the README keeps the instance as a Remark.

## Adversarial pass

There is one row per statement. Conventions come first, then the sections in order. "Holds" means the stated claim was confirmed on every instance listed.

| § | Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- | --- |
| Conv. | thick⟨𝒮⟩ = `ObjectProperty.triangEnvelope 𝒮` | 𝒮 = ∅; 𝒮 = {k} in D^b(k) | `binaryProductsClosure ∅` is empty: it is `limitClosure (Discrete WalkingPair)`, an inductive closure with no base member (`Mathlib/CategoryTheory/ObjectProperty/BinaryProductsClosure.lean:30`). So `triangEnvelopeIter ∅ n` = ∅ for all n, while thick⟨∅⟩ = {0}. For {k}: `triangEnvelopeIter {k} 0` = D^b(k) | false for ∅ | nonemptiness added to 1.1(i), 1.2, 9.1(ii); witness in Conventions |
| Conv. | add, smd, Aihara–Iyama add are different | 𝒮 = {k ⊕ Σk} in D^b(k) | objects of add(𝒮) are (k ⊕ Σk)ⁿ, with cohomology kⁿ in degrees 0 and −1; k has (1, 0), so k ∉ add(𝒮); k ∈ smd(add(𝒮)) and k ∈ `TauCeti.additiveClosure (k ⊕ Σk)` | the three differ | Neeman's add fixed; witness in Conventions |
| Conv. | order in A ⋆ B | quiver 1 → 2, P₁ = (k → k), P₂ = (0 → k), S₁ = (k → 0) | 0 → P₂ → P₁ → S₁ → 0 gives P₁ ∈ {P₂} ⋆ {S₁}; Hom(S₁, P₁) = 0 (vertex 1 component f₁ must satisfy id ∘ f₁ = 0); a triangle S₁ → P₁ → P₂ → ΣS₁ with first map 0 would give P₂ ≅ P₁ ⊕ ΣS₁, impossible as P₂ is indecomposable with dimension vector (0, 1) | order matters as stated | witness in Conventions |
| Conv. | orthogonals with and without shifts | A = {Σⁿ R : n ≥ 0} in D(R) | without shifts: Hom(Σⁿ R, Y) = H^(−n)(Y) = 0 for n ≥ 0 gives D^(≥1); with all shifts: H^m(Y) = 0 for all m gives 0 | differ; 7.1 uses the unshifted one | witness in Conventions |
| Conv. | decomposition order (Hom only left to right) | HamannHansenScholze2026 Thm 1.3.2(2), pair (D_Eis, D_cusp) | Hom(Eis_(P!) X, Y) = Hom(X, CT_(P∗) Y) = 0 for Y cuspidal, so Hom(D_Eis, D_cusp) = 0 | in our order it is ⟨D_cusp, D_Eis⟩, the reverse of the listing | recorded in Conventions |
| Conv. | levels from 1, generation time from 0 | k[ε] in D^b(mod k[ε]) | k[ε] ∈ ⟨k⟩₂ = `triangEnvelopeIter {k} 1`; generation time 1 | consistent with Mathlib's argument | — |
| Conv. | t-structures cohomological | D(R) | `le 0` = D^(≤0) ∋ ΣR, as H^(−1)(ΣR) = R; `le 0` ⊆ `le 1` | consistent with `TStructure` (`Mathlib/CategoryTheory/Triangulated/TStructure/Basic.lean:54`) | — |
| Conv. | Hom-finiteness | D^b(coh X) for X projective; D^b(mod k[ε]) | Hom(k, Σᵐ k) = Ext^m(k, k) = k for every m ≥ 0, so ⊕ₘ is infinite-dimensional | D^b(mod k[ε]) is not Hom-finite | witness in Conventions |
| Conv. | two phantom conventions | Krah's surface (blow-up of ℙ² in 10 general points) | Hodge numbers 1, 11, 1, so total HH = 13 = rank K₀; the 13 exceptional objects contribute 13, so HH_• of the phantom is 0 | it is both a phantom and an HH-phantom; the predicates still differ in general | witness rewritten |
| 1.1 | finite and coproduct levels | ⟨k⟩ in D^b(mod k[ε]); D(k); ⟨k⟩^[0,0]; ∅ | k[ε] ∈ ⟨k⟩₂ ∖ ⟨k⟩₁ (indecomposable, cohomology k in two degrees); coproduct level 1 of {k} = D(k); ⟨k⟩^[0,0] = {kⁿ} since Hom(k, Σk) = 0; Σk ∉ ⟨k⟩^[0,0]; ⟨∅⟩₁ = {0} | holds | empty-class Check added |
| 1.1(i), (iii) | ⟨𝒢⟩_(n+1) = `triangEnvelopeIter 𝒢 n`; smd(⟨⟩_m ⋆ ⟨⟩_n) = ⟨⟩_(m+n) | {k} in D^b(mod k[ε]), m = n = 1; m = 0 | ⟨k⟩₁ ⋆ ⟨k⟩₁ ∋ k[ε], so the level is ⟨k⟩₂ = T; {0} ⋆ X is the isomorphism closure of X; `retractClosure_extensionProduct_retractClosure_retractClosure` (`Mathlib/CategoryTheory/Triangulated/Subcategory.lean:323`) moves summands out | holds | — |
| 1.1(iv) | thick⟨𝒢⟩ = ⋃_A ⟨𝒢⟩_A^[−A,A] | Σ⁵k in D^b(k) | Σ⁵k = Σ^(−i)k with i = −5 ∈ [−5, 5], so it lies in ⟨k⟩₁^[−5,5] ⊆ ⟨k⟩₅^[−5,5] | holds | — |
| 1.1(v) | Coprod(𝒢[−∞, B]) is Σ-closed | A finite: 𝒢[0, 0] = {k} in D(k) | Coprod({k}) = complexes in degree 0 (Ext¹ = 0 splits extensions), and Σk ∉; with A = −∞, Σ(Σ^(−i) g) = Σ^(−(i−1)) g with i − 1 ≤ B | A = −∞ is needed | hypothesis kept |
| 1.2 | Rouquier dimension | D^b(mod k); D^b(mod k[ε]); T ≠ 0 with {0}; D(k) | 0 (G = k); 1: upper bound via 0 → εX → X → X/εX → 0; lower bound via X_n (n copies of k[ε], differential ε), with cohomology k in degrees 0 and n − 1, indecomposable because summands of perfect complexes are perfect and k is not; ∞; D(k) is a coproduct-sense strong generator with N = 1 but not classical, as ⊕_ℕ k has infinite total cohomology | holds | the D(k) Check is self-contained |
| 1.2(ii), (iii) | invariance under same ⟨𝒢⟩₁ and under equivalence | G versus G ⊕ ΣG | add of the shifts of G ⊕ ΣG lies in add of the shifts of G, and G is a summand of G ⊕ ΣG, so ⟨⟩₁ agree; higher levels depend only on ⟨⟩₁ by the retract lemma | holds | (iii) replaces target fact 3 |
| 2.1 | semiorthogonal decomposition | quiver 1 → 2; D(k × k); n = 1; condition (a) dropped | Hom(P_i, M) = M_i; Hom(P₁, Σᵐ P₂) = 0 for all m; Hom(P₂, P₁) = (P₁)₂ = k, so ⟨⟨P₁⟩, ⟨P₂⟩⟩ fails; without (a), k ∈ D^b(k) with A₁ = A₂ = D^b(k) has two towers (X₁ = k or X₁ = 0) | holds; (a) is needed for (ii) | negative control added |
| 2.1(i) | (b) ⇔ T = A_n ⋆ ⋯ ⋆ A₁ ⇔ T = tri⟨⋃A_i⟩ | i < j, a triangle a_i → X → a_j → Σa_i | its connecting map lies in Hom(A_j, A_i) = 0, so X ≅ a_i ⊕ a_j ∈ A_j ⋆ A_i | holds | added |
| 2.1(v) | ⊕ K₀(A_i) ≅ K₀(T) | quiver | [P₂] = (0, 1) and [P₁] = (1, 1) in K₀ = ℤ² of dimension vectors; determinant −1 | basis, holds | — |
| 2.2(i), (ii) | right admissible ⇔ triangle ⇔ ⟨A^⊥, A⟩ | ⟨P₂⟩ in the quiver; D(ℤ) ⊇ Perf | right adjoint of P₁ is P₂ (Hom(P₂, P₁) = k), with cone S₁ and Hom(Σᵐ P₂, S₁) = 0; left adjoint: Hom(P₁, Σᵐ P₂) = 0 kills P₁, and Ext¹(S₁, P₂) = k from 0 → P₂ → P₁ → S₁ → 0 gives P₁ → S₁ → ΣP₂; Perf(ℤ)^⊥ = 0, so ⊕_ℕ ℤ would have to be perfect | holds; negative control holds | — |
| 2.2(iii), (iv) | hull of right admissibles; refinement | quiver, A₁ = ⟨P₂⟩, A₂ = ⟨P₁⟩, k = 0, 1 | k = 1: middle term ⟨P₁⟩ ∩ ⟨P₁⟩^⊥ = 0; k = 0: (A₁ ∪ A₂)^⊥ = 0 | holds | (iii) added |
| 2.3 | decomposition along infinitely many strata | ℕ with U_n = {0, …, n}; two strata; S_i = ∅ | the left adjoint of ∏_(i ≤ n+1) → ∏_(i ≤ n) is extension by zero, fully faithful and piece-preserving; lim = ∏_ℕ D(k); finitely supported objects miss (k, k, …); for the empty open, S_∅ = ∅ but 2.1 needs n ≥ 1 | the empty index was undefined | "C_i = 0 when S_i is empty" added |
| 3.1 | exceptional object and collection | quiver; k[ε]; ℍ over ℝ; ℙⁿ; empty collection | (P₂, P₁) full and strong, while (P₁, P₂) fails (Hom(P₂, P₁) = k); Ext¹(k, k) = k; End(k[ε]) = k[ε] is not a division ring; End_ℍ(ℍ) = ℍᵒᵖ with Ext^(≠0) = 0; H^m(ℙⁿ, O(d)) = 0 for all m when −n ≤ d ≤ −1, and only H⁰ when d ≥ 0; the empty collection is full iff T = 0 | holds | — |
| 3.1(i), (ii) | tri⟨E⟩ = sums of shifts; right adjoint under finiteness | D(k), E = k, X = ⊕_ℕ k | ⊕ₘ Hom(Σᵐ k, X) is infinite-dimensional; tri⟨k⟩^⊥ = 0, so a triangle would put ⊕_ℕ k in tri⟨k⟩, which it is not | finiteness hypothesis needed | kept |
| 3.1(iii)–(vi) | admissible hull; K₀ basis; full ⇒ maximal; length = rank ⇒ maximal | quiver (length 2, rank 2) | K₀(T) = K₀(Ku) ⊕ ℤ^(n+1) would have rank ≥ 3 > 2 | holds | (vi) added |
| 3.2 | residual component | empty collection; (P₂); (P₁); Φ = Σ | Ku = T; {M : H(M)₂ = 0} = tri⟨S₁⟩; {M : H(M)₁ = 0} = tri⟨P₂⟩; Ku of (ΣE_i) = Ku | holds; the component depends on the collection | ℙ¹ Check replaced |
| 4.1 | (quasi-)phantom | tri⟨E⟩; 0; quiver with A = ⟨P₂⟩, B = ⟨P₁⟩; A = T | K₀ = ℤ is infinite; the zero subcategory is excluded although its K₀ is 0; K₀(B) = ℤ → ℤ² is not an isomorphism; for A = T, B = 0 and the criterion reads K₀(T) = 0 | holds | essential smallness made standing |
| 4.1(ii) | A ⊠ D^b(coh Spec k) = A | Y = Spec k | p₁ = id and p₂*O = O, so thick⟨a ⊗ O⟩ = thick A = A (A is admissible, hence thick) | holds | — |
| 5.1 | categorical resolution, crepancy | (D, id, id); p = id; D̃ = 0; KS25 degree-one del Pezzo | the identity resolution is crepant; D̃ = 0 forces F ≅ π_*π*F = 0 for all F ∈ D₀; for the blow-up σ of the node, Rσ_*O = O (rational singularity) | the unit condition excludes the zero model | Example corrected (see below) |
| 5.1 Remark | crepant ⇔ crepant morphism (Y Gorenstein) | p^! F = Lp*F ⊗ ω_(Ỹ/Y) on perfect F | π* is right adjoint to π_* iff p^! ≅ Lp* on D^perf(Y); at F = O this forces ω_(Ỹ/Y) ≅ O | holds | Remark, not planned |
| 6.1 | (pre)silting, (pre)tilting | ring A; A ⊕ ΣA; quiver P₂ ⊕ ΣP₁; k[ε]; k × k; M = ∅ | Hom(ΣA, Σ¹A) = A ≠ 0; for P₂ ⊕ ΣP₁ and n > 0, Hom(ΣP₁, ΣⁿP₂) = Ext^(n−1)(P₁, P₂) = 0 (n = 1: (P₂)₁ = 0), but at n = −1 Hom(P₂, P₁) = k; thick⟨k[ε]⟩ = K^b(proj) ∌ k; thick⟨k × 0⟩ misses 0 × k; ∅ is silting iff T = 0 | holds; the readings differ | — |
| 6.1 comparison | classical tilting module ⇒ tilting object | T over an Artin algebra A, from TiltingTheory §T2.1 | finite resolution: T ∈ thick⟨A⟩ = K^b(proj A); coresolution 0 → A → T⁰ → ⋯ → Tʳ → 0 in add(T): A ∈ thick⟨T⟩ | holds | T3.3 citation removed |
| 7.1 | t-structure generated by A | D(R) with A = {ΣⁿR : n ≥ 0}; A = {0} | aisle D^(≤0), orthogonal D^(≥1); {0} gives (0, T), a `TStructure` because degenerate ones are allowed | holds | — |
| 7.1(i) | Coprod(A) is closed under summands | X ⊕ Y ∈ Coprod(A) | W = ∐_ℕ (X ⊕ Y) ≅ ∐_ℕ X ⊕ ∐_ℕ Y, and X ⊕ ∐_ℕ X ≅ ∐_ℕ X gives X ⊕ W ≅ W; the cone C of U → V lies in {V} ⋆ {ΣU} ⊆ Coprod(A) | holds; the Tau Ceti lemma does not apply (needs `IsTriangulatedClosed₁`) | proof replaced |
| 7.1(ii), (iii) | Coprod(A)^⊥ = A^⊥; explicit `le n`, `ge n` | D(R) | ^⊥(A^⊥) is closed under coproducts and extensions; `le n` = {X : Σⁿ X ∈ D^(≤0)} = D^(≤n); `ge n` = {X : Σ^(n−1) X ∈ D^(≥1)} = D^(≥n); Mathlib's `le_shift`: Σ^(n′)(Σ^a X) = Σⁿ X when a + n′ = n | holds | — |
| 7.1(iv) | Σ^(±1)-closed A gives `localizingClosure` and a stable t-structure | compact Σ^(±1)-closed set | Coprod(A) is triangulated (0 is the empty coproduct) and summand-closed by (i); `le n` = `le 0` | holds | — |
| 7.2 | (weakly) approximable | D(R), G = R, A = 1; T = 0; A′ ≥ A | ΣR ∈ D^(≤0); Hom(Σ^(−1)R, F) = H¹(F) = 0; with P = ⊕R → F onto H⁰, the cone D has H⁰(D) = 0 and Hⁱ(D) = 0 for i > 0, so D ∈ D^(≤−1), and P lies in the coproduct level 1 of R[−1, 1]; T = 0 with G = 0 qualifies; Hom(Σ^(−A′)G, F) = Hom(Σ^(−A)G, Σ^(A′−A)F) = 0 | holds | Hom half of (ii) added |
| 7.3 | B-homological, local finiteness | Hom(G, −); H⁰ on Perf(R); H = ⊕_(i ≤ 0) Hⁱ on Perf(k) | H(Σʲ k) = k iff j ≥ 0, so H is locally finite but not finite; on D(k)ᵒᵖ the shift is Σ⁻¹, H((Σ_op)ⁱ k) = k iff i ≤ 0, so H is not locally finite | holds; not self-dual | Check added |
| 8.1 | complexity, entropy | D^b(k): δ_t(k, E); Σ; id; zero functor; T = 0; δ_t(0, E) | δ_t(k, E) = Σₙ dim Hⁿ(E) e^(−nt), upper bound from ⊕ Σ^(−n) Hⁿ(E), lower bound because each cone adds at most one dimension in degree −nᵢ; δ_t(k, Σ^N k) = e^(Nt), so h_t(Σ) = t; h₀(id) = 0; zero functor −∞; for T = 0, h = −∞ for every F; δ_t(0, E) = ∞ for E ≠ 0 | holds ("T ≠ 0" needed for h₀(id) = 0) | (iii) proof made exact |
| 8.1(iii) | Fekete, independence of G | split generators G, G′ | δ(G, F^(N+M)G) ≤ δ(G, F^N G) δ(F^N G, F^N F^M G) ≤ δ(G, F^N G) δ(G, F^M G); δ(G′, F^N G′) ≤ δ(G′, G) δ(G, F^N G) δ(G, G′), with finite factors | holds | rewritten |
| 9.1 | generation, split generation | {k}; {k ⊕ Σk} in Perf(k); 𝒢 = ∅ | χ(k ⊕ Σk) = 0, and χ is additive with χ(ΣX) = −χ(X), so everything built has χ = 0 ≠ χ(k) = 1; k is a summand; for ∅, (ii) needs nonemptiness | holds | — |

Further checks from the pass:

- **Context.**
  - Every fact that composes extensions is marked "with the octahedral axiom": 1.1(iii), 2.1, 2.2(iv), 3.1, 3.2 and 8.1.
  - The K₀ statements assume essential smallness, as `TauCeti.TriangulatedK0` requires (`[EssentiallySmall.{w} C]`, `Basic.lean:93`).
- **Generality.**
  - Exceptional objects use End(E) a division ring, which is wider than End = k (the ℍ Check).
  - 7.3 allows any Σ-stable B, which need not be triangulated (Neeman2026 Def 0.1).
  - 2.3 is stated for stable ∞-categories, wider than Fargues–Scholze's presentable ones.
  - 5.1 is stated for any pair (D, D₀).
- **Vacuity.** No statement quantifies over data unrelated to the construction. The 2.3 data are tied by compatibility and convergence.
- **Duplication by object.**
  - Mathlib at the pin has the levels, generators, extension products, orthogonals and t-structures; they are cited, not restated.
  - A grep of both pins for semiorthogonal, silting, categorical entropy and split generation found nothing.
  - "Admissible" occurs only in other senses: Mathlib `admissibleMorphism` in `CategoryTheory/Triangulated/TStructure/AbelianSubcategory.lean`, Tau Ceti exact-category admissibility, and class-number admissible absolute values.
  - "Exceptional" occurs only for exceptional curves, "tilting" only for perfectoid tilts and tilted measures, "Rouquier" only for KLR algebras, "approximable" only in Diophantine approximation, and "phantom" only in unrelated senses.

## Errors found by re-reading the README, all fixed

- **7.3.** The first non-self-duality Check did not compute. It is replaced by H = ⊕_(i ≤ 0) Hⁱ on Perf(k), with values in the table.
- **2.1.** The first negative control without (a) was wrong. It is now the two towers of k in D^b(k) with A₁ = A₂ = D^b(k).
- **3.2 Examples.**
  - The genus list is now g ∈ {4, 6, 7, 8, 9, 10, 12}, with g = 4 general (KuznetsovShinder2025 eq. (1)), and the degree range is 1 ≤ d ≤ 5 (eq. (2)).
  - The degree-one del Pezzo threefold of their Section 3 is 1-nodal, and B_Y is not proper.
- **5.1 Example.** A draft called the resolution "small". KuznetsovShinder2025 Lemma 3.1 uses the blow-up σ: Ỹ → Y of the node, with B̃_Y ⊆ D^b(coh Ỹ) from eq. (22), and Remark 3.2 shows (B̃_Y, σ_*, σ*) is crepant.
- **Conventions.** The phantom witness was rewritten with the Hochschild count 13 = 1 + 11 + 1.
- **Locators.**
  - 2.2(iv) gains Kuznetsov2008 Lemma 2.3.
  - BondalVandenBergh2003 "Section 2.1" is corrected to Section 2.2, eq. (2.1).
- **Final pass.**
  - 2.3 had no meaning for an empty S_i.
  - 7.2(ii) omitted the Hom half.
  - 8.1(iii) said "subadditive up to a constant" where exact subadditivity holds.
  - The 6.1 comparison relied on content that #6445 moves out of §T3.3.

## Notions moved down

None. Every supplier is on main or earlier in the merge order.

In the other direction, TensorTriangularGeometryDictionary's design already took compact generation (§5.1), Bousfield subcategories and localization functors (§5.2), and localization at compact objects (§5.3) from the filed version of this target. This design cites those sections:

- 2.2 identifies right admissible subcategories with §5.2's Bousfield subcategories;
- 7.1 uses §§5.2–5.3;
- 7.2 uses §5.1.

It does not restate them. As that design asked, it drops the filed sentence defining localizing ⊗-ideals, which is §1.4 there.

## Proposed Part IIs

These are research roadmaps that would consume this dictionary; none is planned here.

- **Kuznetsov components and categorical resolutions.**
  - Strongly crepant resolutions (Kuznetsov2014 Def 3.6), with categories linear over D^perf(Y) and relative Serre functors over D^b(coh Y);
  - Beilinson's theorem for ℙⁿ;
  - the Kuznetsov–Shinder decompositions and their degenerations.
  - MinimalModelProgramDictionary's "Downstream consumers" already foresees this roadmap.
- **Mutations and co-t-structures.** Mutations, braid group actions and Serre functors of semiorthogonal decompositions; co-t-structures and the silting–co-t-structure correspondence (AcharHardesty2024 Section 1.4); silting mutation (AiharaIyama2012).
- **Neeman's theorems.** Strong generation of D^perf(X) and D_qc(X) (Neeman2017 Thm 2.1), approximability of D_qc(X) and the preferred equivalence class (Neeman2026 Facts 0.26–0.27), the representability theorems, and the existence of generated t-structures (AlonsoJeremiasSouto2003 Thm A.1).
- **Phantoms and dimension bounds.** Gorchinskiy–Orlov's universal HH-phantoms (Thms 1.12, 1.14), Krah's phantom (Thm 1.1, Cor 5.2), additivity of Hochschild homology over decompositions, and Rouquier dimension bounds (HanlonHicksLazarev2024, Orlov2009).

## Gaps

None. Every proof route ends in one of three places:

- a pinned declaration, listed with its file under "Library declarations checked at the pins";
- a section of a roadmap on main (DGAInfinity, EnhancedDerivedSheaves, SchemeAndStackFoundations, StratifiedAlgebras, TiltingTheory, VStackSheavesAndLisseCategories);
- a section of a roadmap earlier in the merge order: MotivicHomotopyAndCobordismDictionary (100), TensorTriangularGeometryDictionary (371), MinimalModelProgramDictionary (382).

`plan.json` has `"gaps": []`.

## Sources

- **Read, all legally:** all 23 works in the manifest come from arXiv (licence class `open-repository`, status `certified`):
  - AcharHardesty2024, AiharaIyama2012, AlonsoJeremiasSouto2003, BondalOrlov1995, BondalVandenBergh2003, DimitrovHaidenKatzarkovKontsevich2014;
  - FarguesScholze2021, GanatraPardonShende2024, GorchinskiyOrlov2013, HamannHansenScholze2026, HanlonHicksLazarev2024, Kartal2025;
  - Krah2024, Kuznetsov2008, Kuznetsov2014, KuznetsovLunts2015, KuznetsovShinder2025, Neeman2017;
  - Neeman2024Acta, Neeman2026, Orlov2009, Rouquier2008, Vishik2024.
- **Sources that could not be read:** none. There is no `needs-references.toml`.
- **Locator changes in `sources.toml`:**
  - BondalVandenBergh2003: Section 2.1 → Section 2.2 with eq. (2.1).
  - Neeman2017: Remark 1.4 and Observation 1.5 dropped, Thm 2.1 added (printed p. 21).
  - Neeman2026:
    - Observation 0.15 added;
    - Def 0.25 now carries its printed pages, pp. 10–11 (checked on a rendered page);
    - `cited_for` is now 1.1, 7.1, 7.2, 7.3.
  - Kuznetsov2014: Prop 3.7 and Section 5.2 dropped, p. 12 added (p^! on perfect complexes).
  - FarguesScholze2021: Prop VII.6.7 dropped.
  - GorchinskiyOrlov2013: Thms 1.12 and 1.14 added; `cited_for` adds 2.1.
  - Krah2024: Cor 5.2 and "pp. 1–2" added; `cited_for` adds 2.1.
  - KuznetsovShinder2025: Lemma 3.1 now cited with eq. (22).
  - Neeman2024Acta: Reminder 3.1 replaced by Thm 3.2(iv) and Remarks 8.1–8.2.
  - Vishik2024: `cited_for` is now "Scope and ownership".
- **Numbering.** Neeman2024Acta cites weak approximability as Def 0.21 of an earlier version of Neeman2026. The version read numbers it Def 0.25, and the README says so.

## Dependency check

The brief's command was run, `gate --candidate packages/TriangulatedGenerationAndDecompositionsDictionary/design/README.md --only TriangulatedGenerationAndDecompositionsDictionary`, with the board's merge order and the content checkout. Output:

```
candidate: TriangulatedGenerationAndDecompositionsDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
depcheck: 38 roadmaps, 147 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

**Full gate on a scratch copy.** The tree held the README, a placeholder `Suggested.lean` (`import Mathlib`) and a `metadata.toml` (topic `math.CT`). 24 of the 26 checks report 0, among them:

- latex, tex, prnum;
- statement-hygiene, readme-ids-missing, empty-sections;
- layer-ids, target-ids, long-fences;
- stray-files, source-material, metadata.

The other two are artefacts of the scratch copy:

- `depcheck=1`: "NOT IN ORDER", expected before intake.
- `git=1`: the scratch copy is not a git repository.

**Citations resolver.** `roadmaps resolve` on the README ran against main 413d35d and 335 open heads. It found:

- under "Cross-roadmap citations found nowhere": None;
- under "Lean names found nowhere": None.

The resolver does not check library names, so each pinned name was also checked by hand (next section). Main moved from 5f5a1c8 to 413d35d during the job. Neither commit changes the README of any cited roadmap on main.

**Plan validator.** `design.validate_plan` reports no problems.

## Library declarations checked at the pins

Mathlib 9a422c5b:

- **Triangulated generation and extension products:**
  - `ObjectProperty.triangEnvelopeIter` (`Mathlib/CategoryTheory/Triangulated/Generators.lean:63`, with `triangEnvelopeIter 0` the retract closure of the binary-product closure of the shift closure, :68);
  - `triangEnvelopeIter_add` (:87);
  - `triangEnvelope` (:133);
  - `IsStrongTriangulatedGenerator`, `IsClassicalTriangulatedGenerator` (same file);
  - `extensionProduct` (`Mathlib/CategoryTheory/Triangulated/Subcategory.lean:200`);
  - `extensionProduct_assoc` (:280);
  - `retractClosure_extensionProduct_retractClosure_retractClosure` (:323);
  - `extensionProductIter` (:334);
  - `IsTriangulatedClosed₁/₂/₃` (:62/68/74);
  - `ObjectProperty.IsTriangulated` (:174);
  - `Pretriangulated P.FullSubcategory` (:662).
- **Object properties:**
  - `shiftClosure` (`Mathlib/CategoryTheory/ObjectProperty/Shift.lean:125`);
  - `binaryProductsClosure` (`Mathlib/CategoryTheory/ObjectProperty/BinaryProductsClosure.lean:30`);
  - `IsStableUnderRetracts` (`Mathlib/CategoryTheory/ObjectProperty/Retract.lean:30`) and `retractClosure` (:95);
  - `rightOrthogonal` (`Mathlib/CategoryTheory/ObjectProperty/Orthogonal.lean:40`) and `leftOrthogonal` (:49);
  - `IsClosedUnderColimitsOfShape` (`Mathlib/CategoryTheory/ObjectProperty/ColimitsOfShape.lean:191`).
- **Other structures:**
  - `Triangulated.TStructure` (`Mathlib/CategoryTheory/Triangulated/TStructure/Basic.lean:54`);
  - `Functor.IsHomological` (`Mathlib/CategoryTheory/Triangulated/HomologicalFunctor.lean:80`);
  - `Linear` (`Mathlib/CategoryTheory/Linear/Basic.lean:50`);
  - `Idempotents.Karoubi` (`Mathlib/CategoryTheory/Idempotents/Karoubi.lean:42`).
- **Absent:** there is no definition of a triangulated closure, a semiorthogonal decomposition, admissibility in the adjoint sense, an exceptional object, silting, approximability or categorical entropy.

Tau Ceti f98bd9c3:

- `CategoryTheory.ObjectProperty.localizingClosure` (`TauCeti/CategoryTheory/Triangulated/LocalizingClosure.lean:110`), `localizingClosure_le_iff` (:140) and `isStableUnderRetracts_of_isClosedUnderCoproducts_nat` (:82, assumes `IsTriangulatedClosed₁`);
- `TauCeti.additiveClosure` (`TauCeti/CategoryTheory/Preadditive/AdditiveClosure/Basic.lean:50`);
- `TauCeti.TriangulatedK0` (`TauCeti/CategoryTheory/GrothendieckGroup/Triangulated/Basic.lean:154`), with `of_distTriang` (:169), `of_shift_one` (:208) and `map` (:349);
- `TauCeti.DGTwistedObject` (`TauCeti/CategoryTheory/DG/Twisted/Basic.lean:90`) and its instance `isTriangulated` (`.../Twisted/Triangulated.lean:637`);
- `oneSided` (`.../Twisted/OneSided.lean:213`) and `isLeast_isoClosure_oneSided` (:359);
- `SSet.IsStable` (`TauCeti/AlgebraicTopology/Quasicategory/Stable.lean:210`);
- `Pretriangulated (Karoubi C)` (`TauCeti/CategoryTheory/Triangulated/Karoubi.lean:216`). There is no `IsTriangulated` instance on Karoubi, and none is used.

## Ownership checks

These are `roadmaps grep --readme-only -i` over main and every open roadmap pull request, plus the board packages listed in the brief. The bulk relayout pull requests #4629 and #5417 are left out where they only repeat main.

| Pattern | Result |
| --- | --- |
| "Rouquier dimension", "generation time", "categorical entropy", "left admissible", "approximable triangulated" or "weakly approximable" | no match anywhere |
| "split generat" | only "split generators" of a Weierstrass model (NeronModelsAndSemistableAbelianVarietiesPartII) and "unsplit gen…" (OverconvergentAutomorphicForms); unrelated |
| "admissible subcategor" | AbelianVarietiesOverFiniteFields (eigenvalue subcategories), CompletedCohomologyPartII and PadicLocalLanglandsForGL2Qp (admissible Banach representations), AnalyticStacks (admissible subcategories C₀ of affine analytic stacks, a site-theoretic notion); none is the triangulated notion |
| "phantom" | none on main; in open pull requests only phantom maps of spaces and spectra (StableHomotopyKTheory §4.11, GeneralizedCohomology) and phantom edges of state sums (TuraevViroStateSum, CrossedModuleHomotopyStateSums), all unrelated |
| "categorical resolution" | MinimalModelProgramDictionary only, which lists this roadmap as a consumer |
| "silting" | TiltingTheory on main and at #6445 (out of scope); RealizationAndSimpleMindedCollections #3787 ("Not owned here" names silting objects and co-t-structures, which "no roadmap states") |
| "exceptional collection" | LogCalabiYauPairs (uses a full exceptional collection in a computation, owns nothing) |
| "semi-orthogonal decomposition" | AnalyticStacks §2.7 (one decomposition of D(ℤ[T]_■)), RefinedTraceMethods §4.5 (additivity over a decomposition), VStackSheavesAndLisseCategories §VS4.3 (the Harder–Narasimhan one), MinimalModelProgramDictionary, TensorProductAlgebrasAndKnotHomology #4041; all are uses or instances, cited under "Downstream consumers" where relevant |
| "tilting object" or `IsTiltingObject` | TiltingTheory #6445 §T0.0a (change 1); highest-weight tilting modules (QuantumGroupsAtRootsOfUnity, SheafTheoreticSmithTheory, IgusaVarietiesAndTorsionConcentration, SemiInfiniteHighestWeightCategories #5553), a different notion |

No roadmap on main owns a notion of Layers 1–9 at this generality. The only open-PR overlap is TiltingTheory #6445's tilting objects.

## Open-PR suppliers flagged

Each is a new-roadmap pull request earlier in the merge order. The candidate is placed after MinimalModelProgramDictionary, so all three precede it.

- **TensorTriangularGeometryDictionary** (open PR #6567, draft, merge order 371, head c6cafab):
  - §5.1 (compact objects and generation, for 7.2);
  - §5.2 (Bousfield subcategories, for 2.2 and 7.1);
  - §5.3(ii) (the localization triangle, for 7.1).
  - Merge-order risk: if #6567 does not merge first, 2.2's identification and 7.1(iv) lose their supplier.
- **MotivicHomotopyAndCobordismDictionary** (open PR #6633, draft, merge order 100, head 7a51bef):
  - §6.5(ii) (the triangulated homotopy category of a stable quasicategory, for 2.1 and 2.3);
  - §6.5(iv)–(v) (generated t-structures in the presentable setting, for a 7.1 Check).
- **MinimalModelProgramDictionary** (open PR #6482, merge order 382, head 4bd8ed6):
  - §1.1 (crepant morphisms, for the 5.1 Remark);
  - §§7.2, 7.4 (del Pezzo and prime Fano threefolds, Mukai bundles, for the Layer 3 Examples).

**Open revisions of cited roadmaps.**

- TiltingTheory #6445 (@julianAI-bot, head fc44360) changes §T2.1 and §T3.3 and adds §T0.0a. The design cites only §T2.1, whose definition of a classical tilting module is unchanged in substance. It does not depend on §T0.0a or §T3.3 (changes 1–2).
- `roadmaps overlaps` for TiltingTheory, TensorTriangularGeometryDictionary, MinimalModelProgramDictionary and MotivicHomotopyAndCobordismDictionary reports no dropped id among those cited.
- The only id clash it reports is EnhancedDerivedSheaves §E5:presentability.7, between #5451 and #6633. The design does not cite it.

**Supplier sections at open-PR heads.** Each cited section on main was compared with its copy at every open head that touches the supplier. For the open-PR suppliers, the section as read for the design was compared with the current head.

| Supplier sections | Open PRs | Result |
| --- | --- | --- |
| DGAInfinity §§5.2, 5.4, 5.5, 8.1, 9.1 | #3364, #5417, #6552, #6567 | identical |
| EnhancedDerivedSheaves §§E0.4, E0.5, E0.7, E1.3, E5:presentability.2 | #4629, #5417, #5447, #5451, #5481, #6552, #6633 | identical |
| same | #1330 (draft, older base) | italics → backticks and some rewording; every cited notion is still present |
| SchemeAndStackFoundations §§2.6, 2.18, 2.19, 2.20 | #2450, #4629, #4787, #5417, #6636, #6668 | identical |
| VStackSheavesAndLisseCategories §VS4.3 | #4629, #5417 | identical |
| StratifiedAlgebras §S7.4 | none touches it | — |
| TensorTriangularGeometryDictionary §§5.1–5.3 | #6567 | identical |
| MotivicHomotopyAndCobordismDictionary §6.5 | #6633 | identical |
| MinimalModelProgramDictionary §§1.1, 7.2, 7.4 | #6482 | identical |

No open pull request drops or renumbers a cited id.

## Suspicious text

None was found in the target, the supplier READMEs read or the source extractions read for this design.

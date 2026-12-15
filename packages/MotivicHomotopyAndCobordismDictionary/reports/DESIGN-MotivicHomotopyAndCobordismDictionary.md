# DESIGN-MotivicHomotopyAndCobordismDictionary

## Outcome

- `packages/MotivicHomotopyAndCobordismDictionary/design/README.md` is the roadmap. It has 13 layers (0–12) and 37 sections, with Conventions, Downstream consumers, Scope and ownership, Exact supplier contracts and References.
- `packages/MotivicHomotopyAndCobordismDictionary/design/plan.json` has 37 targets and 127 tests.
  - It has three supplier gaps:
    - `pointed-smash-product`, assigned to EnhancedDerivedSheaves;
    - `generated-t-structure`, assigned to EnhancedDerivedSheaves;
    - `big-DM-enhancement`, assigned to MotivesAndAlgebraicCycles.
  - The worker's validator (`design.validate_plan`) returns `[]`.
  - Its summary line reads: "design of MotivicHomotopyAndCobordismDictionary: 13 layers, 37 targets, 127 tests, 3 gaps (3 for suppliers)".
- `packages/MotivicHomotopyAndCobordismDictionary/sources.toml` keeps its 27 works.
  - Every `cited_for` now names the design's section ids.
  - Locators now name what the README cites, with printed pages where I checked them.
  - No work was added and no fetch or references request was made.
  - `sources check` reports 0 problems.
- The dependency check reports 0 problems and no UPWARD or CYCLE line (output below).
- All nine suppliers are on main. No open-PR supplier is cited.

## Coverage: target sections and design sections

| Target | Design § | Notes |
| --- | --- | --- |
| T1 oriented cohomology theory, first Chern class, formal group law | 0.1, 0.2 | (D1)–(D2), (A1)–(A2), (PB), (EH) as in Vis19 Def 2.1 and Lev02 §1. Formal group law, Lazard classification and Mishchenko's [ℙ¹] = −a₁₁ are in 0.2 |
| T1 localisation variant, (EXCI) | 0.4 | (EXCI) is a named strengthening, as the target allowed. A_* on quasi-projective schemes follows Vis19 Def 2.4 (change 10) |
| — | 0.3 CH* and K₀[β, β⁻¹] | new: the two witness theories that the T1 and T2 Checks use |
| T4 degree pairing, numerical quotient | 0.5 | |
| T2 Ω_* and free theories | 1.1, 1.2 | any field; universality and LP09 are cited Checks |
| T3 BP, P(m), K(p, m), P{m} | 2.1, 2.2 | I(m) is Tau Ceti's height ideal (change 9) |
| T5 H(S), H•(S) | 3.1, 3.2, 3.3 | ∞-categorical (change 1); 3.1 owns the space-valued descent criterion |
| T6 smash, pointed mapping spaces | 3.3 | through gap `pointed-smash-product` |
| T7 spheres, Thom spaces | 4.1, 4.2 | 4.1 (iv), the cyclic permutation of T^∧3, is added for 6.4 |
| T8 Grassmannians, ℙ^∞, tautological Thom spaces | 4.3 | quotient Grassmannians and γ_n^∨ (change 5) |
| T9 A¹-homotopy sheaves, A¹-connected | 5.1, 5.2 | A¹-rigidity on Sm_k (AM11 Def 2.1.8); the field form is AM11 Lemma 2.1.11 |
| T10 realisations | — | dropped (change 2); the real checks are restated on real points in 4.1 and 7.2 |
| T11 T-prespectra | 6.1 | |
| T12 Ω-spectra, stable equivalences | 6.2 | |
| T13 symmetric T-spectra | — | dropped (change 1); proposed Part II |
| T14 SH(S) | 6.3, 6.4 | tensorInversion, plus the Ω-spectrum model. Mathlib `IsLocalization` appears in 6.4 (ii) |
| T15 sphere spectrum | 7.1 | |
| T16 bigraded groups and sheaves | 7.1 | |
| T17 η, ν, σ | 7.2 | over Spec ℤ without 1/2 (change 7) |
| T18 Λ-localisation, Moore spectra | 7.3 | no topological supplier (change 8) |
| T19 ring spectra | 8.1 | |
| T20 orientations | 8.2 | NSO09 sign; PPR08's sign is a Check |
| T21 MGL | 10.1 | ring structure cited (change 6) |
| T22 KGL | 9.1, 10.2 | built from big vector bundles, not ℤ × Gr (change 4) |
| T23 big DM(k, R), motive functor | 11.1 | through gap `big-DM-enhancement` |
| T24 MR | 11.2 | |
| T25 GW^[n] of schemes | 9.2 | the geometric theorems are owned here (change 11) |
| T26 KQ | 10.3 | |
| T27 homotopy t-structure | 12.1 | through gap `generated-t-structure` |
| T28 slices | 12.2 | |
| T29 very effective | 12.3 | |
| T30 kq | 12.4 | |

Every filed definition in the target's table has a section. The target's T10 and T13 additions are dropped, with reasons below.

## Changes against the target, with reasons

1. **Strand B is ∞-categorical throughout.**
   - Left Bousfield localisation (open PR 5440, the ModelCategoryTheory family) and the presentable and stable ∞-category material (open PR 2270, the InfinityCategoryTheory family) are not on main.
   - Both PRs add new roadmap folders, so the merge-order rule would allow them. They are still not needed, and avoiding them removes the target's Risk "Foundations in open PRs".
   - EnhancedDerivedSheaves on main has what the ∞-categorical route needs:
     - presentability, accessible localizations and sheaves of spaces;
     - Sp(C) and the tensor product of presentable categories;
     - *tensorInversion*.
   - So:
     - H(S) is BH21 §2.2's subcategory of A¹-invariant Nisnevich sheaves;
     - SH(S) is Rob15 Definition 5.10's H•(S)[T⁻¹];
     - prespectra and Ω-spectra (6.1–6.2) are built inside that setting;
     - 6.4 proves SH(S) ≃ Ω-T-spectra by the telescope formula of *tensorInversion*.
   - Symmetric T-spectra and the model-categorical comparisons (target T13, part of T14) are not needed for the smash product. They are cited (Rob15 Cor 5.9; PPR09K Thm A.30) and proposed as a Part II.
   - The target's Risk "two forms of SH" is settled. The ∞-category is declared once, and the model-categorical one is a cited comparison in a 6.4 Check.
2. **T10, the realisations, is dropped.** The target allowed this if no check needs them.
   - The real-degree checks become unstable computations on real points that use no functor:
     - 4.1: ℝⁿ ∖ 0 ≃ S^(n−1);
     - 7.2: the Hopf map on real points has degree ±2.
   - The complex-realisation checks of T16 and T17 are dropped. They would need realisation functors and the classical stems.
   - Realisations are a proposed Part II.
3. **Generated t-structures and coreflective subcategories go to EnhancedDerivedSheaves.**
   - The target named PR 2270 (StableInfinityCategories §11.1) or the undesigned TriangulatedGenerationAndDecompositionsDictionary. The target has no design to cite, and PR 2270 is not on main.
   - The fact is a general statement about presentable stable ∞-categories. Its natural owner is the roadmap on main that already owns presentability and compact generation, so a gap there avoids an open-PR dependency.
   - The needed fact is Lurie's HA Prop 1.4.4.11 for presentable stable ∞-categories, as Hoy15 §2.1 (p. 4) uses it:
     - the subcategory generated under colimits and extensions is presentable;
     - it is coreflective;
     - it is the connective part of a t-structure.
   - It is the gap `generated-t-structure`, assigned to EnhancedDerivedSheaves Layer E5:presentability. That layer already owns presentability and compact generation.
   - 12.2's right adjoints for Σ^(2q,q)SH(S)^eff come from the same gap, because a localizing subcategory is the case of a set closed under desuspension. So no Brown representability is needed.
4. **KGL is built from the K-theory presheaf of big vector bundles, not from ℤ × Gr.**
   - SchemeKTheoryOperations §6.9 gives ℤ × Gr only over a regular base, as a representability statement in a homotopy category. A level of a prespectrum has to be an object of H•(S).
   - 9.1 takes PW18 §5's big vector bundles, so that restriction is a strict functor, and K(X) as their K-theory space. This is a presheaf of spaces through EnhancedDerivedSheaves §E0.5's coherent nerve.
   - The Bott map b is exterior product with the Koszul complex of x: O(−1) → O. The projective bundle equivalence (SchemeKTheoryOperations §5.5) makes it an equivalence K → Ω_T K.
   - The ℤ × Gr description is a cited 9.1 Check.
   - The target's bonding class [O(−1)] − [O] is PPR09K's −b. A 10.2 Check shows that the level maps (−1)ⁿ give an equivalence between the two Ω-spectra.
5. **MGL is the Thom spectrum of the dual tautological bundles γ_n^∨.**
   - Tau Ceti's Grassmannians parametrize rank-n quotients of O^N, so their universal bundle γ_n is a quotient bundle. Voevodsky and PPR08 use the tautological subbundle, which is γ_n^∨ after O^N is identified with its dual by the standard basis. This is the new Conventions bullet "Tautological bundles".
   - Witness: on ℙ^∞, γ₁ = O(1) and γ₁^∨ = O(−1).
   - With this choice, z*(th_MGL) restricts on ℙ¹ to −Σ(1), PPR08's normalisation (Definition 1.2.1 and Example 1.2.3, pp. 3–4). So the orientation in this roadmap's convention (NSO09 §6.2) is c_MGL := −z*(th_MGL).
   - A 10.1 Check confirms the sign on ordinary cohomology: z*(th) of a line bundle is c₁, and c₁(O(−1)) on ℙ¹ is minus a point.
6. **The ring structures of MGL, KGL and KQ are cited, not constructed.** I first tried two constructions and rejected both.
   - *Products from Thom-space maps through sequential colimits.* A map out of a sequential colimit in the homotopy category is determined only up to a lim¹ term.
     - For KGL and MR, the lim¹ terms vanish (10.2 (iii), 11.2 (iv)), and 10.2 and 11.2 use exactly that for the orientation classes.
     - For MGL ∧ MGL → MGL, killing lim¹ needs the Thom isomorphism for MGL, which needs MGL's own product. The argument is circular.
   - *Coherence through elementary-matrix homotopies.* The A¹-homotopies that make block permutations of Th(γ^∨) commute are not canonical: two choices differ by a K₂-type class. So they do not give a coherent product.
   - A correct construction needs one of:
     - structured spectra, with PPR08 Def 2.1.1's commutative symmetric ring spectrum and Rob15 Cor 5.9;
     - the motivic Thom spectrum functor, with BH21 §16.2 and Thm 16.13;
     - the multiplicative K-theory machines of PPR09K Thm 3.6 and Cor 3.8, and of PW18 Thm 1.5.
   - All of these are proposed for a Part II. The README says so in its Summary and under "Not stated".
   - What the README still proves:
     - MGL, KGL and KQ as objects;
     - their units;
     - the Thom class and c_MGL;
     - c_KGL;
     - F and H as maps of spectra.
   - Every Check that uses a ring structure is marked as cited.
   - MR is the exception: it is a commutative algebra (11.2 (i)), because γ^* is lax symmetric monoidal (EnhancedDerivedSheaves §E5:abstract.3).
7. **ν and σ need no 1/2.** The target's correction expected 1/2 ∈ O_S. DI13 Remark 4.3 replaces the split complex numbers by ℤ × ℤ, and the split quaternions and octonions are defined over ℤ. So 7.2 defines η, ν and σ over Spec ℤ and base-changes them.
8. **Λ-localisation has no topological supplier.**
   - GeneralizedCohomology G3.9 and StableHomotopyKTheory §7.1 concern topological spectra and are not needed.
   - SH(S)_Λ is the subcategory of local objects for the small set of maps m on the compact generators, an accessible localization (EnhancedDerivedSheaves §E3.2).
   - 7.3 (i) proves the telescope formula 𝟙_Λ = colim(𝟙 →m₁ 𝟙 →m₂ ⋯). Its exact condition is that every m ∈ M divides m_i ⋯ m_j for every i and some j ≥ i.
   - Moore spectra are defined inline as cofibres.
9. **Brown–Peterson ideals come from Tau Ceti.**
   - I(m) is Tau Ceti's `FormalGroup.heightIdeal` of the universal p-typical law, with `FormalGroup.heightIdeal_zero` and `TauCeti.LazardRing.isPrime_heightIdeal`.
   - BordismFormalGroups §1.5 and §5.1 identify it with (v₀, …, v_(m−1)) in Araki's generators.
   - The triage said Tau Ceti has no formal group laws. In fact Mathlib has `FormalGroup` and Tau Ceti has the Lazard ring and height ideals at the pins.
   - The target's "P(∞) = CH*/p" holds only in characteristic 0 (Lev02 Thm 5.13). In 2.2 it is a cited Check. P(∞) itself is defined as the free theory of the additive law over 𝔽_p.
10. **Localisation in Vishik's form.**
    - The target asked for an oriented Borel–Moore theory with lci pullbacks. Its axioms are only in LM07, which is uncertified and has no legal copy.
    - 0.4 states Vishik's (EXCI) (Vis19 p. 6). A_*(Z) is defined for quasi-projective Z as a colimit over projective maps from smooth schemes (Vis19 Def 2.4, p. 7). This is the form the consumer Vis24 uses.
    - 1.1 gives Ω_* on Sch_k with projective push-forward, smooth pullback and the operators c̃₁, which is Lev02 §3's structure.
    - The full Borel–Moore axiom system with lci pullbacks is not stated.
11. **The geometric theorems for Grothendieck–Witt spectra of schemes are owned here.** No roadmap on main owns them for schemes. 9.2 proves:
    - Nisnevich descent (Sch17 Thms 9.6–9.7);
    - homotopy invariance (Sch17 Thm 9.8);
    - the projective-line theorem (Sch17 Thm 9.10).

    The routes go through GeometryOfNumbersAndQuadraticArithmetic §§6.8a and 6.10 and SchemeKTheoryOperations §§4.2, 5.2 and 5.5. HermitianKTheoryOfPoincareCategories §§0.2 and 0.5 enter only in the affine comparison Check. The target's HermitianK §1.3 is not needed, because F and H are defined levelwise from 9.2 (iv).
12. **The space-valued Nisnevich criterion is owned here (3.1 (ii)).**
    - Sources: BH21 Appendix A, Prop A.2 and the paragraph after it (p. 104); MV99 §3.1 Prop 1.4 for sheaves of sets.
    - SchemeKTheoryOperations §4.12 proves the criterion only for presheaves of spectra.
    - SchemeAndStackFoundations §2.13 proves it only for sheaves of sets.
13. **The very effective non-example is over a field only.** The target already asked for this. 12.3's Check uses the unit 𝟙 → KGL and Hoy15 Thm 2.3. It is marked as a cited-theorem Check.
14. **Suppliers the target listed that the design does not use:**
    - GeneralizedCohomology;
    - StableHomotopyKTheory;
    - ModelCategoryTheory and open PR 5440;
    - open PR 2270;
    - the TriangulatedGenerationAndDecompositionsDictionary target;
    - SchemeAndStackFoundations §2.14;
    - MotivesAndAlgebraicCycles §§4.1–4.3 (they enter through the big-DM gap);
    - HermitianKTheoryOfPoincareCategories §1.3;
    - BordismFormalGroups F3.1 and F3.3 (the p-typical law and Araki's generators are §1.5);
    - AlgebraicVectorBundles Layers 1–3 (only §4.2 is used).

## Adversarial pass

There is one row per statement. Each row gives the instances tried, the values computed, and the verdict.

| § | Statement | Instances tried | Computed values | Verdict |
| --- | --- | --- | --- | --- |
| 0.1 | oriented cohomology theory (D1)–(D2), (A1)–(A2), (PB), (EH) | zero functor; ℙ(L) for L of rank one; X = ∅; CH*; K₀[β, β⁻¹] | zero functor satisfies every axiom, so nothing forces A*(k) ≠ 0; ℙ(L) ≅ X with basis {1} (n − 1 = 0); A*(∅) = 0 by additivity, so every push-forward from ∅ is 0 | Holds. Additivity is stated in (D1) so that A*(∅) = 0 |
| 0.2 | c₁ of a transverse section; A*(ℙⁿ); F_A; extension to all line bundles; φ_A; Mishchenko | CH*; K₀[β, β⁻¹]; ℙ¹ × ℙ¹; zero theory; [ℙ^r] for K₀ | F_CH = u + v and [ℙ¹] = 0; F_K = u + v − βuv, so a₁₁ = −β and [ℙ¹] = β = χ(O_ℙ¹)β; c₁(O(1, 1)) − c₁(O(1, 0)) − c₁(O(0, 1)) = −β·[O_pt]β⁻² ≠ 0; (∂F_K/∂y(x, 0))⁻¹ = (1 − βx)⁻¹ = Σβ^r x^r, so [ℙ^r] = β^r = χ(O_ℙʳ)β^r | Holds. The extension in (iv) uses Jouanolou's torsor X ×_(ℙ^N) J and (EH) injectivity |
| 0.3 | CH* and K₀[β, β⁻¹] are oriented theories | ℙ¹ → Spec k; Spec k; L ⊗ M | π_*(c₁^K(O(1))) = (χ(O) − χ(O(−1)))β⁻¹β = 1; degree of π_*(1): 0 + d with d = −1, matching β in degree −1; 1 − L^∨M^∨ = (1 − L^∨) + (1 − M^∨) − (1 − L^∨)(1 − M^∨); CH⁰(k) = ℤ | Holds |
| 0.4 | (EXCI); A_*(Z) by colimit; free theories inherit (EXCI) | Z = ∅; Z smooth; Z non-reduced; CH* | j = id, so j* is an isomorphism; id_Z is final; projective V → Z with V smooth factors through Z_red, so A_*(Z) = A_*(Z_red); CH* is Tau Ceti's `exact_pushforward_restrict` with `restrict_surjective` | Holds. Vishik's characteristic-0 statements are cited Checks |
| 0.5 | degree pairing, numerical quotient, projection compatibility | CH*(ℙⁿ); rational point; ⟨1, 1⟩; K₀ on ℙ¹ | ⟨hⁱ, h^(n−i)⟩ = 1; ⟨1, [x]⟩ = 1 by (A1); ⟨1, 1⟩_X = [X]_A; ⟨1, 1⟩_(ℙ¹) = β for K₀[β, β⁻¹] | Holds. Symmetry uses commutativity of A*(X), which (D1) states |
| 1.1 | Ω_* in four steps; operations; ϑ to CH_* | [ℙ¹ → Spec k]; trivial L; X = ∅; finiteness of F_𝕃(c̃₁L, c̃₁M) | [ℙ¹] ∈ Ω₁(k), ϑ([ℙ¹]) ∈ CH₁(Spec k) = 0; c̃₁(O) = 0 by step 3 with the section 1; Z_*(∅) = 0; step 2 with W = Y, π = id and r = dim Y + 1 kills c̃₁^(dim Y+1) | Holds. Universality (Lev02 Thm 3.6) is cited, characteristic 0 |
| 1.2 | free theories Ω ⊗_𝕃 R | ψ additive; ψ = 0 to the zero ring; ψ = id; ψ: a₁₁ ↦ −β | Ω ⊗ ℤ → CH by ϑ; A = 0; A = Ω; [ℙ¹]_A = −ψ(a₁₁) = β | Holds. (i) is conditional on Ω* having localisation, which is cited in characteristic 0 |
| 2.1 | BP_*, ψ_BP, I(m) as height ideals, K(p, m)_* | m = 0, 1, ∞; (p, v₁ − 1); K(p, m); v_i = 0 for i ≥ 1 | I(0) = 0; I(1) = (p), since the x-coefficient of [p](x) is p; I(∞) = (p, v₁, …) with quotient 𝔽_p; v₁ − 1 is inhomogeneous (\|v₁\| = 2(p − 1) ≠ 0); [p](x) = v_m x^(p^m) over K(p, m)_*, height m; Araki's relation gives pℓ_n = p^(pⁿ)ℓ_n, so ℓ_n = 0 for n ≥ 1 and the law is additive | Holds |
| 2.2 | BP, P(m), P{m}, K(p, m) as free theories | m = 0, 1, ∞; ℙⁿ; Spec k in characteristic 0 | P(0) = BP; P(1) = BP/p; P(∞) is additive mod p, which is CH*/p in characteristic 0 (cited); BP*(ℙⁿ) = BP*(k)[h]/(h^(n+1)); P(m)(k) = 𝔽_p[v_m, v_(m+1), …] for 1 ≤ m < ∞ (cited) | Holds. Quillen's idempotent is a recorded comparison |
| 3.1 | Nisnevich site on Sm_S; space-valued descent criterion | Zariski square; S = Spec ℚ, X = 𝔸¹, U = 𝔸¹ ∖ 0, V = 𝔸¹ ∖ {−1, −2}, p(s) = s² + 2s; constant presheaf with two points | p′(s) = 2s + 2 vanishes only at −1, so p is étale on V; p⁻¹(0) = {0, −2} and p′(0) = 2 ≠ 0, so p⁻¹(0) ∩ V = Spec ℚ reduced; the two-point presheaf sends squares to pullbacks but F(∅) ≠ ∗ | Holds. F(∅) ≃ ∗ is a needed condition, because the empty family covers ∅ |
| 3.2 | H(S), L_mot, base change, compact generation | S = ∅; 𝔸ⁿ_S; regular S | H(∅) ≃ Δ[0]; 𝔸ⁿ is terminal; regular-base comparison with SchemeKTheoryOperations §6.9 is a cited Check | Holds |
| 3.3 | H•(S) with ∧ | S⁰; ∗; (𝔸¹)₊ ∧ X₊; S = ∅ | S⁰ ∧ A ≃ A; ∗ ∧ A ≃ ∗; (𝔸¹ × X)₊ ≃ X₊; H•(∅) ≃ Δ[0] | Holds given the gap `pointed-smash-product` |
| 4.1 | S^(p,q), T, (ℙ¹, ∞) ≃ T ≃ S^(2,1), 𝔸ⁿ ∖ 0 ≃ S^(2n−1,n), cyclic permutation of T^∧3 | n = 1; real points; the 3-cycle and the swap; S = ∅ | 𝔸¹ ∖ 0 = 𝔾_m = S^(1,1); ℝⁿ ∖ 0 ≃ S^(n−1), with n − 1 = (2n − 1) − n; the 3-cycle matrix has determinant +1, so it is a product of elementary matrices and A¹-homotopic to id; the swap of T^∧2 has determinant −1, so this argument does not apply to it, and 6.4 uses only the 3-cycle; every sphere is 0 over ∅ | Holds |
| 4.2 | Thom spaces | zero bundle; O over S; O^n; X = ∅ | Th(0) = X₊; Th_S(O) = T; Th_X(O^n) ≃ S^(2n,n) ∧ X₊; Th_∅(V) = ∗ | Holds |
| 4.3 | Gr(n, ∞), ℙ^∞, Th(γ_n^∨), sum and stabilisation maps | n = 0, 1, N; N < n; ℙ^∞ | Gr(1, N) = ℙ^(N−1); Gr(N, N) = S; Gr(n, N) = ∅ for N < n; Th(γ₀^∨) = S⁰; γ₁ = O(1), γ₁^∨ = O(−1) | Holds. Quotient versus sub convention fixed (change 5) |
| 5.1 | π_i^(A¹), π_(a,b)^(A¹) | 𝔸ⁿ; a discrete A¹-invariant sheaf; b = 0 | all trivial; π₀ = F, higher trivial; π_(a,0) = π_a | Holds |
| 5.2 | A¹-connected, A¹-rigid | Spec k; Spec L, L ≠ k finite; 𝔾_m; curves of genus ≥ 1; x² + y² + z² = 0 over ℝ | Spec k connected and rigid; Spec L rigid with π₀ = Spec L, which has no k-point, so not connected; O(U)[t]^× = O(U)^× for reduced U, so 𝔾_m is rigid and π₀(𝔾_m) = 𝔾_m although 𝔾_m = S^(1,1); the conic has no real point, so it is not A¹-connected (cited AM11 Cor 2.1.5) | Holds. For non-reduced U, 1 + εt is a unit, which is why rigidity is checked on Sm_k |
| 6.1 | A-prespectra, F_n, Σ^∞ | level n of Σ^∞_T X; C = Δ[0]; A = S⁰ | T^∧n ∧ X; Sp_A(Δ[0]) = Δ[0]; sequences E₀ → E₁ → ⋯ | Holds |
| 6.2 | Ω-spectra, stable equivalences, spectrification | truncated suspension prespectrum (∗ below m, A^∧n ∧ X from m on); (∗, ∗, …) | it is F_m(A^∧m ∧ X), and Map(F_m(A^∧m ∧ X), E) = Map(X, Ω_A^m E_m) = Map(X, E₀) = Map(Σ^∞X, E) for Ω-spectra E; level 0 is ∗ against X | Holds. Stable but not levelwise, as the filing asked |
| 6.3 | SH(S) = H•(S)[T⁻¹]; Σ^(p,q); f*, f_*, f_♯ | (p, q) = (1, 1), (2, 1), (1, 0); S = ∅ | (S¹)^∧(p−2q) ∧ T^∧q has bidegree (p − 2q)(1, 0) + q(2, 1) = (p, q); Σ^(1,1) = 𝔾_m ∧ −, Σ^(2,1) = T ∧ −, Σ^(1,0) = S¹ ∧ −; SH(∅) = 0 | Holds |
| 6.4 | SH(S) ≃ Ω-T-spectra; compact generators; triangulated homotopy category | S = ∅; (∗, ∗, …); E with all [Σ^(p,q)Σ^∞X₊, E] = 0 | both sides 0; (∗, ∗, …) ↔ 0; such E is 0 | Holds. The telescope formula needs 4.1 (iv). Rob15 Cor 5.9 comparison cited |
| 7.1 | E^(p,q), π_(p,q), homotopy sheaves, lines | Σ^(a,b)E; zero spectrum; [𝟙, Σ^(p,q)E] | π_(p,q)(Σ^(a,b)E) = π_(p−a,q−b)(E); 0; [𝟙, Σ^(p,q)E] = [Σ^(−p,−q)𝟙, E] = π_(−p,−q)(E) | Holds |
| 7.2 | η, ν, σ | bidegrees; split composition algebras of dimension 2m; real points; swap; S = ∅ | η: (3, 2) − (2, 1) = (1, 1); the Hopf construction on S^(2m−1,m) goes S^(4m−1,2m) → S^(2m,m), stable degree (2m − 1, m): (1, 1), (3, 2), (7, 4) for m = 1, 2, 4; on real points θ ↦ [cos θ : sin θ] has degree ±2, and the swap negates it; all zero over ∅ | Holds |
| 7.3 | Λ-local spectra, L_Λ, telescope formula | Λ = ℤ; M = 2^ℕ with m_i = 2; M generated by 2 and 3 with m_i = 2; M = ℤ_(>0) with m_i = i!; 𝟙/m | identity; condition holds (2^a divides 2^(j−i+1)); condition fails, since 3 never divides a power of 2, so the colimit is 𝟙[1/2] ≠ 𝟙[1/6]; condition holds; (𝟙/m)_Λ = 0 for m ∈ M | Holds. The condition in (i) is exactly what is needed |
| 8.1 | homotopy ring spectra, E₁, E_∞ | 𝟙; zero spectrum; MR; MGL, KGL, KQ | 𝟙 commutative; zero ring spectrum with zero rings; MR commutative algebra by 11.2 (i); MGL, KGL and KQ cited | Holds. Ring structures of MGL, KGL and KQ are cited Checks (change 6) |
| 8.2 | orientation c\|ℙ¹ = Σ(1); c₁ of globally generated bundles; sign conversion | zero ring spectrum; x + y − βxy; MGL, KGL, MR | Σ(1) = 0, so exactly one orientation; −F(−x, −y) = x + y + βxy; c_MGL = −z*th, c_KGL = [O] − [γ₁^∨], c_MR from 11.2 (iv) | Holds. The meeting point with Strand A (PPR08 §2) is cited |
| 9.1 | K presheaf, Bott class, b: K ≃ Ω_(ℙ¹,∞)K | X = ∅; a field F; b in K₀(ℙ¹); restriction to ∞ | K(∅) = ∗; π₀K(F) = ℤ; [O] − [O(−1)] = [O_0], χ = 1 − 0 = 1, so b ≠ 0; x is invertible on the chart at ∞, so the Koszul complex is acyclic there | Holds. ℤ × Gr comparison cited |
| 9.2 | GW^[n] of schemes; descent, homotopy invariance, projective line, Bott sequence | field k with char ≠ 2; F ∘ H and H ∘ F; GW^[2]_0(k); X = ∅ | GW^[0]_0(k) = GW(k); F ∘ H = 1 + duality = 2 on ℤ; H ∘ F(⟨a⟩) = ⟨a, −a⟩ ≅ ⟨1, −1⟩ = ⟨a⟩(⟨1⟩ + ⟨−1⟩); alternating forms are hyperbolic, so GW^[2]_0(k) = ℤ by half the rank; 0 over ∅ | Holds. Risk: the Witt-group input to (ii) (below) |
| 10.1 | Thom prespectrum of γ_n^∨, MGL, e, th_MGL, c_MGL | n = 0; level-0 fibre inclusion; z*th on CH*; S = ∅ | Th(γ₀^∨) = S⁰; the n-th Thom space over the stabilised base point restricts to T^∧n, and 𝟙 ≃ Σ^(−2n,−n)Σ^∞T^∧n → MGL is e; z*(th)(O(−1)) = c₁(O(−1)) = −[pt] on ℙ¹, hence c_MGL = −z*th; MGL = 0 over ∅ | Holds. The sign rests on PPR08 Ex 1.2.3 and is confirmed on CH* |
| 10.2 | KGL, KGL^(2n−i,n) = K_i, (2, 1)-periodicity, c_KGL | n = 0, i = 0; S ≠ ∅; the −b convention; lim¹ | [Σ^∞X₊, Σ^(−i,0)Σ^(2n,n)KGL] = [S^i ∧ X₊, K] = K_i(X); unit [O_S] ≠ 0; (−1)^(n+1)b = (−b)(−1)ⁿ, so the level maps (−1)ⁿ commute with bonding; K(ℙ^N) = K(S)^(N+1) on the [O(−j)], so restrictions are surjective and lim¹ = 0 | Holds |
| 10.3 | KQ, KQ^(p,q) = GW^[q]_(2q−p), Σ^(8,4)-periodicity, F, H | (p, q) = (0, 0), (2, 1), (8, 4); unit; F(β); S = ∅ | GW^[0]_0, GW^[1]_0, GW^[4]_0 = GW^[0]_0 (consistent with Σ^(8,4)); unit ⟨1⟩ and F(⟨1⟩) = [O]; F(β) = b since β's underlying complex is the Koszul complex; F ∘ H = 2; KQ = 0 over ∅ | Holds. H commutes with bonding by the projection formula |
| 11.1 | DM(k, R) = DM_eff^∞[R(1)[2]⁻¹], motive functor M, γ^* | M(T); M(𝔾_m); M(Σ^(p,q)E); R = 0 | M(T) = R(1)[2], M(S^(1,1)) = R(1)[1], consistent with (q)[p] for (2, 1) and (1, 1); M(Σ^∞𝔾_m₊) = R ⊕ R(1)[1]; DM(k, 0) = 0 | Holds given the gap `big-DM-enhancement` |
| 11.2 | MR = γ^*(R(0)), H^(p,q), c_MR | Hom(R(i)[2i], R(1)[2 + s]) for i ≥ 2; H^(p,0)(k); H^(2q,q); R = 0 | by cancellation this is H̃^(s−i+1)_Nis(𝔾_m^∧(i−1); R) = 0, so H̃^(2,1)(ℙ^N) → H̃^(2,1)(ℙ¹) is bijective and lim¹ = 0; H^(p,0)(k) = R iff p = 0; H^(2q,q) = CH^q (MAC §4.18); MR = 0 for R = 0 | Holds |
| 12.1 | homotopy t-structure | 𝟙, Σ^∞X₊; Σ^(±1,±1)𝟙; Σ^(−1,0)𝟙 over a field; S = ∅ | connective (p − q ≥ 0); p − q = 0 for Σ^(±1,±1)𝟙, so both are generators; π_(−1,0)(Σ^(−1,0)𝟙) = π_(0,0)𝟙 ≠ 0 with s − w = −1, so not connective (cited Morel via Hoy15 Thm 2.3); both halves 0 over ∅ | Holds given the gap `generated-t-structure` |
| 12.2 | SH^eff, f_q, s_q | Σ^(2,1)Σ^∞X₊; effective E; 0; Σ^(2q+2,q+1)SH^eff | Σ^(2,1)Σ^∞X₊ = Σ^(1,0)Σ^∞(𝔾_m ∧ X₊), a summand of Σ^(1,0)Σ^∞(𝔾_m × X)₊, so effective; f_q E = E for q ≤ 0; s_q(0) = 0; s_q E = 0 there | Holds |
| 12.3 | SH^veff, f̃₀, ring structure on f̃₀E | 𝟙; Σ^(2,1)E; Σ^(−1,0)𝟙 over a field; E very effective | 𝟙 ∈ SH^veff; closed under Σ^(2,1); Σ^(−1,0)𝟙 ∉ SH^veff by 12.1's computation, so SH^veff is not triangulated; f̃₀E = E | Holds. (iii) uses closure under ∧ for f̃₀E ∧ f̃₀E and f̃₀E^∧3 |
| 12.4 | kq = f̃₀KQ, kq_Λ | [𝟙, kq]; field of char ≠ 2; Λ = ℤ[1/2]; S = ∅ | [𝟙, kq] = [𝟙, KQ]; π_(0,0)kq = GW(k); kq_Λ ≃ f̃₀(KQ_Λ), since 𝟙_Λ is a sequential colimit and f̃₀ preserves filtered colimits; kq = 0 over ∅ | Holds. ARO20's hypothesis (1.6) is not imposed |

Duplication and interfaces:

- 3.2 and 4.3 versus SchemeKTheoryOperations §6.9 are comparison Checks; §6.9 is recorded as the narrower owner.
- 3.1 (ii) versus SchemeKTheoryOperations §4.12 (spectra) and SchemeAndStackFoundations §2.13 (sets): 3.1 (ii) is the space-valued case and does not consume §4.12.
- 0.5 versus MotivesAndAlgebraicCycles §0.5 is a Check for CH*.
- 9.2 specialises GeometryOfNumbersAndQuadraticArithmetic §§6.8a and 6.10. HermitianKTheoryOfPoincareCategories §0.5 is an affine comparison Check.
- 11.1 consumes MotivesAndAlgebraicCycles §§4.6, 4.9, 4.11 and 4.12 and restates none of them.

## Errors found by re-reading the README, all fixed

- **MGL's product.** An earlier draft built it through "even block permutations" and sequential colimits. This is unsound, because of the phantom and lim¹ circularity described in change 6. The ring structures are now cited, and the 8.1 and 8.2 Checks are adjusted.
- **MGL's bundle.** An earlier draft used Th(γ_n) for Tau Ceti's quotient bundle γ_n. That gives Th(O(1)) as the first space, not Th(O(−1)). 4.3 and 10.1 now use γ_n^∨, and Conventions has the "Tautological bundles" bullet.
- **Lurie's Higher Algebra was cited directly** in Layer 12, but I did not read it. It is now cited through Hoy15 §2.1 (p. 4), which states how it combines HTT and HA.
- **Lev02's heading is "Remarks 1.2"**, not "Remark 1.2". This is fixed in the README references and in `sources.toml`.
- **Line-number forms in the supplier contracts** ("same file, line …") are replaced by full `path:NN` pins.
- **A backticked non-library name** (a supplier's function name in 3.1's Check) is replaced by words.
- **10.1 (ii)'s base point** is now named: ℙ⁰ = Gr(1, 1), the image of Gr(0, ∞) = S under stabilisation.
- **The Summary was over 600 words.** It is shortened to 491, and "Related roadmaps" moves below the layer list.
- **Scope and ownership** attributed the space-valued descent criterion to 3.2. It is 3.1 (ii).
- **The SchemeKTheoryOperations §4.12 contract** now says that 3.1 (ii) runs the same argument for presheaves of spaces and does not consume it.

## Notions moved down

The three gaps (below) move general ∞-categorical and motivic foundations to their natural owners:

- the presentably symmetric monoidal smash product on pointed objects goes to EnhancedDerivedSheaves;
- generated t-structures and their coreflections go to EnhancedDerivedSheaves;
- the ∞-enhancement of big DM goes to MotivesAndAlgebraicCycles.

Nothing that another roadmap or target planned is moved into this roadmap, apart from the Grothendieck–Witt geometric theorems of 9.2 (change 11). No roadmap owns those for schemes.

## Proposed Part IIs

- **Multiplicative structures.** This Part II would own:
  - MGL as a commutative and E_∞ ring spectrum, through PPR08 Def 2.1.1 with Rob15 Cor 5.9, or the motivic Thom spectrum functor of BH21 §16;
  - the ring structures of KGL (PPR09K Thm 3.6, Cor 3.8) and KQ (PW18 Thm 1.5);
  - normed motivic spectra (BH21);
  - the formal group laws of MGL and KGL from these products.
- **Model-categorical motivic homotopy theory.** Symmetric T-spectra, Jardine's and Hovey's model structures, and the comparison with the ∞-categories of Layers 3 and 6 (PPR09K Appendix A; Rob15 Cor 5.9).
- **Realisations.** Complex and real Betti realisation (MV99 §3.3; PPR09K Thms A.23, A.45). This would restore the target's T10 checks against classical stems.
- **Representability and comparison theorems.** These are Levine–Morel universality, Levine's Ω* ≅ MGL^(2∗,∗), Hopkins–Morel, ℤ × Gr representability over a general base, and Morel's description of the heart.
- **Non-A¹-invariant and isotropic settings.** MS_S over derived schemes (AHI25 §§6–7) and isotropic motivic categories (Vis24).

## Gaps

- **pointed-smash-product.**
  - Supplier: EnhancedDerivedSheaves, section "Layer E5:presentability: Presentable categories, Ind-completion and their extensions".
  - Needed by: 3.3.
  - Statement: let C be a presentable, cartesian closed ∞-category. Its pointed objects C_* = C ⊗ Spaces_* carry a presentably symmetric monoidal smash product with unit the pointed terminal object, and X ↦ X₊ is symmetric monoidal and left adjoint to the forgetful functor.
  - Source: Rob15 Cor 5.4 and Remark 5.5 (arXiv v3, p. 99), which use HA Prop 4.8.2.11.
  - Why EnhancedDerivedSheaves: it has *presentableTensor* and pointed spaces through Tau Ceti's `SSet.coslice`, but states no smash product on C_*.
- **generated-t-structure.**
  - Supplier: the same section.
  - Needed by: 12.1, 12.2, 12.3.
  - Statement: let C be a presentable stable ∞-category and G a small set of objects. The full subcategory generated by G under colimits and extensions is presentable and coreflective, and it is the connective part of a t-structure. When G is closed under desuspension it is the localizing subcategory generated by G.
  - Source: HA Prop 1.4.4.11, as Hoy15 §2.1 (p. 4) uses it.
  - Why EnhancedDerivedSheaves: it owns compact generation and accessible localizations, but not generated t-structures.
  - Overlap with an open PR: open PR #2270, from another author, adds StableInfinityCategories. Its §11.1, "t-structures generated by objects", states the same fact (HA Prop 1.4.4.11).
    - It is built on that PR's own PresentableInfinityCategories, not on EnhancedDerivedSheaves' presentable categories. SH(S) and its relatives are EnhancedDerivedSheaves objects.
    - No roadmap compares the two presentability notions, and StableInfinityCategories is not in the merge order.
    - So I assigned the gap to EnhancedDerivedSheaves rather than cite §11.1. If the reviewer prefers, the gap can be discharged by EnhancedDerivedSheaves importing §11.1 after #2270 merges, together with a comparison of the two notions.
  - No other roadmap on main or in an open PR states the pointed smash product of the first gap. Its source, HA Prop 4.8.2.11, is cited nowhere else. The only other match for "4.8.2.11" is Kerodon's Remark 4.8.2.11 in open PR #5273, which is unrelated.
- **big-DM-enhancement.**
  - Supplier: MotivesAndAlgebraicCycles, section "Layer 4: transfer foundations, geometric motives, and compact support".
  - Needed by: 11.1, 11.2.
  - Statement: let k be a perfect field and R a commutative ring.
    - DM_eff^∞(k, R) is presentably symmetric monoidal, and its homotopy category is §4.6's DM_eff(k, R) with ⊗tr.
    - M^eff: H•(k) → DM_eff^∞(k, R) is colimit-preserving and symmetric monoidal, with X₊ ↦ R_tr(X).
    - Change of coefficients is compatible with M^eff.
    - DM(k, R) is the *tensorInversion* of R(1)[2]. Its compact part has homotopy category §4.11's DM_gm(k, R).
  - Why MotivesAndAlgebraicCycles: Layer 4 builds DM_eff(k, R) as a triangulated category and DM_gm(k, R) by its own InvertTensor, without an ∞-enhancement.
  - This is the target's Risk "the big DM(k, R) is new". I chose a supplier gap over the narrowing to DM_gm that the target allowed. MR and the motive functor on all of SH(k) are what RSO24 and DV25 use.

## Sources

- **Certified and read for this design.** The following entries' locators were checked against the extracted texts, with printed pages where the text has them:
  - Lev02, Vis19, Vis24, MV99, PPR09K, Hov01, Rob15, BH21, Hoy15, AM11, DI13;
  - PPR08, NSO09, CD19, Sch17, PW18, Voe02, SO12, ARO20.
- **Pages checked this job:**
  - PPR09K: Def 2.1 and Remark 2.2 on p. 5, Remark 2.5 on p. 6.
  - PW18: Thm 1.5 on p. 4; Def 7.1, Thms 7.2 and 7.5 on p. 21.
  - BH21: App A Prop A.2 on p. 104; Remark 15.24 on p. 90; §16.2 on p. 95.
  - NSO09: §6.2 on pp. 16–17; §10 on p. 38.
  - Hoy15: §2.1 and Lemma 2.1 on p. 4; Lemma 2.2 on pp. 4–5.
  - SO12: Def 5.5 on p. 21; Lemma 5.6 and Thm 5.7 on p. 22.
  - ARO20: Def 2.1 on p. 3; Remark 2.2 on p. 4.
  - Voe02: §1 on p. 371; §2 on p. 373.
  - Rob15: Remark 4.17 on p. 88; Cor 5.4 and Remark 5.5 on p. 99; Def 5.10 on p. 101; Cor 5.11 on p. 102.
- **CD19 §11.1 and §11.2.c** are cited without pages. The extraction prints page numbers in oldstyle numerals that I could not read reliably.
- **Certified, locators as triage recorded them:** LP09 (Thm 1), Bac17 (§3, Prop 4), and the consumer papers RSO24, DV25, Fas25, LS25 and AHI25. The design cites only the triage locators of these.
- **Uncertified: LM07.** It is settled, and no request was made. Every statement attributed to it is also attributed to Lev02, Vis19 or Vis24.
- **Not read:**
  - Lurie's Higher Algebra and HTT: cited only through Hoy15 §2.1 and Rob15;
  - Jardine's *Motivic symmetric spectra* and Voevodsky's ICM 1998 address: not cited;
  - Balmer's papers on derived Witt groups: Sch17 cites them for the Witt input to 9.2 (ii).

  None of these is a reference key.

## Risks for the reviewer

- **The Witt-group input to 9.2 (ii).** Homotopy invariance for Grothendieck–Witt spectra of regular schemes with 1/2 needs the same statement for triangular Witt groups (Sch17 Thm 9.8 combines it with K-theory). No supplier states it. 9.2 (ii) owns it, and I did not read Balmer's proof.
- **Gap sizes.** `big-DM-enhancement` is a substantial addition to MotivesAndAlgebraicCycles Layer 4. The two EnhancedDerivedSheaves gaps are standard facts from HA.
- **The orientation sign** rests on PPR08 Ex 1.2.3 and on the CH* computation in the 10.1 Check. Both agree.
- **Small models.** Sm_S is replaced by a small skeleton (Conventions), so the presheaf categories are presentable in the next universe.

## Dependency check

Command: the brief's `gate --candidate packages/MotivicHomotopyAndCobordismDictionary/design/README.md --only MotivicHomotopyAndCobordismDictionary`, with the board's merge order and the content checkout. Output:

```
candidate: MotivicHomotopyAndCobordismDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
depcheck: 33 roadmaps, 131 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

**Full gate on a scratch copy.** The tree held the README, a placeholder `Suggested.lean` (`import Mathlib`) and a `metadata.toml`. Every check passed except two, both artefacts of the scratch copy:

- `depcheck=1`: "NOT IN ORDER", expected before intake;
- `git=1`: the scratch copy is not a git repository.

The checks that passed include latex, tex, prnum, private-paths, statement-hygiene, forbidden, dropped, readme-ids-missing, layer-ids, target-ids, long-fences and source-material.

**Citations resolver.** `roadmaps resolve` checks against main and 307 open roadmap PRs at their heads. It found:

- under "Cross-roadmap citations found nowhere": None;
- under "Lean names found nowhere": None.

The resolver does not check library names. I grepped every pinned Mathlib and Tau Ceti name in the contracts at the pins, and they are listed there with file and line, for example:

- `Mathlib/RingTheory/FormalGroup/Basic.lean:57` for `FormalGroup`;
- `Mathlib/CategoryTheory/Triangulated/TStructure/Basic.lean:54` for `CategoryTheory.Triangulated.TStructure`.

## Ownership checks

These are `roadmaps grep --readme-only` runs over main and every open roadmap PR. Matches only inside the bulk PRs #2772, #4629 and #5417 were checked against their main copies.

| Pattern | Result |
| --- | --- |
| "motivic space", "oriented cohomology theor", "slice filtration", "A¹-connected" | no match anywhere |
| "MGL", "KGL", "SH(S)", "SH(k)" | no match anywhere |
| "algebraic cobordism" | RefinedTraceMethods only, in a reference title |
| "motivic spectr", "motivic homotopy" | MotivesAndAlgebraicCyclesPartII (Berkovich motives); EllipticKTheory and RefinedTraceMethodsPartII (the motivic spectral sequence); KTheoryFiniteLocalFields (a reference title) |
| "homotopy t-structure", "motivic stable homotopy" | MotivesAndAlgebraicCyclesPartII §§2.3 and 4.10, for Scholze's Berkovich motives on arc-stacks, not SH(S); SolidAnalyticRings; RefinedTraceMethods |
| "very effective" | no match anywhere; the case-insensitive search hits only the substring of "every effective" |
| "Thom space" | topological: GeneralizedCohomology, CharacteristicClasses, TangentialBordism, StringOrientation, StableHomotopyKTheoryPartII |
| "Morel.Voevodsky" | SchemeAndStackFoundations (Nisnevich squares, a supplier); SchemeKTheoryOperations §6.9 (the narrower regular-base form) |
| "Brown.Peterson", "Morava K" | topological: BordismFormalGroups, TangentialBordism, ChromaticHomotopyTheory, GeneralAlgebraicKTheoryPartII |
| "hermitian K-theory spectrum" | no match anywhere |
| "KQ" as a word, case-insensitive | unrelated tokens only: path algebras kQ (GrothendieckEulerForms, ZigzagPreprojective, DGAInfinity), products k·q (TensorProductCombinatorics, GeometricTopology, PadicFunctionalAnalysis and others), Σ^kQ (HermitianKTheoryOfPoincareCategories), t = kq (ArithmeticKTheory), the compositum KQ∞ (AutomorphicCongruences), G = KQ (ReductiveGroupsPartII, RealSemisimpleLieGroups) |

No roadmap on main or in an open PR owns a notion of Layers 0–12 at this generality. The neighbouring forms are listed under "Narrower or neighbouring forms elsewhere" in the README. `roadmaps list` shows no open PR adding a motivic, cobordism or Grothendieck–Witt roadmap folder.

## Open-PR suppliers flagged

None. All nine suppliers are on main:

- EnhancedDerivedSheaves;
- SchemeAndStackFoundations;
- AlgebraicVectorBundles;
- BordismFormalGroups;
- SchemeKTheoryOperations;
- GeometryOfNumbersAndQuadraticArithmetic;
- HermitianKTheoryOfPoincareCategories;
- QuadraticFormInvariants;
- MotivesAndAlgebraicCycles.

**Supplier sections at open-PR heads.** I compared each cited `###` section on main with its copy at the head of every open PR that touches the supplier (`roadmaps list`, then `roadmaps show --pr`):

| Supplier sections | Open PRs | Result |
| --- | --- | --- |
| EnhancedDerivedSheaves §§E0.3, E0.4, E0.5, E0.8, E2.7, E3.2, E3.3, E5:abstract.2–4, E5:presentability.1–2 | #4629, #5417, #5447, #5451, #5481 | identical |
| same | #1330 | an older draft copy, which lacks text main has since added. Every name cited here (*tensorInversion*, *presentableTensor*, *spectra* and the rest) is present in it |
| SchemeAndStackFoundations §§2.12, 2.13, 4.14, 5.1–5.7, 5.13 | #2450, #4787, #5417 | identical |
| AlgebraicVectorBundles §4.2 | #5417 | identical |
| BordismFormalGroups §§1.2, 1.3, 1.5, 5.1 | #2772, #4352, #5417 | identical |
| SchemeKTheoryOperations §§1.6, 4.2, 4.12, 5.2, 5.5, 6.9 | #2772, #5417 | identical |
| SchemeKTheoryOperations §2.1 | #2772 | one reference link removed; the text is unchanged |
| GeometryOfNumbersAndQuadraticArithmetic §6.4 | #2772 | one Needs list reordered |
| GeometryOfNumbersAndQuadraticArithmetic §6.8a | #4629 | an EnhancedDerivedSheaves citation renumbered (E5:spectra-comparison → .1) |
| GeometryOfNumbersAndQuadraticArithmetic §§6.4, 6.8a, 6.10 at the other heads | #3027, #5417 | identical |
| HermitianKTheoryOfPoincareCategories §§0.2, 0.5 | #4629, #5314, #5417 | identical |
| QuadraticFormInvariants §4A | #5417, #5447 | identical |
| MotivesAndAlgebraicCycles §§0.5, 4.4, 4.6, 4.9, 4.11, 4.12, 4.18 | #5417, #6510 | identical |

No open PR drops or renumbers a cited section id.

## Suspicious text

None found in the target, the supplier READMEs read or the source extractions read for this design.

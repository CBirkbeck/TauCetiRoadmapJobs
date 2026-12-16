# Review of MotivicHomotopyAndCobordismDictionary (pull request #6633 at 44e033d)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review is repaired, since the triangulated homotopy category and the generated t-structures are now stated in this roadmap's own 6.5, with the sentence saying that they belong to StableInfinityCategories, and EnhancedDerivedSheaves gains only §E5:presentability.7. There is one small correction (the Conventions attribute the sphere identifications to a passage of Dugger–Isaksen that fixes them differently) and two format notes, none blocking; one question for the author about 7.2 (ii) is carried over. Two items are left for the human reviewers.

## C01 — The Conventions say the sphere identifications are fixed "as in DI13 Remark 2.8 and Example 2.12", but that Example fixes them by another route and another base point.

A reader who opens the locator to see which identification of ℙ¹ with S^(2,1) the signs of 7.2 and 8.2 refer to finds a different one. In the Conventions (the item on sphere identifications, line 114) the equivalences are fixed "through Zariski excision, the cofibre sequence of 𝔾_m ⊂ 𝔸¹ and the join decomposition, as in DI13 Remark 2.8 and Example 2.12", and 4.1 points ℙ¹ at ∞ = [1 : 0] and passes through T = 𝔸¹/(𝔸¹ ∖ 0) with the coordinate of the chart ℙ¹ ∖ ∞. DI13 Example 2.12 (1), p. 9, orients ℙ¹ based at [1 : 1] or [0 : 1], through the two-chart covering diagram with the inclusion and the inversion of 𝔸¹ ∖ 0, with the coordinate y/x of the other chart, and never passes through T; Remark 2.8 is the remark on the units of GW(k), not on the identifications (DI13 lines 344–358 and 415–437).

The smallest change: say that the identifications are this roadmap's own and that DI13 Remark 2.9–2.10 and Example 2.12 fix orientations of the same spheres by suspension data; or adopt DI13's suspension data in 4.1. The Question below is about what then follows for 7.2 (ii).

## N01 — §E5:presentability.7 of EnhancedDerivedSheaves is also the id that the open #5451 gives a different new section.

The second of the two to merge renumbers its addition and its citations. The description already says so.

## N02 — The References entry for Higher Algebra lists Proposition 1.3.5.21 (p. 129), which the README's text never cites, and omits Proposition 1.3.5.9 (p. 125), which the added MotivesAndAlgebraicCycles §4.21 cites beside it.

Both locators are right (stability of D(A) on p. 125, presentability on p. 129). Listing both in the entry, with "for MotivesAndAlgebraicCycles §4.21", keeps the consumer's list in step with what its supplier addition cites.

## Deferred findings

- D01 — resolved: the description's merge-order block now opens "No open pull request must merge before this one" and lists #5451 only among the shared-folder orders, with no fixed place for this pull request.

## Questions for the author

- 7.2 (ii) asserts that η, defined through 4.1's identifications, equals the class of the Hopf construction on the split complex numbers, citing DI13 Proposition 4.10 (p. 21). That proposition is stated for ℙ¹ and 𝔸² ∖ 0 "oriented as in Example 2.12". By C01 the orientation of ℙ¹ in 4.1 differs from DI13's at least by the inversion of the coordinate of 𝔾_m, which represents ε and does not change η, since ηε = η (DI13 Lemma 4.8, p. 20). What I could not settle is the sign that the order of the two cones in each pushout contributes, for ℙ¹ and for the join presenting 𝔸² ∖ 0: 4.1 does not say which chart is the first cone, and 4.1 (ii) takes the factor 𝔾_m last where DI13 takes it first. Is the equality in (ii) exact for the choices of 4.1, or should (ii) read "for the orientations of DI13 Example 2.12", or "up to the sign comparing the two"?

## Verified sound

| target | README | computed / source | result |
|---|---|---|---|
| 0.1 oriented theories (sample) | (D1)–(D2), (A1)–(A2), (PB), (EH); zero theory satisfies all | Vis19 Definition 2.1 p. 5 (lines 184–209), Lev02 §1 pp. 57–58; A*(ℙ(E)) = 0 is free over the zero ring | holds |
| 0.2 formal group law (headline) | [ℙ¹]_A = −a₁₁; c₁(O) = 0 | π_*(u + v + a₁₁uv) = 2[ℙ¹] + a₁₁ against π_*Δ_*1 = [ℙ¹]; Lev02 §2 pp. 58–59, Remark 2.5 (degree 1 − i − j) | holds |
| 0.3 CH and K₀[β, β⁻¹] (sample) | c₁^K(L⊗M) = u + v − βuv; π_*c₁^K(O(1)) = 1; [ℙ¹] = β | 1 − L^∨M^∨ = (1−L^∨)+(1−M^∨)−(1−L^∨)(1−M^∨); (χ(O) − χ(O(−1)))β⁻¹β = 1 − 0; χ(O_ℙ¹)β = β; Lev02 Examples 1.1, 2.4 | holds |
| 0.4 localisation | (EXCI); A_*(Z) = A_*(Z_red); Z = ∅ | Vis19 p. 6 line 212, Definition 2.4 p. 7 line 253, line 256; j = id for Z = ∅ | holds |
| 0.5 degree pairing (sample) | ⟨y, f*x⟩ = ⟨f_*y, x⟩; ⟨1,[x]⟩ = 1; θ surjective needed in (iii) | Vis24 p. 4 line 160, p. 5 line 191; (A1) on Spec k → X → Spec k; ⟨θx, θy⟩ = θ⟨x,y⟩ covers all y′ only if θ onto | holds |
| 1.1 algebraic cobordism (sample) | four steps; c̃₁(L)^(dim Y+1) = 0; ϑ[ℙ¹] = 0 | Lev02 §3 pp. 59–60 lines 112–138; dim Y + 1 > dim W = dim Y; CH₁(Spec k) = 0; Theorem 3.6 char 0 line 97 | holds |
| 1.2 free theories (sample) | [ℙ¹] = 2[ℙ¹] + a₁₁ in Ω_*(k), any field | c̃₁(L)²[ℙ¹×ℙ¹] = (pt×ℙ¹, trivial bundle) = 0 by step 2 (r = 1 > 0); c̃₁(L)c̃₁(M) = [pt]; Lev02 §5 p. 63 | holds |
| 2.1 (i) (headline, Lean; sample) | I_n(F) = (a₀, …, a_(n−1)) for commutative F over commutative R | n = 0: ⊥ = span ∅; n = 1: (p); 𝔾_m, p = 2: [2]x = 2x + x², (1+x)²/(1+2x) − 1 = x² − 2x³…, so (2, 1) = ⊤ = I₂ | true; not in the library |
| 2.1 Check, F_BP at p = 2 | x⁴-coefficient of [2]x is v₂ + 4v₁³; F = x + y + v₁xy + v₁²(x²y+xy²) | ℓ₁ = −v₁/2, ℓ₂ = (v₂ + ℓ₁v₁²)/(2 − 16): [2]x = 2x + v₁x² + 2v₁²x³ + (v₂ + 4v₁³)x⁴ = 2x +_F v₁x² +_F v₂x⁴; 4ℓ₁²(x²y+xy²) | holds |
| 2.2 BP, P(m), K(p, m) (sample) | P(0) = BP, P(1) = BP/p, K(p, ∞) = P(∞); p-series v_m x^(p^m) | Vis24 §3.2 pp. 6–7 lines 268–307, §1 p. 3 line 95; height ideal m is 0, m + 1 contains the unit v_m | holds |
| 3.1 Nisnevich site (sample) | square over ℚ with p(s) = s² + 2s; constant two-point presheaf | p′ = 2s + 2 vanishes only at −1; p⁻¹(0) = {0, −2}, so {0} in V; S ×_S S = S but F(∅) ≠ ∗; BH21 Proposition A.2 p. 103 | holds |
| 3.2 Day convolution, f_* | (F ⊛ G)(X) = F(X) × G(X); f_* from BH21 p. 13 | (X, X, Δ) is terminal: a map from (X₀, X₁, φ) is the pair of components of φ; BH21 lines 663–666 give f_*, line 658 products | holds; earlier C02 repaired |
| 3.3 Ω_A | exists by (ii) and the adjoint functor theorem (Rob15 Corollary 5.4, p. 99) | Rob15 line 4570: C ↦ C_∗ monoidal left adjoint; ∧ preserves colimits in each variable | holds; earlier C02 repaired |
| 4.1 spheres (sample) | T ≃ S¹ ∧ 𝔾_m; 𝔸ⁿ ∖ 0 ≃ S^(2n−1,n); cyclic permutation of T^∧3 | MV99 Lemma 2.15 p. 111, Corollary 2.18 p. 112, Example 2.20 p. 113; permutation matrix of a 3-cycle has det +1; real points ℝⁿ ∖ 0 ≃ S^(n−1), n − 1 = (2n−1) − n | holds; C01 on the attribution |
| 4.2 Thom spaces (sample) | Th(V ⊞ W) = Th V ∧ Th W; Th(Oⁿ) = T^∧n ∧ X₊; ℙ(V ⊕ O)/ℙ(V) | MV99 Definition 2.16 p. 111, Proposition 2.17 (1)–(3) p. 112; Th_∅ = cofibre of ∗ → ∗ | holds |
| 6.3 SH(S) (sample) | Σ^(p,q) = (S¹)^(p−2q) ∧ T^q; stable | T^q = S^(2q,q), so S^(p,q); 𝔾_m ≃ S⁻¹ ∧ T invertible; Rob15 Definition 5.10 p. 101, Corollary 5.11 p. 102; BH21 §4.1 p. 19 | holds |
| 6.2 Check, 6.4 (headline) | Ω-T-spectra; truncated suspension prespectrum | Map(F_m(T^m ∧ X), E) = Map(X, Ω^m E_m) = Map(X, E₀); level 0 is ∗ against X | holds |
| 6.5 (new section) | hC triangulated; (3, ι, −δ) not distinguished; `le 0` = C′; n ≥ 0 needed | HA 1.1.2.9 p. 24, 1.1.2.10 p. 25, 1.1.2.11 p. 26, 1.1.2.14 p. 27, 1.1.4.1 p. 33, 1.4.4.11 p. 160; Ext¹(ℤ/3, ℤ) = ℤ/3, εδ = −εδ forces 2δ = 0; `le_shift`, `ge_shift`, `ge_one_le` at the pin; π₋₁(Σ⁻¹Hℤ) = ℤ | holds; earlier R01 repaired |
| 7.2 Hopf elements | η ∈ π_(1,1); real degree ±2; (ii) | (3,2) − (2,1) = (1,1); θ ↦ [cos θ : sin θ] has period π; DI13 Definition 4.7 p. 20, Proposition 4.10 p. 21, Example 2.12 p. 9 | holds; (ii) asked |
| 8.2 orientations (sample) | c restricts to +Σ(1); PPR08 uses −Σ(1); F ↦ −F(−x, −y) | NSO09 p. 17 lines 485–486 (+); PPR08 lines 124–125 (−); −(−x − y − βxy) = x + y + βxy | holds |
| 10.1 MGL (sample) | c_MGL = −z*th restricts to Σ(1) | PPR08 Definition 1.2.1: th restricts to Σ_T(1), c = z*(th) with c restricted to ℙ¹ equal to −Σ(1); c₁(O(−1)) = −[pt]; Definition 2.1.1 p. 10 | holds |
| 10.2 KGL (sample; headline) | KGL^(2n−i,n)(X) = K_i(X); (−1)ⁿ level maps | [S^i ∧ X₊, K] = π_iK(X); (−1)^(n+1)b = (−b)(−1)ⁿ; PPR09K Definition 2.1, Remark 2.2 p. 5 (class [O(−1)] − [O]), Remark 2.5 p. 6 | holds |
| 10.3 KQ (sample; headline) | KQ^(p,q)(X) = GW^[q]_(2q−p)(X); Σ^(8,4)KQ ≃ KQ | PW18 (7.1) p. 20, Definition 7.1, Theorems 7.2, 7.5 p. 21, line 865: BO^(2n−i,n) = KO^[n]_i; F∘H = 2 on K₀(k) = ℤ | holds |
| 12.1 homotopy t-structure | SH_(≥n) = `le (−n)`; heart over a perfect field | Σ^(−1,0)𝟙 ∈ `le 1`, π_(−1,0) = π_(0,0)𝟙 ≠ 0; Hoy15 Theorem 2.3 p. 5; Bac17 Conventions p. 5 line 212, §2 p. 6 line 255 | holds; earlier C01 repaired |
| 12.3 very effective | closed under ∧, hence Σ^(2,1); Σ^(1,0) by pushout; not triangulated | SO12 Lemma 5.6 p. 22 (∧ only); Σ^∞(ℙ¹, ∞) = cofib(Σ^∞S₊ → Σ^∞ℙ¹₊); unit 1 ↦ [O] ≠ 0 in K₀(k); Bac17 Remark p. 10 lines 411–413 | holds; earlier C02 repaired |
| 12.4 kq (headline) | π_(0,0)kq = GW(k), char k ≠ 2; kq_Λ = f̃₀(KQ_Λ) | [𝟙, kq] = [𝟙, KQ] = GW^[0]_0(k); f̃₀(colim KQ) = colim f̃₀KQ along m_i | holds |
| EnhancedDerivedSheaves §E5:presentability.7 (added) | X₊ ∧ Y₊ has ab + 1 points; S⁰ ∧ S⁰ against S⁰ × S⁰ | 2·3 + 1 = 7; 2 against 4 points; HA Example 4.8.1.21 p. 715, Proposition 4.8.2.11 p. 720; Rob15 Corollary 5.4, Remark 5.5 p. 99 | holds |
| MotivesAndAlgebraicCycles §4.21 (added) | D∞ stable and presentable; monoidal by CD19; cancellation only for perfect k | HA 1.3.5.9 p. 125, 1.3.5.21 p. 129; CD19 Proposition 5.1.12 p. 171, Definition 5.2.16 p. 190, §11.1 p. 304; ℤ/2 ⊗^L ℤ/2 has ℤ/2 in degrees 0, −1; Hom(R, R) = R ≠ 0 | holds |

- Source locators checked against the text: about 110 in 17 sources (Lev02, Vis19, Vis24, MV99, Rob15, BH21, DI13, PPR08, NSO09, PPR09K, PW18, SO12, Hoy15, Bac17, HA, CD19, and RSO24 for the downstream statement), among them every locator of the fifteen sampled targets, of 6.5 and of the two supplier additions. The README flags no locator as unverified.
- Library declarations opened at the pins: `FormalGroup.heightIdeal`, `heightIdeal_zero`, `heightIdeal_one`, `heightIdeal_eq_span`, `heightIdeal_succ_eq_sup_of_sub_mem` (`TauCeti/RingTheory/FormalGroup/Height/Ideal.lean`); `SSet.IsStable` (`TauCeti/AlgebraicTopology/Quasicategory/Stable.lean`); `CategoryTheory.Equivalence.hasShift` (`TauCeti/CategoryTheory/Shift/Autoequivalence.lean`); `SSet.HomotopyCategory` (`Mathlib/AlgebraicTopology/SimplicialSet/HomotopyCat.lean`); `CategoryTheory.Triangulated.TStructure` with its fields `le_shift`, `ge_shift`, `zero'`, `ge_one_le` (`Mathlib/CategoryTheory/Triangulated/TStructure/Basic.lean`). The 75 backticked library names of the README each resolve to a declaration of that name at the pins. Neither pin has a quasi-projective morphism class, a presentable ∞-category or the height ideal in Araki coefficients.
- Cross-roadmap citations resolved on main: 53 distinct sections of 10 roadmaps (table below), each heading found under its id; the cited statement opened wherever the title alone does not show the use (the named items of EnhancedDerivedSheaves, GeneralizedCohomology §2.11, GeometryOfNumbersAndQuadraticArithmetic §6.10.1–6.10.2, SchemeKTheoryOperations §6.9, MotivesAndAlgebraicCycles §§4.6, 4.11, 4.12, 4.18); the two added sections read in this pull request's diff.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with `declaration uses sorry` at 61:8 as the only message. The elaborated type is `∀ {R} [CommRing R] {p} (hp : Nat.Prime p) (F : FormalGroup R) [F.IsComm] (n : ℕ), F.heightIdeal p n = Ideal.span (F.arakiCoeff hp '' Set.Iio n)`, the README's 2.1 (i); no binder is lost.
- One-tactic probes on a copy of the file, all failing: `simp` (no progress), `rfl`, `exact FormalGroup.heightIdeal_eq_span _ _ _` (does not elaborate against the goal), `simp [FormalGroup.heightIdeal_eq_span]`, `aesop`, `exact?`. The theorem is not padding.
- Automatic checks: every check passed at this head; none set aside. The change outside the folder is the two supplier additions only: EnhancedDerivedSheaves gains §E5:presentability.7 after §E5:presentability.6 (28 added lines, none changed); MotivesAndAlgebraicCycles gains §4.21 after §4.20, one sentence at the end of its supplier paragraph, one at the end of the Layer 4 Dependencies and one References entry, each naming only what §4.21 uses.
- Dependency check: `depcheck: 36 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Wording: an 8-word shared-run scan of the README against the texts of its sources finds no run longer than 10 words, all of them formulas or standing hypotheses ("let S be a Noetherian scheme of finite Krull dimension").

Downstream use: 2.1 (i), for a prime p and a commutative formal group law F over a commutative ring R, I_n(F) = (a₀, …, a_(n−1)), 5 clauses: prime p → Mathlib `Nat.Prime`; R, F commutative → Mathlib `CommRing`, `FormalGroup`, `FormalGroup.IsComm`; I_n(F) → Tau Ceti `FormalGroup.heightIdeal`; a_i → Tau Ceti `FormalGroup.arakiCoeff`; the first n of them → `Ideal.span` of the image of `Set.Iio n`. Stated in `Suggested.lean`; elaborates with no further hypothesis.

Downstream use: RSO24 Theorem 1.1 in the form of its §1 (lines 91–104), for a field F of exponential characteristic c ≠ 2 and Λ = ℤ[1/c], the unit 𝟙 → kq induces 0 → K^M_(2−n)(F) ⊗ Λ/24 → π_(n+1,n)𝟙_Λ → π_(n+1,n)kq_Λ → 0, 7 clauses: base Spec F → Conventions; Λ, 𝟙_Λ → 7.3; π_(n+1,n) → 7.1; KQ over a field with 2 invertible → 10.3; kq_Λ → 12.4 (iii); the unit map → 12.3 (iii), 12.4 (ii); K^M_*(F) → K2SymbolsBrauer §5.4. Not statable at the pins (no presentable ∞-categories); the module docstring's reason holds against the suppliers as they are.

Headline theorems (README Summary): the formal group law of an oriented theory (0.2; not statable, named in the docstring); Brown–Peterson height ideals (2.1 (i); stated); SH(S) as Ω-T-spectra with compact generators (6.3–6.4; not statable, named); KGL, KQ and π_(0,0)kq = GW(k) (10.2, 10.3, 12.4; not statable, named).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicVectorBundles §4.2 | yes | yes | relative Spec as a right adjoint |
| 0.2 | BordismFormalGroups §1.2 | yes | yes | Lazard ring, universality |
| 0.2 | BordismFormalGroups §1.3 | yes | yes | invariant differential |
| 0.3 | SchemeAndStackFoundations §5.1 | yes | yes | Chow groups |
| 0.3 | SchemeAndStackFoundations §5.2 | yes | yes | push-forward, flat pullback, localisation |
| 0.3 | SchemeAndStackFoundations §5.3 | yes | yes | first Chern class |
| 0.3 | SchemeAndStackFoundations §5.4 | yes | yes | projective bundles |
| 0.3 | SchemeAndStackFoundations §5.5 | yes | yes | refined Gysin maps |
| 0.3 | SchemeAndStackFoundations §5.6 | yes | yes | intersection products |
| 0.3 | SchemeAndStackFoundations §5.7 | yes | yes | K₀, G₀, K-theoretic push-forward |
| 0.3 | SchemeAndStackFoundations §5.13 | yes | yes | homotopy invariance |
| 0.3 | SchemeKTheoryOperations §5.5 | yes | yes | projective bundle equivalence |
| 0.3 | SchemeKTheoryOperations §5.2 | yes | yes | regular K-theory |
| 0.5 (Check) | MotivesAndAlgebraicCycles §0.5 | yes | yes | numerical equivalence for Chow groups |
| 1.1 | SchemeAndStackFoundations §§5.2–5.3 | yes | yes | |
| 2.1 | BordismFormalGroups §1.5 | yes | yes | p-typical laws |
| 2.1 | BordismFormalGroups §5.1 | yes | yes | invariant prime ideals |
| 3.1 | SchemeAndStackFoundations §2.12 | yes | yes | Nisnevich topology |
| 3.1 | SchemeAndStackFoundations §2.13 | yes | yes | distinguished squares, sheaf criterion |
| 3.1 | EnhancedDerivedSheaves §E2.7 | yes | yes | *spaceSheaves* on a small site |
| 3.2 | GeneralizedCohomology §2.11 | yes | yes | Day convolution, universal property |
| 3.2 | EnhancedDerivedSheaves §E0.3 | yes | yes | localizations |
| 3.2 | EnhancedDerivedSheaves §E0.8 | yes | yes | presentability of presheaves |
| 3.2 | EnhancedDerivedSheaves §E2.7 | yes | yes | |
| 3.2 | EnhancedDerivedSheaves §E3.2 | yes | yes | *accessibleLocalization*, *adjointFunctorTheorem* |
| 3.2 | EnhancedDerivedSheaves §E5:abstract.3 | yes | yes | monoidal localizations |
| 3.2 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | *compactObjects* |
| 3.2 (Check) | SchemeKTheoryOperations §6.9 | yes | yes | regular-base H•(S) |
| 3.3 | EnhancedDerivedSheaves §E5:presentability.7 | added here | yes | pointed objects, smash product |
| 3.3 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentableTensor* |
| 3.3 | EnhancedDerivedSheaves §E3.2 | yes | yes | |
| 4.1 | SchemeAndStackFoundations §2.13 | yes | yes | Zariski squares |
| 4.2 | AlgebraicVectorBundles §4.2 | yes | yes | |
| 4.3 | SchemeAndStackFoundations §4.14 | yes | yes | Grassmannians as Quot schemes |
| 4.3 (Check) | SchemeKTheoryOperations §6.9 | yes | yes | ℤ × Gr |
| 5.1 | EnhancedDerivedSheaves §E2.7 | yes | yes | truncations |
| 6.1 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentable_limit_right* |
| 6.1 | EnhancedDerivedSheaves §E3.2 | yes | yes | |
| 6.1 | EnhancedDerivedSheaves §E0.3 | yes | yes | functor quasicategories |
| 6.2 | EnhancedDerivedSheaves §E3.2 | yes | yes | *localization_mapEquiv* |
| 6.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *spectra* |
| 6.3 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *tensorInversion*, *tensorInversionUniversal*, telescope under the cyclic condition |
| 6.3 | EnhancedDerivedSheaves §E0.4 | yes | yes | stability |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | *IsCompactlyGenerated* |
| 6.4 | EnhancedDerivedSheaves §E3.3 | yes | yes | *exact_preservesColimits_iff_coproducts* |
| 6.4 | EnhancedDerivedSheaves §E5:abstract.4 | yes | yes | *stableMonoidal_homotopyCategory* |
| 6.5 | EnhancedDerivedSheaves §E0.2 | yes | yes | mapping spaces |
| 6.5 | EnhancedDerivedSheaves §E0.4 | yes | yes | *stable_fibre_cofibre*, *stable_suspension_loop*, *stable_exact_iff* |
| 6.5 | EnhancedDerivedSheaves §E0.8 | yes | yes | *IsPresentable* |
| 6.5 | EnhancedDerivedSheaves §E3.2 | yes | yes | *presentableCoreflector*: presentable, closed under small colimits |
| 7.3 | EnhancedDerivedSheaves §E3.2 | yes | yes | |
| 8.1 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | *commutativeAlgebras* |
| 8.1 | EnhancedDerivedSheaves §E5:abstract.4 | yes | yes | |
| 9.1 | SchemeKTheoryOperations §1.6 | yes | yes | resolution property |
| 9.1 | SchemeKTheoryOperations §2.1 | yes | yes | |
| 9.1 | SchemeKTheoryOperations §4.2 | yes | yes | excision |
| 9.1 | SchemeKTheoryOperations §4.4 | yes | yes | Nisnevich descent |
| 9.1 | SchemeKTheoryOperations §4.12 | yes | yes | |
| 9.1 | SchemeKTheoryOperations §5.2 | yes | yes | |
| 9.1 | SchemeKTheoryOperations §5.5 | yes | yes | |
| 9.1 | EnhancedDerivedSheaves §E0.5 | yes | yes | coherent nerve, Spaces |
| 9.2 | GeometryOfNumbersAndQuadraticArithmetic §6.4 | yes | yes | |
| 9.2 | GeometryOfNumbersAndQuadraticArithmetic §6.8a | yes | yes | |
| 9.2 | GeometryOfNumbersAndQuadraticArithmetic §6.10 | yes | yes | 6.10.1 the triangle GW^[r] → K → GW^[r+1], negative groups triangular Witt; 6.10.2 periodicity |
| 9.2 | SchemeKTheoryOperations §1.6, §3.4, §4.2, §5.2, §5.5 | yes | yes | five rows of one kind |
| 9.2 | HermitianKTheoryOfPoincareCategories §0.2 | yes | yes | |
| 9.2 | HermitianKTheoryOfPoincareCategories §0.5 | yes | yes | |
| 9.2 (Check) | QuadraticFormInvariants §4A | yes | yes | `TauCeti.WittGrothendieckRing` |
| 10.2 | SchemeKTheoryOperations §5.5 | yes | yes | |
| 10.3 | GeometryOfNumbersAndQuadraticArithmetic §6.10 | yes | yes | |
| 10.3 | QuadraticFormInvariants §4A | yes | yes | |
| 11.1 | MotivesAndAlgebraicCycles §4.6 | yes | yes | unbounded DM_eff, compact generation |
| 11.1 | MotivesAndAlgebraicCycles §4.9 | yes | yes | cancellation, perfect k |
| 11.1 | MotivesAndAlgebraicCycles §4.11 | yes | yes | cyclic condition over a perfect field |
| 11.1 | MotivesAndAlgebraicCycles §4.12 | yes | yes | M(𝔾_m) |
| 11.1 | MotivesAndAlgebraicCycles §4.21 | added here | yes | |
| 11.1 | GeneralizedCohomology §2.11 | yes | yes | |
| 11.1 | EnhancedDerivedSheaves §E3.2 | yes | yes | |
| 11.1 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | |
| 11.1 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | |
| 11.1 | EnhancedDerivedSheaves §E5:presentability.7 | added here | yes | *smashProduct_universal* |
| 11.1 | EnhancedDerivedSheaves §E5:abstract.3 | yes | yes | relative adjunctions |
| 11.2 | MotivesAndAlgebraicCycles §4.4 | yes | yes | |
| 11.2 | MotivesAndAlgebraicCycles §4.6 | yes | yes | hypercohomology |
| 11.2 | MotivesAndAlgebraicCycles §4.9 | yes | yes | |
| 11.2 | MotivesAndAlgebraicCycles §4.12 | yes | yes | M(ℙⁿ), perfect k |
| 11.2 | MotivesAndAlgebraicCycles §4.21 | added here | yes | change of coefficients |
| 11.2 (Check) | MotivesAndAlgebraicCycles §4.18 | yes | yes | CH^b(X) ⊗ R ≃ Hom(M(X), R(b)[2b]) |
| 11.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | |
| 12.2 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | |
| 12.3 | EnhancedDerivedSheaves §E3.2 | yes | yes | *presentableCoreflector* |
| MotivesAndAlgebraicCycles §4.21 | EnhancedDerivedSheaves §E1.3 | yes | yes | enhanced derived ∞-category |
| MotivesAndAlgebraicCycles §4.21 | EnhancedDerivedSheaves §E3.2 | yes | yes | |
| MotivesAndAlgebraicCycles §4.21 | EnhancedDerivedSheaves §E5:abstract.3 | yes | yes | |
| MotivesAndAlgebraicCycles §4.21 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | |

12.1 cites no other roadmap after the repair: its inputs are 6.3–6.5 and 7.1.

Previous review, finding by finding:

- R01 — repaired: the change to EnhancedDerivedSheaves no longer adds §E0.9 or §E5:presentability.8; 6.5 opens "They belong to StableInfinityCategories, Layers 1–2 … and Layer 11 …, and are stated here at that generality", and 6.4, 12.1–12.3 cite 6.5.
- C01 — repaired: 12.1 now reads "Over a perfect field, the heart is the category of homotopy modules, by Morel's theorem as Bac17 records it (§2, p. 6 …)"; Bac17 line 255 says so.
- C02 — repaired: 3.2 cites BH21 p. 13 for f_* only; 3.3 derives Ω_A from (ii) and drops MV99 Lemma 2.13; 12.3 (i) cites SO12 Lemma 5.6 for ∧ and derives the two suspensions.
- C03 — not repaired: deferred (D01).
- N01 — repaired: MotivesAndAlgebraicCycles' supplier paragraph, Layer 4 Dependencies and References now name what §4.21 uses; the EnhancedDerivedSheaves part lapsed with §E0.9.
- Question on 7.2 (ii) — open; asked again above with what was found.

Overlap check: read BordismFormalGroups, EnhancedDerivedSheaves and MotivesAndAlgebraicCyclesPartII on main, the open QuasicoherentSheavesOnPrestacks (#2450) and BordismFormalGroups revisions, and StableInfinityCategories (#2270). Shared objects and owners: the Lazard ring, p-typical laws and invariant ideals, BordismFormalGroups, cited (2.1 states only the Araki form of the height ideals, which neither it nor the pinned Tau Ceti has); presentable ∞-categories, EnhancedDerivedSheaves, cited; the triangulated homotopy category, triangulated exact functors and generated t-structures, StableInfinityCategories (#2270, §§1.7, 2.3, 11.1), stated here in 6.5 as belonging there because that roadmap is not on main; DM_et, MotivesAndAlgebraicCyclesPartII §10.1, a different object not used here; the regular-base H•(S) and ℤ × Gr, SchemeKTheoryOperations §6.9, cited as the narrower owner. A search of main and of every open head for SH(S), MGL, oriented cohomology theories, slices, very effective spectra and A¹-connectedness finds no other owner.

Source independence: 12 passages compared with 11 sources (the axioms of 0.1 with Vis19 Definition 2.1 and Lev02 §1; the four steps of 1.1 with Lev02 §3; 2.2 with Vis24 §3.2; 4.2 with MV99 Proposition 2.17; 6.5's definition of distinguished triangles with HA Definition 1.1.2.11; 8.2 with PPR08 Definition 1.2.1 and NSO09 §6.2; 10.3 with PW18 §7; 12.1 with Hoy15 §2.1 and Bac17 §2; 12.3 with SO12 Definition 5.5; the docstring of `Suggested.lean` with Vis24 §3.2), none shared beyond formulas, axiom labels and runs of at most 10 words; largest share Lev02, 23 of 206 locators; contents compared with Lev02 (§§1–6): Layers 0–1 take its §§1–3 and 5 in the order the definitions force (theory, formal group law, cobordism, free theories) and add 0.3–0.5 from other sources, and no layer matches a section one to one: independent.

Research link: RSO24 (Röndigs–Spitzweck–Østvær, 2024) computes the second motivic stable stems through kq, slices and Λ-localisation (Layers 7, 12); Vis24 (Vishik, 2024) uses P(m), K(p, m) and numerical quotients (Layers 0–2); DV25 (Du–Vishik, 2025) uses SH(k) and MGL; Fas25 and LS25 use A¹-homotopy sheaves (Layer 5). README Downstream consumers; RSO24 §1 and Vis24 §§1–3 read.

## Not verifiable

- LM07, Definition 1.1.2 and Chapter 2: recorded as uncertified and cited by locator only; Lev02 §§1 and 3 and Vis19 Definition 2.1, cited beside it at the same places, were read.
- 7.2 (ii), exactness of the equality with DI13's η for the identifications of 4.1: 4.1 does not fix the order of the cones (the Question above).

## Source issues

- none

## For the human reviewers

- 6.5 states results that StableInfinityCategories in the open #2270 states too (its §§1.7, 2.3 and 11.1), on `SSet.HomotopyCategory` here and `SSet.hoFunctor.obj` there. Whichever merges second should replace its statement by a citation; which carrier stands is a project decision.
- The axioms (D1)–(EH) of 0.1 keep the labels and the order of Levine–Morel's and Vishik's definition (Vis19 Definition 2.1, p. 5); the sentences are the README's own. Whether a labelled axiom list of this kind needs anything further is yours to decide.
- LM07 (Levine–Morel, Springer 2007), cited twice by locator, was not read: no legal copy is recorded.

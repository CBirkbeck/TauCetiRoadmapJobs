# Review of PolynomialsInWittCoordinatesPartII (pull request #7273 at ed11d4f)
**Verdict:** accepted

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published, personal and fit tests for AAC26, the unrefereed alpoge-anon-claude repository, read at 91ea0fd: 10.2, 11.2 and 11.4 are in `FactorialCondition.lean`; R(dep), D_I, V_y and J_c are in `DepRestrictSupport.lean` and `IdealDep.lean`. 10.3 and the every-field forms are README corollaries (twist, base change). Field: commutative algebra. No author matches.

**Summary.** Accepted, with no findings. The 15 sampled sections hold against the AAC26 files at their locators. The five headline theorems in `Suggested.lean` say what the README says and elaborate with `sorry` as the only warning. Every Check and worked example I recomputed is correct, including the determinant of 6.2, the ideals J_1(X_1²) and J_2(X_1³), and the zero-estimate example. There are two small corrections and no format notes: the README says both that it owns Layers 1 and 2 and that they belong in the planned PolynomialsInWittCoordinates, and the description's Dependencies paragraph names neither supplier. One licence question is left for the human reviewers.

## C01 — The README gives Layers 1 and 2 two homes: it says they belong in PolynomialsInWittCoordinates, and also that this roadmap owns them

The plan already written for PolynomialsInWittCoordinates states the same sections 1.1–2.6 under the same headings, and it comes earlier in the merge order. Whoever files that roadmap will read here that the layers belong there, and will state them a second time. Then two roadmaps own 1.1–2.6. The opening sentence of Layer 1 (line 46) says the layer "belongs in PolynomialsInWittCoordinates Layer 1, whose section numbers it keeps, and is stated here for Layers 6 to 11"; line 205 says the same of Layer 2. In Scope and ownership, line 881 says Layers 1 and 2 "belong in PolynomialsInWittCoordinates Layers 1 and 2", and so do 6.1 and 11.3. But line 873 lists "the Witt-coordinate calculus of Layers 1 and 2" among what this roadmap owns.

PolynomialsInWittCoordinates is neither on main nor in an open pull request, so nothing could cite it now, and this roadmap is the right owner. The smallest repair is to say so in the three places. For example, line 881 could read "Layers 1 and 2, with 6.1 and 11.3, are owned here. They are numbered as in PolynomialsInWittCoordinates, the roadmap planned under that name, which cites them from here." Lines 46 and 205 would then read "numbered as in PolynomialsInWittCoordinates Layer 1 (resp. 2), which cites it from here."

## C02 — The description's Dependencies paragraph names no supplier, and its last sentence is contradicted by the README

The paragraph that begins "Dependencies (the roadmaps the README cites by name and section, …)" lists no roadmap. The README cites two suppliers on main: IntegralClosureOfIdealsAndReductionsPartII §8.3 (in 8.2 and 8.9) and IntegralClosureOfIdealsAndReductions (Conventions, in 8.9). The paragraph closes with "everything else named in the README is a consumer, not a prerequisite". But the README also names PolynomialsInWittCoordinates (lines 11, 15, 46, 205, 881), which is the planned first part and neither a consumer nor a prerequisite. Text that would be right: "Suppliers: IntegralClosureOfIdealsAndReductionsPartII §8.3 and IntegralClosureOfIdealsAndReductions (Conventions), both on main. PolynomialsInWittCoordinates, the planned first part, is neither supplier nor consumer; the roadmaps under Downstream consumers are planned consumers."

In the same description, the summary block opens "Over a field of characteristic p, it develops the calculus…". Layers 1 and 2 are stated over every commutative ring (Conventions, line 28). "Over a commutative ring, and in its main theorems over a field of characteristic p, …" would match the head.

## Verified sound

Source independence: 26 passages compared with 1 source (AAC26, 21 files of the repository at commit 91ea0fd; the source is Lean code without prose), none shared. Largest share: AAC26, 45 of 45 locators. Contents compared with AAC26's statement files `ArithmeticCondition.lean` and `FactorialConditionMonicCondition.lean`: independent. Layer 8 roughly follows the order of `ArithmeticCondition.lean`, but the order the needs lines force is 8.4 after 8.3, 8.5 after 8.4, 8.7 after 8.1–8.3, 8.8 after 8.4, 8.5 and 8.7, and 8.9 after 8.1. Layers 6, 7, 9, 10 and 11 regroup items drawn from several source files.

Research link: the headline targets are the polynomial-method inputs of the Alpöge–Anonymous–Claude development's effective abc, Roth–Ridout and subspace applications (AAC26, 2026): the elimination into ideals of derivatives and the zero estimate. `FactorialCondition.lean` feeds `ExplicitBoundsAssembly`, for example `HradNotLt.lean` in namespace `RationalAbc`. This rests on the README's Downstream consumers and the AAC26 files read.

Overlap check: the three closest-roadmap lists contain only ArithmeticInterpolationDeterminants (main, 0.09). I read its scope, and also GroebnerGeometry §1.7, CharacterSumsOverFiniteFields §4.1, DiophantineApproximationAndTranscendence §1.2, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.4 and IntegralClosureOfIdealsAndReductions with its Part II. They share no object with this roadmap. The root count with multiplicity in 11.1 is Mathlib's (`Polynomial.card_roots'`, `Polynomial.count_roots`), and Hermite jets belong to ArithmeticInterpolationDeterminants, which 11.1 does not restate. Searching the open pull requests (`roadmaps grep` for Witt coordinates, ideals of derivatives, the weight-one embedding, the zero estimate on integer boxes, weighted-monic systems and Witt structure polynomials) found no other owner. The plan of PolynomialsInWittCoordinates, accepted on the board and not filed, states the same 1.1–2.6. This roadmap is the owner: that plan is neither on main nor open, so no citation of it can resolve (C01). `Suggested.lean` reuses no fully qualified name of a readable roadmap.

| statement | instances tried | values computed (README / mine) | result | change |
|---|---|---|---|---|
| 1.1 (a) weighted homogeneity of structure polynomials | Ψ = X_0X_1, p = 2, n = 1; Ψ = 1; S_1 | m_1 = a_1b_0² + a_0²b_1 + 2a_1b_1, each weight 4 = 2·2; Ψ = 1 gives (1, 0, …); S_1 degrees 1, 2, weight 2 | holds | none |
| 1.2 weights, digit degrees | depth 2, p = 3, X_0²X_1; infinite ι, depth 1 | d = 2 + 3 = 5, w_1 = 2/3 + 1 = 5/3 = d/p; infinitely many X_(l,0) of weight 1 | holds | none |
| 1.9 (g) products, ideals, congruent points | ω = −1 depth 1; depth 2, p = 3; ℚ, p = 2; 𝔽₂ ⟨5⟩ | V_⟨0⟩(−1, −1/2) = K; span{1, X_0} (−1/3 > −1/2); τ_⟨2⟩X = X + 2; ⟨4⟩ truncates to (0, 0) | holds | none |
| 2.2 (b) p-th powers | 𝔽₂, 𝔽₃ depth 2; ℚ, p = 2 | ∇_0²X_1 = 1, ∇_0²X_0 = 0; ∇_0³X_1 = −2 = 1; over ℚ ∇_0²(X_0²) = 2, ∇_0²X_0 = 0: no derivation; −(p−1)! ≡ 1 | holds | none |
| 2.3 (c) kernel of ∇_(l,0) | ℤ depth 2, X_0^p + pX_1; 𝔽₂ depth 2 | ∇_0 kills the ghost polynomial, X_1 exponent 1 (p·1 ≠ 0); 𝔽₂ kernel = 𝔽₂[X_0², X_1²] | holds | none |
| 2.5 (e) weight-one embedding | depth 2, p = 2, y = 2; a depth-0 variable | Φ(x) = X_0², weight 2·(1/2) = 1; value 4 ≠ 2 over ℤ, 0 = 0 over 𝔽₂; Φ(x_l) = 0 | holds | none |
| 6.2 top coordinate (route of 6.4) | Q = X_1; 𝔽₃, Q = X_1²; Q = X_1^p | det = X_0^(p−1), weight 1 − 1/p; det = −2X_0⁶ = X_0⁶, weight 2 = 6 − 4; X_1^p: ∇_0Q = 0, det 0 | holds | none |
| 6.4 qualitative elimination (headline) | Λ(1,3), Λ(2,2); Q = X_1³, s = 1; 𝔽₃, Q = X_1²; s = 0; N = 0 | 12, 42 (`decide`); X_1, X_0^(3p−3) ∈ J_2 so Φ(x³) ∈ J_2; J_1(X_1²) = (X_1, X_0³); Λ(s,0) = 0, h = 1 | holds | none |
| 7.7 (f) irreducibles, ∇_(l,0) | 𝔽_p(u), X^p − u; 𝔽₂ X_1 depth 2; ι empty | X^p − u irreducible and killed by ∂, so perfect is needed; ∇_0X_1 = X_0 ≠ 0; field: no irreducibles | holds | none |
| 7.8 (g) extracting a form | R(1,2), X_0^(p+1); R(2,2), p odd, X^(p+1)Y^(p−1) + X^(p−1)Y^(p+1) | (p+1)X_0^p = Φ(x), δ = 1; binom(p+1, 2) ≡ 0 so D_IG = X^p, w_1(I) = 1 ≤ 2 | holds | none |
| 7.9 (h) descent | L = K; 𝔽_p ⊆ 𝔽_(p²), Q = X_1(X_1 − X_2) | λ = id gives h′ = h; λ(αh) = λ(α)h; λ(Φ h) = Φ(λ h), applied monomial by monomial | holds | none |
| 8.4 (c) division | ℤ, Z² + 3Z + 1, F = Z³; u = (1,2), a = (2,1); G_1 = Z_1 − Z_2 | Z³ ≡ 8Z + 3; Z_2² ≡ Z_1; G_1 − Z_1 has weight 1 = g: not weighted-monic, no constant remainder | holds | none |
| 8.6 (e) resultant step | F = X_y − X_v, G = X_y; F = X_y², G = X_y; y ∉ S | X_v = G − F; (X_y², X_y) = (X_y) meets K[S ∖ y] in 0; y ∉ S: F itself | holds | none |
| 8.9 (h) few generators | σ = ∅; J = (X², XY, Y²) | g_0 ∈ {0, 1}, s = 0; (X², Y²)J = (X⁴, X³Y, X²Y², XY³, Y⁴) = J², s = 1 | holds | none |
| 10.1 (a) radical with weights | J = (X), P = X², ρ = 2, c = 1; inequality on i | G = X, weight 1 ≤ 3; the gap in ρi's bound is ℓ − ρ − s + #σ + 1 > 0 | holds | none |
| 10.2 (b) explicit, one depth (headline) | κ(1,1,1); m = 0; r = 0; N = 0; R(1,2), X_1 and X_0^p | κ = 8 (`decide`); (r+2)N; 2N; constant Q with h = 1; D_(ε_1)X_1 = 1 ∈ J_4; Φ(x) = X_0^p | holds | none |
| 10.3 (c) mixed depths (headline) | dep ≡ m+1; dep ≡ 1; ι empty | tw = id; h = Q in the x_l, δ = γ ≤ κ; constant Q, h = 1; tw∘Φ_dep = Φ_(m+1) | holds | none |
| 11.2 (b) zero estimate (headline) | d = 0 or n = 0; M = 0; n = d = 1; X_0^p − X_0 in R(1,2) | constants vanish (θ > 0); B = 2M+1, (B+1)(⌊θ⌋+1) > Mθ; τ_⟨i⟩Q = Q needs θ < 1/p, so B > p | holds | none |
| 11.4 (c) general form (headline) | e₀ = 0; T = ∅; d = n = 1, Ξ = y², R = (X − 4)² | V(θ′+θ) ⊆ V(θ′); both sides trivial; ψR = (X² − 4)², order 2 at ω = 2 | holds | none |
| Ownership of 1.1–2.6, 6.1, 11.3 (C01) | the README's own sentences; the board plan of PolynomialsInWittCoordinates | lines 46, 205, 881 say "belong in" it, line 873 says owned here; that plan has headings 1.1–2.6 | text unclear | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.2 | IntegralClosureOfIdealsAndReductionsPartII §8.3 | yes, main 7bd4391 | yes: graded Noether normalization, degree-one parameters over an infinite field | applied over L to G, generated in degree one |
| 8.2 (Check) | IntegralClosureOfIdealsAndReductionsPartII §8.3, Checks | yes | yes: the 𝔽₂[X, Y]/(XY(X+Y)) Check | — |
| 8.9 | IntegralClosureOfIdealsAndReductionsPartII §8.3 | yes | yes | applied over K to K[tU] |
| 8.9 | IntegralClosureOfIdealsAndReductions (Conventions) | yes | yes: J a reduction of I when I^(n+1) = J·I^n | — |
| Layer 8 Dependencies | IntegralClosureOfIdealsAndReductionsPartII §8.3 | yes | yes | — |

- Downstream use: 10.2 with r = 2 (EffectiveAbcInequalities, README Downstream consumers), 7 clauses: field of characteristic p → Mathlib `Field`, `CharP`; κ → `explicitEliminationBound`; R(2, m+1) → §1.2 `Coord`, Mathlib `MvPolynomial`; homogeneous of weight γ ≤ N → §1.2 `coordWeight`; nonzero form of degree δ → Mathlib `MvPolynomial.IsHomogeneous`; Φ → §2.5 `weightOneEmbedding`; J_(4m+3)(Q) → §2.4 `derivativeIdeal`, through §1.4 `coeffOp` and §1.3 `wittComul`.
- Downstream use: 11.4 (RankDimensionComparisonAndPrimeVanishingPartIII), 8 clauses: dep ≤ n → hypothesis; Ξ_l ∈ ℤ[y] of degree ≤ e₀ → Mathlib `MvPolynomial.totalDegree`; ⟨Ξ(ω)⟩ → Conventions, `Int.cast` into `WittVector`; 1_T → `Set.indicator`; V_y(ω, θ) → §1.4 `vanishingSubspace`, `wittTranslate`; weight ≤ N → `coordWeight`; B → `zeroEstimateBound`; box → hypothesis on ω. A probe specialising 11.2 to n = 1 elaborates against the file.
- Downstream use: 6.4 with s = 2(n − 1) (EffectiveRothRidoutAndSubspaceTheorems), 6 clauses: Λ → `qualitativeEliminationBound`; dep ≥ 1 and Σ(dep − 1) ≤ s → hypotheses; weight → `coordWeight`; form → `IsHomogeneous`; Φ → `weightOneEmbedding`; J_(2s) → `derivativeIdeal`; the size bound Λ(2(n−1), N) < (N+1)^(2^(2(n−1))) → the fifth Check of 6.4.
- Source locators checked against the text: the 15 sampled sections in 21 AAC26 files at 91ea0fd, among them `FactorialCondition.lean` (AAC26 lines 24–43: 10.2 over every field of characteristic p; 11.2, 11.4 over algebraically closed fields), `FactorialConditionMonicCondition.lean` (7.2–7.8, 9.1–9.3, 11.1), `ArithmeticCondition.lean` (8.1–8.9, 10.1), `DepRestrictSupport.lean`, `IdealDep.lean` (6.2), `AH/Submodule.lean` (2.2) and `HradNotLt.lean` (2.5). Every generalisation the README calls its own is marked so.
- Library declarations opened at the pins: 27 Tau Ceti names, for example `TauCeti.exists_linear_normalization_of_finite` (TauCeti/RingTheory/NoetherNormalization.lean), `TauCeti.exists_le_weight_of_mem_vanishingIdeal_pow` (CombinatorialNullstellensatz.lean), `TauCeti.Bialgebra.leftInvariantDerivation_apply` and `Ideal.derivativeIdeal` (TauCeti/RingTheory/Derivation/DerivationIdeal.lean); 40 Mathlib names, all present, for example `MvPolynomial.funext` (over an infinite domain) and `WittVector.verschiebung_frobenius` (`CharP`).
- Cross-roadmap citations resolved: 2 supplier sections on main (table above) and 5 comparison pointers. The one lead from the citation tool is the prose mention of PolynomialsInWittCoordinates at line 46, which is not a supplier citation (C01).
- Automatic checks: all passed. Dependency check: "depcheck: 49 roadmaps, 171 edges, 0 problem(s)", with no UPWARD or CYCLE line. Section check: "sections: 0 finding(s) against d7b5e2d03116". No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives 5 warnings, all `sorry`. A probe file with `#check @` of the five theorems matches the README statements. `decide` confirms Λ(1,3) = 12, Λ(2,2) = 42, κ(1,1,1) = 8, B(1,2,1) = 25 and B(1,0,5) = 1. One-tactic probes (`simp` on 6.4, `simp_all` on 11.2) fail, so there is no padding.
- Signatures: `wittPoint` lacks `[Fact p.Prime]`, which its body (`WittVector.mk`) does not need. No hypothesis is lost elsewhere.

## Not verifiable

- `DerivativeIdealElimination/GrpOver.lean` (cited in 2.4, 2.5, 2.6, 6.1, 6.3, 6.4, 7.10): the sources service could not read the file at commit 91ea0fd ("unrecognised file, not a document"). The value formula of 2.5 is verified in `HradNotLt.lean`. The steps 6.2 and 6.3 of 6.4 are verified in `IdealDep.lean` (`depDistinct`) and `DerivativeIdealElimination/PderivEqZero.lean` (`pderivEqZero_8`). The existence statement the README attributes to `GrpOver.lean` itself was not read.

## Source issues

- none

## For the human reviewers

- Licence: several `Suggested.lean` definitions follow AAC26's Lean code closely under new names. `coordWeight`, `wittPoint`, `wittComul`, `coeffOp`, `wittTranslate` and `vanishingSubspace` mirror `asIdealEqP`, `aevalIdentity`, `isRelPrimeBind`, `D`, `algebraicIndependentEqZero` and `submoduleDep_4` in `WittCoordinatePolynomials/DepRestrictSupport.lean`. `derivativeIdeal` mirrors `idealDep` in `IdealDep.lean`. The bounds, and the statements of 11.2 and 11.4 with their binder names, mirror `FactorialCondition.lean`. All are in AndrewVSutherland/alpoge-anon-claude, which is Apache-2.0 per the manifest's note.

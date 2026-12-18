<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37686#issuecomment-7825170373 -->
Review (claude) of da06320

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: mathematics (measured submodule systems). Headline targets 1 and 4 and the one-system action theorem are carried by AAC26 (GitHub Lean development, unrefereed; files read), which the maintainers' decision 1 covers. Headline targets 2 and 3 (comparison of two closed systems, morphisms between them, uniqueness up to unique isomorphism) are the roadmap's own generalisations, in neither AAC26 nor any refereed source; no refereed source found, none cited.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 17 statements compared with 1 source (AAC26, 16 files of Lean code without prose or docstrings), none shared, and no identifier of it is used; largest share AAC26, 17 of 17 source lines; contents compared with AAC26's folders: independent (Layers 1–7 draw on its folders in mixed order).

**Research link:** the targets are prerequisites of the arithmetic Gaussian geometries of the Alpöge–Anonymous–Claude Lean proofs (2026, project 11-abc-roth-subspace-class-groups), whose files state the log-index identity, the dense-generation action theorem and the scalar condition at a prime; rests on the README's source lines and the files read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the comparison of two closed systems and the uniqueness theorems are this roadmap's own generalisations, stated in neither the Lean source nor refereed literature. The design is accepted: all eight remarks of the first round (two findings, four small corrections, two format notes) are repaired, the repaired passages were recomputed and hold, and no new finding was found in them or in the rest of the text. There are one small correction and one format note, neither blocking. The dependency check prints one CYCLE line, which I read as a false positive caused by a sentence of prose in another roadmap (details under "Verified sound").

## C01 — The Summary's third and fourth headlines speak of closed realisations "for a predicate Q" without the hypothesis Q(zero) that Layer 6 and 7.2 assume throughout

Layer 6 opens with "Q is a predicate on paths with Q(zero)", 7.2 repeats it, and the routes use it: the base tag of the tag datum in 6.2 is (zero, 0), which is a tag only when Q(zero), and this tag supplies the index a₀ of condition (c2) when 5.2 is applied in 6.3; the scalar law of 7.2(a) is EntropyProfilesAndGaussianModelsPartII 6.5(b), which is stated "with Q(zero)". The Summary's sentences ("two closed realisations of a column functional f for a predicate Q", "every closed realisation of a column functional with the prime law at ℓ") drop the clause. I found no instance on which the sentences fail without it (in the ℚ system with Q = {x}, x ≠ zero, a second realisation with the same values is carried to the first by a scaling that also carries the unit lattices), so this is a matter of the Summary stating the hypotheses its sections have, not a false statement.

Smallest change: in the third headline, "for a predicate Q that holds at zero"; the fourth headline then inherits it with "of such a column functional", or repeats the clause.

## N01 — Some Checks cite supplier sections that the needs line of their section does not list

The Check of 5.1 on the integral functional rests on EntropyProfilesAndGaussianModelsPartII 6.3 (the Dependencies paragraph of Layer 5 says so, the needs line of 5.1 does not); the Checks of 7.1 cite LatticeSystemsWithRealScalingAndPlaces 6.1(b) and 7.2; the Check of 6.4 cites EntropyProfilesAndGaussianModels 8.5; the Check of 6.2 cites RealisationOfMatrixRankFunctionals 9.1. Adding each to its needs line as "used by the Checks only" would let an implementer see that no statement depends on them.

## Repairs of the first round

All eight are repaired; none is partly repaired.

- **F01 (P2), route of 6.1 — repaired.** The bullet "The pair bound" now reads "raise for f, f ≤ J and pair give f(P) = β + f(T(x, zero, −φ − β)) ≤ β + J(T(x, zero, −φ − β)) = β + E max(‖x‖Z, −φ − β)". raise is applied to f, which has CA(Q, f); pair is applied to J at a test system T only. On the instance of the first round (Q = {zero}, J = f + 100 off the test systems, β = 1, φ = 0): f(P) = 1 + f(T(zero, zero, −1)) = 1 + ind(o + shift_(−1)(o)) = 1, and the bound is 1 + max(0, −1) = 1.
- **F02 (P2), Summary — repaired.** "So are two closed realisations of a column functional f for a predicate Q, by a unique isomorphism matching the realising maps at the paths that satisfy Q." This is 6.3 ("whenever Q(x)").
- **C01, Summary, comparison — repaired.** "for every index a and real t one index carries scale_t(V(a)) and scale′_t(V′(a)), and … for every right-invertible matrix v and every labelling α". These are (c3) and (c1) of 4.1.
- **C02, converse of 4.2 — repaired.** The statement now reads "there are an index set, a family on it that generates the lattices of C densely and maps ψ_g satisfying (a1) and (c1)–(c3) whose homomorphism is g ↦ Φ_g", and the route has the new bullet *Enlargement* (the family V⁺ on A⁺ = (A ⊔ {∗}) × ℝ). Recomputed below.
- **C03, source line of 4.1 — repaired.** "TFR/Isomorphic.lean, which compares two families in one complete system over a commutative ring and extends by completeness; SRI/DirectSumSubmodules3.lean, over ℤ". The file's variable line has a commutative ring R (AAC26 line 20 of TFR/Isomorphic.lean); the joint base and scale indices are fields of a structure over a closed system in SRI/DirectSumSubmodules3.lean (AAC26 lines 69–74 of that file).
- **C04, first Check of 7.2 — repaired.** "With labels zero, zero, shifts 0, 0 and t = 1, U[P] = o has log index 0, while U[P′] = o + ℓ·scale_(−1)(o) = shift_1(o) has log index 1."
- **N01, dependency lines — repaired.** The needs line of 5.2 and the Dependencies of Layer 5 list EntropyProfilesAndGaussianModelsPartII 6.3; the Dependencies of Layer 6 list EntropyProfilesAndGaussianModels 8.1, 8.3 for 6.2 and LatticeSystemsWithRealScalingAndPlaces 8.2 for 6.4.
- **N02, wording of 3.1(a) — repaired.** "maps 0 to 0 … and maps every scale_t(o^ι) to scale′_t(o′^ι)".

The two repaired patterns were looked for in the rest of the text. *An axiom applied to the wrong functional:* the Checks of 6.1 and 6.2 that put f = J now assume CA(Q, J) as well as pair; 7.2(c) uses J only through pair and Δ_ℓ ≤ J, and takes CA and (prime) for Δ_ℓ from PD. *A statement about partial objects without "on Q":* 6.3, 6.4 and 7.2(c) each say "whenever Q(x)" or "on Q"; what is left of this pattern is C01 above.

## Verified sound

**Method.** This is a design: there is no Lean file, and this lane does not elaborate, so nothing was elaborated. The passages the repairs changed (Summary, 3.1(a), 3.2 route, 4.1 source line, 4.2, 5.2, 6.1, 6.2 Check, 7.2 Check, Dependencies of Layers 4–6) were recomputed in full; the sampled targets (all of 1.1–7.2 except 2.2 and 3.2, which I recomputed as well) were checked again against the suppliers as they are now and against the cached files of AAC26. The five suppliers were read at their open heads; none is on main yet.

**Dependency check** (output):

    CYCLE: RealisationOfMatrixRankFunctionalsPartII consumes EntropyProfilesAndGaussianModelsPartII (#501) and is consumed by EntropyProfilesAndGaussianModelsPartII (#501), which comes first: a supplier after a consumer, a cycle through RealisationOfMatrixRankFunctionalsPartII
    depcheck: 40 roadmaps, 1 problem(s)

I believe this line is a false positive. EntropyProfilesAndGaussianModelsPartII, at its open head, names this roadmap in three places and consumes nothing from it: the opening of its Layer 6 ("This layer belongs with RealisationOfMatrixRankFunctionalsPartII, a planned second part … The statements that 7.2 needs are stated here, and use nothing else in this roadmap except the base"), and two bullets of its Scope ("*Layer 6* belongs with … They are stated here in a layer of their own, which uses only the base and the suppliers", and "the action of 𝒢 on the closed system of a closed realisation, and the scalar condition at a prime, planned for RealisationOfMatrixRankFunctionalsPartII"). No needs line of it cites this roadmap, and its supplier contracts have no subsection for it. The edge in the other direction is real and downward: this design cites 6.3–6.5 there. Every supplier of this design is earlier in the merge order (ContinuousRankLatticesAndFiltrations, LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals, EntropyProfilesAndGaussianModels, EntropyProfilesAndGaussianModelsPartII). There is no UPWARD line, no gap, no "must provide" and no supplier addition. Nothing in this package can remove the line; the sentence that causes it is in the other roadmap.

**Adversarial table** (repaired passages, sampled targets, headlines).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 6.1 pair bound (repaired) | Q = {zero}, x = zero, β = 1, φ = 0, J = f + 100 off test systems; identity E max(dZ, −ϑ) = G(d, ϑ) | f(P) = 1 + f(T(zero, zero, −1)) = 1 + 0; J(T) = −1 + G(0, −1) = −1 + 1 = 0; bound 1 + G(0, 1) = 1; G(d, −ϑ) − G(d, ϑ) = E(dZ + ϑ) = ϑ, so E max(dZ, −ϑ) = −ϑ + G(d, −ϑ) = G(d, ϑ) | holds, with equality | none |
| 6.1 matrix step | M = p·(s ⊕ P)·q | column a′ of p(s ⊕ P) = e_0 + e_j = column a′ of M; column a − column c = (e_0 + e_j) − e_j = e_0; columns a and c carry (x_c, β_c) | holds | none |
| 6.1 lower bound | mono with "s" = s^φ, "s′" = s, q the inclusion | s.v = s^φ.v·q, equal labels and shifts, so f(s) ≤ f(s^φ) | holds | none |
| 6.2 Check, tag datum of J (repaired) | J with CA(Q, J) and pair, tag (zero, β) | raise: J(Id((zero), (β))^φ) = β + ϑ + G(0, ϑ) at ϑ = −φ − β, = β + max(−φ − β, 0) = max(β, −φ); + φ = max(β + φ, 0) = ∫ of 1 over (−β, φ] | holds | none |
| 6.2(a), (b) | monotonicity; (5); the limit | β ≤ β′ gives scale_(−β)(S) ⊆ scale_(−β′)(S); trunc_φ(v[V∘l]) = U[s(v, l)^φ] since Σ_j e_j·scale_φ(o) = scale_φ(o^ρ); rel(U[s], B) ≤ ind(U[s^n]) − ind(B) → 0 | holds | none |
| 4.2 converse with enlargement (repaired) | Γ arbitrary; index ((∗, 0), 1); a = ((c, s), h) | V′(ψ_g(b, h)) = Φ_(gh)(V⁺(b)) = Φ_g(V′(b, h)); (c2): Φ_1(o) = o and Φ_g(o) = o; (c3): Φ_h(scale_(s+t) V(c)) = scale_t(Φ_h(scale_s V(c))), same index for V′ and V′∘ψ_g; (c1): ind(v[Φ_g∘V′∘α]) = ind(Φ_g(v[V′∘α])); V′(b, 1) = V⁺(b) ⊇ V | holds | none |
| 4.2 direct part | V∘ψ_g generates densely; group law | V(a) = V(ψ_g(ψ_(g⁻¹)(a))) by (a1); Φ_g∘Φ_h and Φ_(gh) both send V(a) to V(ψ_(gh)(a)) | holds | none |
| Summary, comparison (repaired) | ℚ and 𝔽_2 systems, V(c) = shift_c(o) | joint index c − t; (1 2) with labels (0, 1): ind 1 against 0 | matches 4.1 | none |
| Summary, uniqueness (repaired) | U, U′ differing at a path off Q = {zero} | matching on Q asks Φ(o) = o′ only; Q(zero) not stated | true as worded under Layer 6's standing hypothesis | C01 |
| 1.1 additivity | route with B ⊆ A, C′ ⊆ C; field system; ι = ∅ | (iv) for the κ-projection with D = C′: rel(C, C′) = rel(A ⊕ C, W^ι ⊕ C′), then (ii) gives rel(A ⊕ C, A ⊕ C′); rel(K², 0) = 2 = 1 + 1; 0·∞ = 0 on both sides | holds | none |
| 1.2 continuity, closed inclusion | ℚ system, A_n = shift_(1/n)(o); rel ≡ 0; rel(A, B) = ∞ | δ(A_n, o) = 1/n, rel(A_n, scale_1 o) = 1 + 1/n → 1; with rel ≡ 0, 0 → W; ∞ ≤ rel(A_n, B_n) + finite forces ∞ | holds; strictness needed in (b) | none |
| 2.1 log index of a word | g ∩ 1⁻¹g′ in the ℚ system; 2·g in the 𝔽_2 system; the split sequence | a + b − max(a, b) = min(a, b); 2·o = 0 and rel(o, 0) = ∞; projection of Y = [k; p]X is kX, j⁻¹Y = p(X ∩ ker k) | holds | none |
| 2.2 rigidity | rows m + card ι and m; rescaled system; c < 0 | b·(m + card ι) − b·m = b·card ι; c·(s/c)·card ι = s·card ι in (L6); rel′ ≥ 0 ≥ c·rel forces both 0 | holds | none |
| 3.1 morphisms | scale_t, t ≠ 0; ℚ and 𝔽_2 systems | ind(scale_t o) = −t ≠ 0; o′ = Φ(2·o) = 2·o′ = 0; (c) would give the 𝔽_2 system the trivial condition, but 2·o = 0 | holds | none |
| 3.2 extension | truncations; images under any t | S_n = S_(n+1) + scale_n(o^ι) since scale_(n+1)(o) ⊆ scale_n(o); trunc_n(tS) = t·trunc_n(S) + scale_n(o^κ), and tA + B = [t 1](A ⊕ B) | holds | none |
| 4.1 comparison | (c1) on ℚ / 𝔽_2; ℚ² system | adapted ℤ-bases make every lattice a GL_n(ℤ)-image of a sum of shifts of o; ind 1 against 0 for (1 2); in ℚ² the values are W ⊗ ℚ² levelwise, at distance ≥ 1/2 from a lattice with a line on (0, 1] | holds; (c1) and dense generation both needed | none |
| 5.1 closed realisations | integral functional; T = {o}; κ = ∅ | ind(trunc_0 shift_x o) = max(x, 0) = r_0((1), (x)); o = scale_(−ϑ)(o) forces ϑ = 0; ind(scale_φ o^ρ) = −card(ρ)·φ gives r = 0 | holds | N01 |
| 5.2 uniqueness | (c2), (c3), (c1) | trunc_0(U(o)) = o; scale_t(trunc_φ U(x)) = U(sh_(−t)x) + scale_(φ+t)(o), one index (sh_(−t)x, φ + t) for both; v[V∘α] = [v v][U∘(l ⊔ (o_(φ_i)))] | holds | none |
| 5.3 symmetries | ψ(x) = x + 1 on the integral functional; (c2) for V∘ψ_g | max(0, x + 1) ≠ max(0, x) for x > −1; trunc_0(U(ψ_g(o))) = U(o) + o = o | holds | none |
| 6.3 uniqueness | Q = {zero}, ℚ system | condition reads Φ(o) = o′; every automorphism is then the identity | holds | C01 |
| 6.4 renaming group | Q = "filtration on {0}", swap of 0 and 1 | g·F(π_({0})) = F(π_({1})) is off Q; 0 is not a lattice since ind(0) ≤ −φ for every φ | holds; stability of Q needed | none |
| 7.1 one prime | q prime to ℓ; 𝔽_p system, ℓ ≠ p; ℓ = 2, q = 12 | rel(S, qS + scale_φ o) ≤ rel(scale_(kt) S, scale_φ o) = rel(S, scale_(φ−kt) o) ≤ rel(trunc_0 S, scale_(−(kt−φ)) o) → 0 by (C7); ℓ·S = S = scale_0(S) but p·o = 0; rel(o², diag(2, 6)o²) = 1 + 1 = v_2(12) | holds; t > 0 needed | none |
| 7.2 prime law | (b) from the law; Check with shifts 0, 0 | P′ is P with column 2 times ℓ and shift + 1, first column (1) keeps it admissible; U[P] = o, U[P′] = o + ℓ·shift_1(o) = shift_1(o) in the ℚ system | holds | none |

**Supplier citations** (each opened at the supplier's open head).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ContinuousRankLatticesAndFiltrations 9.2, 10.1 | yes | yes | ⊕, products, powers; axioms (i)–(iv), contractions |
| 1.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | triangle inequality, strictness, the system rel ≡ 0 of its Checks |
| 2.1 | LatticeSystemsWithRealScalingAndPlaces 3.1–3.3 | yes | yes | (L3); 3.3(b) with rj = 1, ps = 1, jr + sp = 1, pj = 0; 3.3(c) |
| 2.1 | RealisationOfMatrixRankFunctionals 1.2, 1.3, 2.1–2.3 | yes | yes | 2.2(b); 2.3: w(U) = p(1[U∘g] ∩ ker k), [k; p] right-invertible for lattice words |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces 3.2; RealisationOfMatrixRankFunctionals 2.2; ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | rel = ind − ind(∩); the word e ∩ 1⁻¹e′ |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces 1.5, 3.2, 3.4, 4.1–4.4, 8.1, 8.2; ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | 8.1 constrains an action on closed subspaces only; 4.3(c) |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces 3.1, 3.2, 4.1, 4.3, 4.4, 10.1; RealisationOfMatrixRankFunctionals 1.2 | yes | yes | 10.1's maps e_ι have the properties asked in (a) |
| 4.1 | RealisationOfMatrixRankFunctionals 2.1, 2.2, 3.4; LatticeSystemsWithRealScalingAndPlaces 3.1, 3.2, 4.1, 4.3; ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | 3.4 includes U_g ∈ 𝓛(1); (L4), (L7); δ complete in a strict complete system |
| 4.2 | RealisationOfMatrixRankFunctionals 2.1, 3.4; LatticeSystemsWithRealScalingAndPlaces 4.1, 4.4, 8.1, 8.2 | yes | yes | (C2): scale_t = shift_(−t) on lattices; 4.4(a): flow law and scale_0 = id on C(ι) |
| 5.1 | LatticeSystemsWithRealScalingAndPlaces 3.2, 4.1, 4.4; RealisationOfMatrixRankFunctionals 1.3, 3.4, 9.1; ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | 9.1: data (o, sh, r), o_φ = sh_(−φ)(o), twelve axioms |
| 5.1 (text, Checks), 5.2 | EntropyProfilesAndGaussianModelsPartII 6.3 | yes | yes | its (1)–(5) are 5.1's at R = ℤ; its Check is the ℚ system |
| 5.2, 5.3 | LatticeSystemsWithRealScalingAndPlaces 4.1, 4.3, 8.2 | yes | yes | (C3), 4.3(b), 4.3(c) |
| 6.1 | EntropyProfilesAndGaussianModels 5.3, 5.5, 8.1, 8.3, 8.4 | yes | yes | 5.3(d): common chain with zero; 5.5: d_I(x, zero) = ‖x‖; raise in CA; pair for T(x, x′, ϑ) |
| 6.2 | LatticeSystemsWithRealScalingAndPlaces 3.2, 4.1, 4.3, 4.4; RealisationOfMatrixRankFunctionals 2.2, 3.3; EntropyProfilesAndGaussianModels 8.1, 8.3 | yes | yes | 3.3: the rel bound in every measured system |
| Layer 6, 6.2, 7.2 | EntropyProfilesAndGaussianModelsPartII 6.4, 6.5 | yes | yes | 6.4 defines a closed realisation of f for Q as Layer 6 restates it; 6.5(b) has the hypothesis of 7.2(a), with Q(zero) |
| 6.4 | EntropyProfilesAndGaussianModels 2.1, 4.2, 8.3; LatticeSystemsWithRealScalingAndPlaces 8.2 | yes | yes | g·zero = zero (4.5 there states it too); move carries no hypothesis on the transported system |
| 7.1 | LatticeSystemsWithRealScalingAndPlaces 4.1–4.4; ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | (C7); 4.4(b), (c); the v-scalar condition asks v additive |
| 7.2 | EntropyProfilesAndGaussianModels 8.1, 8.3–8.5 | yes | yes | (prime) asks the modified system to be Q-admissible; closure conditions give Q(zero) and stability under 𝒢 |
| Checks | LatticeSystemsWithRealScalingAndPlaces 4.5, 6.1, 7.2 | yes | yes | |

**Library declarations opened at the pin** (Mathlib): `padicValInt_dvd`, `padicValInt_dvd_iff`, `padicValInt.mul` in `Mathlib/NumberTheory/Padics/PadicVal/Basic.lean`; `IsCoprime.pow_right` in `Mathlib/RingTheory/Coprime/Lemmas.lean`; `Prime.coprime_iff_not_dvd` in `Mathlib/RingTheory/PrincipalIdealDomain.lean`; `Nat.prime_iff_prime_int` in `Mathlib/Data/Nat/Prime/Int.lean`; `uniformly_extend_spec`, `uniformContinuous_uniformly_extend` (target complete), `uniformly_extend_unique` (target T0, which strictness gives) in `Mathlib/Topology/UniformSpace/UniformEmbedding.lean`; `Isometry.isUniformInducing` in `Mathlib/Topology/MetricSpace/Isometry.lean`; `continuous_of_le_add_edist` (a finite constant, here 2) in `Mathlib/Topology/Instances/ENNReal/Lemmas.lean`; `PseudoEMetricSpace`, `EMetricSpace` in `Mathlib/Topology/EMetricSpace/Defs.lean`; `Matrix.fromRows`, `Matrix.fromCols` in `Mathlib/Data/Matrix/ColumnRowPartitioned.lean`; `Matrix.mulVec_surjective_iff_exists_right_inverse` in `Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`; `MeasureTheory.tendsto_integral_of_dominated_convergence` in `Mathlib/MeasureTheory/Integral/DominatedConvergence.lean`. All exist in the files the contracts name. The pinned Tau Ceti has no submodule, lattice or closed systems (searched by object), as the contracts say. The README declares no Lean name of its own.

**Sources: the sample.** The author flagged no locator as unverified. All 17 source lines were checked again against the cached files of AAC26 (16 files, Lean code without prose). MS/RelIdentity.lean has the product, power and direct-sum identities of 1.1; TFR/InstCompleteSpaceSub.lean the continuity of rel and the closed inclusion (1.2), over a complete system; LSD/GeneralPosition.lean the log-index identity and the two-system comparison (2.1, 2.2); TFR/Isomorphic.lean the two families in one complete system over a commutative ring and SRI/DirectSumSubmodules3.lean the joint base and scale indices over ℤ (3.2, 4.1); SRI/ClosedSubmoduleSystemAction.lean the action structure, the action on X and the action theorem from a densely generating family (3.1, 4.2); TFR/ShiftPreorder.lean and TFR/SubEqApp.lean the realisation structure and the action under the five hypotheses of 5.3 (5.1–5.3); SRI/PiecewiseReplicateCol.lean, SRI/UZeroMem.lean, SRI/SubUZero.lean the appended columns and the passage between U and the tags (6.1, 6.2); SRI/CoordLeWithZero.lean the existence, the action under the column axioms and the scalar conditions for Δ_ℓ and J (6.3, 6.4, 7.2); SRI/DirectSumSubmodules2.lean the passage from ℓ acting as scale_1 to the condition at ℓ, over ℤ (7.1). Each source line describes what its file holds, and each says where the roadmap goes beyond it (two systems, a b-term, t ≠ 1, a general ring, the converse statements).

**Completeness.** Every target has its hypotheses, a route, a needs line and a source line; every layer has Examples and Dependencies, and after the repair the Dependencies agree with the needs lines. Every Check was evaluated and is true, and each tells the statement from a named wrong variant (a maximum for a sum, a shift for an automorphism, a family that is not dense, t = 0, a non-prime). The layers are the roadmap's own and their order is forced: 4.1 needs 1.2, 2.2 and 3.2; Layer 5 needs Layer 4; Layer 6 needs 5.1–5.3; 7.2 needs 6.3, 6.4 and 7.1. No process words, pull-request numbers, machine paths or algorithms in the README, the plan or the manifest.

**Duplication audit.** Searched the open roadmaps and main by object (morphisms and isomorphisms of closed systems, closed realisations, tag datum, scalar condition at a prime, additivity of rel over ⊕, dense generation of the lattices). Closed realisations of a column functional, their existence, the tag construction as a route step and the scalar law for one pair (q, t) are EntropyProfilesAndGaussianModelsPartII 6.3–6.5, which this design cites and does not restate; the scalar conditions as hypotheses are LatticeSystemsWithRealScalingAndPlaces 4.2 and Layer 7, cited. Morphisms of closed systems, the comparison theorem, the uniqueness statements, the log-index formula and the additivity of rel as targets occur in no other roadmap. The overlap facts list nothing dropped, shared or conflicting. The base and LatticeSystemsWithRealScalingAndPlaces still describe the planned Part II as the place of the closed-system realisation of shift-preorder functionals, which is now EntropyProfilesAndGaussianModelsPartII 6.3; this design's Scope says so, and nothing here depends on those sentences.

Overlap check: read EntropyProfilesAndGaussianModelsPartII, RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels, ContinuousRankLatticesAndFiltrations; nothing shared.

Downstream use: closed realisations of Δ_ℓ (7.2(c), named by the planned ArithmeticGaussianGeometries), 9 clauses: coordinate alphabet → EntropyProfilesAndGaussianModels 1.1; closure conditions on Q → 8.5 there; pair for J → 8.4 there; PD(Q, J, Δ) → 8.4 there; closed realisation of Δ_ℓ for Q and its existence → EntropyProfilesAndGaussianModelsPartII 6.4; isomorphism → 3.1; uniqueness matching on Q → 6.3; scalar condition at ℓ → LatticeSystemsWithRealScalingAndPlaces 4.2 with 7.2(b), 7.1; action of 𝒢 → 6.4 with LatticeSystemsWithRealScalingAndPlaces 8.1.

Downstream use: actions from dense generation (4.2, named by the planned ArakelovDegreesOnArithmeticGaussianGeometriesPartII), 6 clauses: closed system over R → LatticeSystemsWithRealScalingAndPlaces 4.1; densely generating family → RealisationOfMatrixRankFunctionals 3.4; maps ψ_g with (a1) → 4.2; (c1)–(c3) → 4.1; Aut(C) → 3.1; isometric action on X fixing o → LatticeSystemsWithRealScalingAndPlaces 8.2, 3.4.

Downstream use: additivity of rel on products (1.1), 3 clauses: measured system → ContinuousRankLatticesAndFiltrations 10.1; products and powers → 9.2 there; values in [0, ∞] with 0·∞ = 0 → Conventions.

Source independence: 17 statements compared with 1 source (AAC26, 16 files of Lean code without prose or docstrings), none shared, and no identifier of it is used; largest share AAC26, 17 of 17 source lines; contents compared with AAC26's folders: independent (Layers 1–7 draw on its folders in mixed order).

Research link: the targets are prerequisites of the arithmetic Gaussian geometries of the Alpöge–Anonymous–Claude Lean proofs (2026, project 11-abc-roth-subspace-class-groups), whose files state the log-index identity, the dense-generation action theorem and the scalar condition at a prime; rests on the README's source lines and the files read.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics (measured submodule systems). Headline targets 1 and 4 and the one-system action theorem are carried by AAC26 (GitHub Lean development, unrefereed; files read), which the maintainers' decision 1 covers. Headline targets 2 and 3 (comparison of two closed systems, morphisms between them, uniqueness up to unique isomorphism) are the roadmap's own generalisations, in neither AAC26 nor any refereed source; no refereed source found, none cited.

## Not verifiable

- Nothing was elaborated: a design has no Lean file, and this lane does not elaborate.
- Whether the Summary's uniqueness sentence can fail for a predicate Q that does not hold at zero (C01): I found no instance and no proof; the routes of 6.2 and 6.3 use Q(zero).
- Whether a triple (Q, J, Δ) with pair and PD exists is outside every text read; the Scope says that 7.1 and 7.2(a), (b) are conditional.
- Automatic checks set aside as false positives: the CYCLE line of the dependency check quoted above, for the reason given there.

## Source issues

- none

## For the human reviewers

- Scope: the two-system comparison (4.1), morphisms (3.1) and uniqueness theorems (5.2, 6.3) are the roadmap's own statements; AAC26 has the one-system forms (TFR/Isomorphic.lean, SRI/ClosedSubmoduleSystemAction.lean). Decision 1 may or may not be meant to cover such generalisations.
- Licence: the sole source is an unrefereed, machine-written Lean repository (Apache-2.0 per the manifest's note); the design uses none of its identifiers and declares no Lean name.
- Ownership: EntropyProfilesAndGaussianModelsPartII says its Layer 6 "belongs with" this roadmap and states it itself; this design cites 6.3–6.5 there. That sentence is also what the dependency check reads as a cycle.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "da063203505a8aa9ff211ba1e78194fbff081db5", "job": "REV-DESIGN-RealisationOfMatrixRankFunctionalsPartII~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->

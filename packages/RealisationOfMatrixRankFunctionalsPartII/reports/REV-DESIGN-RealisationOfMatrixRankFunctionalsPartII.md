<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37686#issuecomment-7824030847 -->
Review (claude) of 310b0ed

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Field: mathematics (measured submodule systems). Headline targets 1 and 4 and the one-system action theorem are carried by AAC26 (GitHub Lean development, unrefereed; files read), which the maintainers' decision 1 covers. Headline targets 2 and 3 (comparison of two closed systems, morphisms between them, uniqueness up to unique isomorphism) are the roadmap's own generalisations, in neither AAC26 nor any refereed source; no refereed source found, none cited.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 17 statements compared with 1 source (AAC26, 16 files of Lean code without prose or docstrings), none shared, and no identifier of it is used; largest share AAC26, 17 of 17 source lines; contents compared with AAC26's folders: independent.

**Research link:** the targets are prerequisites of the arithmetic Gaussian geometries of the Alpöge–Anonymous–Claude Lean proofs (2026, project 11-abc-roth-subspace-class-groups), whose files state the log-index identity, the dense-generation action theorem and the scalar condition at a prime; rests on the README's source lines and the files read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 6.1 asserts J(P) = β + E max(‖x‖Z, −φ − β), which pair alone does not give and which fails for admissible J

   An implementer following "the pair bound" in 6.1 would try to prove an equality for J at the system P with shifts (β, −φ), and cannot: 6.1 assumes of J only pair, and pair speaks of the test systems T(x, x′, ϑ) alone, whose shifts are (0, ϑ) (EntropyProfilesAndGaussianModels 8.1, 8.4). P is such a test system only when β = 0. The same J occurs in 7.2(c), where PD gives no column axioms for J either.

   Instance: Q = {zero}; f(s) = ind(U[s]) in the ℚ system with U(zero) = o, which satisfies CA({zero}, f) and has f(T(zero, zero, ϑ)) = ind(o + shift_ϑ(o)) = max(ϑ, 0); J = f on the test systems T and J = f + 100 on all other systems. Then J has pair for Q (max(ϑ, 0) = ϑ + G(0, ϑ)) and f ≤ J, so the hypotheses of 6.1 hold. At β = 1, φ = 0: J(P) = f(P) + 100 = 101, while β + E max(0·Z, −1) = 1.

   The bound that the rest of the route uses is true, with raise applied to f instead of J: f(P) = f(T(x, zero, −φ − β)) + β by raise for f, f(T) ≤ J(T) by f ≤ J, and J(T) = (−φ − β) + G(‖x‖, −φ − β) = E max(‖x‖Z, −φ − β) by pair. Smallest change, in the bullet "The pair bound" of 6.1: replace "f(P) ≤ J(P) = β + E max(‖x‖Z, −φ − β)" by "f(P) = β + f(T(x, zero, −φ − β)) ≤ β + J(T(x, zero, −φ − β)) = β + E max(‖x‖Z, −φ − β)". On the instance this reads f(P) = 1 ≤ 1 + max(0, −1) = 1. EntropyProfilesAndGaussianModelsPartII 6.4 writes the same step in this order.

2. **F02** (P2) The Summary's uniqueness bullet says two closed realisations of a column functional are isomorphic by a unique isomorphism "matching the realising maps"; this holds only for the values at paths in Q

   The Summary is what a reader meets first, and its third bullet ("Two closed realisations of one shift-preorder datum are isomorphic by a unique isomorphism matching the realising maps. So are two closed realisations of a column functional f for a predicate Q") states more than 6.3 proves. A closed realisation of f for Q leaves U free outside Q (Conventions, "Partial objects"; 6.2, Check "Values off Q are free"), so no isomorphism need match U and U′ there.

   Instance: Q = {zero}, C = C′ the ℚ system, U(zero) = U′(zero) = o, and for one path x ≠ zero, U(x) = 0 and U′(x) = W. Both are closed realisations of f(s) = ind(U[s]) for Q (7.2, Check). Every isomorphism fixes 0 (3.1(a)), so none sends U(x) to U′(x). Section 6.3 ("whenever Q(x)") and 7.2(c) ("matching the realising maps on Q") say it correctly.

   Smallest change: in the Summary bullet, "So are two closed realisations of a column functional f for a predicate Q, by a unique isomorphism matching the realising maps at the paths that satisfy Q." On the instance this asks only Φ(o) = o, which the identity satisfies.

**Summary.** Possibly out of scope: the comparison of two closed systems and the uniqueness theorems are this roadmap's own generalisations, stated in neither the Lean source nor refereed literature. Changes are needed, and both are one clause each: a step of the route of 6.1 asserts an equality for J that the hypotheses do not give (R01), and the Summary's uniqueness bullet for column functionals drops "on Q" (R02). All 17 targets were recomputed and hold as their sections state them; every supplier citation, source locator and Mathlib name resolves. There are four small corrections and two format notes, none blocking.

## C01 — The Summary's comparison bullet weakens (c3) to "the index set is closed under the scaling flows"

Condition (c3) of 4.1 asks for one index a′ with V(a′) = scale_t(V(a)) and V′(a′) = scale′_t(V′(a)) at once; the route uses exactly that (the map σ with shift_s∘V = V∘σ and shift′_s∘V′ = V′∘σ), and so does the source (AAC26, SRI/DirectSumSubmodules3.lean, AAC26 line 74 of that file, the field with one index for both families). The Summary's phrase can be read as closure of each family separately, which the route does not cover. I found no counterexample to the weaker reading, so this is wording: say "for every index a and real t, one index carries scale_t(V(a)) and scale′_t(V′(a))". Likewise "for every right-invertible matrix v" would add "and every labelling α".

## C02 — The converse of 4.2 ("every homomorphism Γ → Aut(C) arises in this way") does not say for which family, and its route uses an index a₀ with V(a₀) = o and closure of V under scale that the standing hypotheses give only once maps ψ are given

The route changes the index set to A × Γ and the family to V′(a, h) = Φ_h(V(a)), and then takes "(c1)–(c3) with the index (a₀, 1)". The standing hypothesis of the converse is only that V generates densely; a₀ and the index a′ of (c3) for V come from the hypotheses on ψ at g = 1, which the converse does not have. The statement is true after enlarging V: the family of all scale_t(V(a)) and scale_t(o) contains V, consists of lattices, generates densely, and has (c2) and (c3) against itself. Smallest change: state the converse as "if some family generates the lattices of C densely, then for every homomorphism g ↦ Φ_g there are an index set, a densely generating family and maps ψ_g satisfying (a1) and (c1)–(c3) whose homomorphism is g ↦ Φ_g", and add the enlargement step to the route.

## C03 — The source line of 4.1 describes TFR/Isomorphic.lean as "over ℤ"; that file is over any commutative ring

AAC26, TFR/Isomorphic.lean opens with a commutative ring R and a complete measured system over R (AAC26 line 20 of that file); the closed systems over ℤ enter in SRI/DirectSumSubmodules3.lean. A reader would conclude that the generalisation from ℤ to R in the dense-extension step is this roadmap's, when the source already has it. Say "which compares two families in one complete system over a commutative ring" and keep "over ℤ" for SRI/DirectSumSubmodules3.lean.

## C04 — The first Check of 7.2 computes U[P] = o without saying that the shifts are β = β′ = 0

P is defined in 7.2(a) with arbitrary shifts β, β′, and U[P] = scale_(−β)(o) + scale_(−β′)(o) = shift_(max(β, β′))(o). The Check's values (log index 0 for P and 1 for P′) are those of β = β′ = 0. Add "and shifts 0, 0" after "With labels zero, zero".

## N01 — Three dependency lines disagree with the needs lines of their sections

The Dependencies paragraph of Layer 6 omits EntropyProfilesAndGaussianModels 8.1 and 8.3 for 6.2 and LatticeSystemsWithRealScalingAndPlaces 8.2 for 6.4, both in the needs lines. The needs line of 5.2 omits EntropyProfilesAndGaussianModelsPartII 6.3, which the statement of 5.2 names and the supplier contracts list for 5.2.

## N02 — "fixes every scale_t(o^ι)" in 3.1(a) is said of a map between two systems

For a morphism C → C′ the meaning is Φ(scale_t(o^ι)) = scale′_t(o′^ι), as the route writes; "maps every scale_t(o^ι) to scale′_t(o′^ι)" would say so.

## Verified sound

**Method.** This is a design: there is no Lean file, and this lane does not elaborate, so nothing was elaborated. All 17 targets (1.1–7.2), the Conventions and every Check were recomputed by hand against the suppliers' texts as they are now: RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations and EntropyProfilesAndGaussianModels at their open heads, EntropyProfilesAndGaussianModelsPartII as its package on the board.

**Dependency check** (output): `candidate: RealisationOfMatrixRankFunctionalsPartII is not in the merge order yet; checked as if placed after EntropyProfilesAndGaussianModelsPartII (the intake inserts it when its design is accepted)`; `depcheck: 39 roadmaps, 129 edges, 0 problem(s)`. No UPWARD or CYCLE line. All five suppliers are earlier in the merge order; no gap, no "must provide", no addition.

**Adversarial table** (sampled targets, headlines, and targets a remark touches).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 additivity | field system K; K[x]; ι = ∅ with rel = ∞; route with B ⊆ A, C′ ⊆ C | rel(K ⊕ K, 0 ⊕ K) = 1 = 1 + 0; rel(K², 0) = 2 = 1 + 1 (max would give 1); ∞ = ∞ + 0; 0·∞ = 0 both sides; (iv) for the κ-projection: rel(C, C′) = rel(A ⊕ C, W^ι ⊕ C′) = rel(A ⊕ C, A ⊕ C′) by (ii) | holds | none |
| 1.2 continuity, closed inclusion | ℚ system, A_n = shift_(1/n)(o); rel ≡ 0 | δ(A_n, o) = 1/n; rel(A_n, scale_1 o) = 1 + 1/n → 1; with rel ≡ 0, constant 0 → W and 0 ⊆ 0 but W ⊄ 0 | holds; strictness needed in (b) | none |
| 2.1 log index of a word | g ∩ 1⁻¹g′ in the ℚ system; ι = ∅ (word t·g, t of size 0 × 1); 2·g in the 𝔽_2 system | data (g, g′; [1 −1]; [1 0]), det of stack = 1; a + b − max(a, b) = min(a, b); 0 = 0 − 0; 2·o = 0, rel(o, 0) = ∞ | holds | none |
| 2.2 rigidity | U′ = shift_s∘U; rescaled system c·rel with shift_(s/c); constant families, c < 0 | c = 1, b = s: rows m + card ι and m leave b·card ι; (L6): c·(s/c)·card ι = s·card ι; all ind = 0 | holds; b-terms cancel in rel | none |
| 3.1 morphisms | scale_t, t ≠ 0; ℚ ↔ 𝔽_2 systems | ind(scale_t o) = −t ≠ 0; o′ = Φ(2·o) = 2·o′ = 0 in 𝔽_2; trivial scalar condition would pull back to 𝔽_2 where 2·o = 0 ≠ o | holds | N02 |
| 3.2 extension | shift_1 on lattices; truncation identities | trunc_n(tS) = t·trunc_n(S) + scale_n(o^κ); trunc_φ(scale_t S) = shift_(−t)(trunc_(φ−t) S) by (C3); extension of shift_1 is scale_(−1), moves o | holds | none |
| 4.1 comparison | ℚ and 𝔽_2 systems, V(c) = shift_c(o), v = (1 2), labels (0, 1); ℚ² system | every lattice is a GL_n(ℤ)-image of a sum of shifts of o (adapted bases; SL_n(ℤ) → SL_n(𝔽_2) onto); ind = 1 in ℚ, 0 in 𝔽_2; in ℚ² levels are W ⊗ ℚ², same ind, distance ≥ 1/2 from the lattice with a line on (0, 1] | holds; (c1) and dense generation both needed | C01, C03 |
| 4.2 actions | Γ = {1}; ψ_s(c) = c + s on the ℚ system; converse with A × Γ | (c2) would need shift_c(o) = o = shift_(c+s)(o), false for s ≠ 0; converse needs a₀ and scale-closure of V | holds; converse true after enlarging V | C02 |
| 5.1 closed realisations | integral functional on ℝ, ℚ system; discrete order; T = {o}; κ = ∅ | ind(trunc_0 shift_x o) = max(x, 0) = r_0((1), (x)); (s4) fails for 0 ≤ 1; o = scale_(−ϑ)(o) forces ϑ = 0; ind(scale_φ o^ρ) = −card(ρ)·φ gives r = 0 | holds | none |
| 5.2 uniqueness | a′ = (sh_(−t)x, φ + t); ℚ² system | trunc_(φ+t)(scale_t U(x)) = scale_t(trunc_φ U(x)) by (C3); v[V∘α] = [v v][U∘(l ⊔ o_(φ_i))]; ℚ² has (1)–(3), (5), not (4) | holds | N01 |
| 5.3 symmetries | ψ(x) = x + 1 on the integral functional | r_0((1), (x + 1)) = max(0, x + 1) ≠ max(0, x) for x > −1; U(ψ_g(o_φ)) = scale_φ(U(ψ_g o)) = U(o_φ) | holds | none |
| 6.1 appended columns | f = J with CA and pair, s = Id((zero), (β)); the matrix identity M = p·(s ⊕ P)·q; J = f + 100 off test systems | f(s^φ) = β + max(−φ − β, 0) = max(β, −φ) = bound; column a of p(s ⊕ P)q = (e_0 + e_j) − e_j = e_0; E max(dZ, −ϑ) = G(d, ϑ) by G(d, −ϑ) = ϑ + G(d, ϑ); J(P) = 101 ≠ 1 | bound holds; one route sentence false | R01 |
| 6.2 tag form | f = J, tag (zero, β); (5) | r_φ = max(β, −φ) + φ = max(β + φ, 0); trunc_φ(v[V∘l]) = U[s(v, l)^φ]; decreasing lattices U[s^n] with ind → f(s) give U[s] = B by strictness | holds | none |
| 6.3 uniqueness | Q = {zero}, ℚ system; U, U′ differing off Q | condition reads Φ(o) = o′; no Φ with Φ(0) = W | holds "whenever Q(x)" | R02 |
| 6.4 renaming group | Q = "filtration on {0}", swap of 0 and 1 | s(v, ψ_g∘l)^φ = g·(s(v, l)^φ) since g·zero = zero; U(g·x) may be 0 off Q | holds | none |
| 7.1 one prime | 𝔽_p system, ℓ ≠ p; t < 0; ℓ = 2, t = 1, q = 12; R with ℓ = 0 | ℓ·S = S = scale_0(S) but p·o = 0; −t = ind(scale_t o) ≤ 0; 12·S = scale_2(S), rel(o², diag(2, 6)o²) = 1 + 1 = v_2(12); S ⊆ q·S + scale_(kt)(S) from aq + bℓ^k = 1; hypothesis unsatisfiable when ℓ = 0 in R (scale_t(o) = 0) | holds | none |
| 7.2 prime law | ℚ system, Q = {zero}, t = 1, shifts 0, 0 | U[P] = o, ind 0; U[P′] = o + ℓ·shift_1(o) = shift_1(o), ind 1; under the condition at ℓ, U[P′] = o | holds | C04 |
| Summary, bullet 3 | U, U′ differing off Q | no isomorphism matches | false as worded | R02 |

**Supplier citations** (each cited section opened at the supplier's current text).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ContinuousRankLatticesAndFiltrations 9.2, 10.1 | yes | yes | ⊕, products, powers; axioms (i)–(iv), contractions |
| 1.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | triangle inequality, strictness, Checks |
| 2.1 | LatticeSystemsWithRealScalingAndPlaces 3.1–3.3 | yes | yes | (L3), 3.3(b) split sequences, 3.3(c) products |
| 2.1 | RealisationOfMatrixRankFunctionals 1.2, 1.3, 2.1–2.3 | yes | yes | 2.2(b) closure, 2.3 right-invertible stack |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces 3.2 | yes | yes | rel = ind − ind(∩), ind of shifts |
| 2.2 | RealisationOfMatrixRankFunctionals 2.2; ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | 2.2(c) intersection word |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces 1.5, 3.2, 3.4, 4.1–4.4, 8.1, 8.2 | yes | yes | 1.5(b) isometry; 4.3(c) lattice criterion; 8.1 axioms on closed subspaces only |
| 3.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces 3.1, 3.2, 4.1, 4.3, 4.4, 10.1 | yes | yes | 10.1's maps e have exactly the properties of (a) |
| 3.2 | RealisationOfMatrixRankFunctionals 1.2 | yes | yes | [t 1] right-invertible |
| 4.1 | RealisationOfMatrixRankFunctionals 2.1, 2.2, 3.4 | yes | yes | renaming, powers as words, dense generation includes U_g ∈ 𝓛(1) |
| 4.1 | LatticeSystemsWithRealScalingAndPlaces 3.1, 3.2, 4.1, 4.3; ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | (L4), (L7); completeness of δ in a strict complete system |
| 4.2 | RealisationOfMatrixRankFunctionals 2.1, 3.4; LatticeSystemsWithRealScalingAndPlaces 8.1, 8.2 | yes | yes | |
| 5.1 | RealisationOfMatrixRankFunctionals 1.3, 3.4, 9.1; LatticeSystemsWithRealScalingAndPlaces 3.2, 4.1, 4.4; ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | 9.1 data and o_φ = sh_(−φ)(o) |
| 5.1 (text, Checks), 5.2 (text) | EntropyProfilesAndGaussianModelsPartII 6.3 | yes | yes | conditions (1)–(5) agree; its Check is the ℚ system |
| 5.2 | LatticeSystemsWithRealScalingAndPlaces 4.1, 4.3 | yes | yes | (C3), 4.3(b), 4.3(c) |
| 5.3 | LatticeSystemsWithRealScalingAndPlaces 4.3, 8.2 | yes | yes | |
| 6.1 | EntropyProfilesAndGaussianModels 5.3, 5.5, 8.1, 8.3, 8.4 | yes | yes | 5.3(d) common chain with zero; 5.5 d_I(x, zero) = ‖x‖; pair is for T(x, x′, ϑ) only (R01) |
| 6.2 | LatticeSystemsWithRealScalingAndPlaces 3.2, 4.1, 4.3, 4.4; RealisationOfMatrixRankFunctionals 2.2, 3.3 | yes | yes | 3.2(b) bounds of decreasing sequences; 3.3 rel bound in every measured system |
| 6.2, Layer 6, 7.2 | EntropyProfilesAndGaussianModelsPartII 6.4, 6.5(b) | yes | yes | definition of a closed realisation of f for Q; 6.5(b) has the hypothesis of 7.2(a) with q = ℓ |
| 6.4 | EntropyProfilesAndGaussianModels 2.1, 4.2, 8.3; LatticeSystemsWithRealScalingAndPlaces 8.2 | yes | yes | move carries no hypothesis on the transported system |
| 7.1 | LatticeSystemsWithRealScalingAndPlaces 4.1–4.4; ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | (C7), 4.4(b), (c), definition of the v-scalar condition |
| 7.2 | EntropyProfilesAndGaussianModels 8.1, 8.3–8.5 | yes | yes | (prime) asks the modified system to be Q-admissible, as (b) does |
| Checks | LatticeSystemsWithRealScalingAndPlaces 4.5, 6.1, 7.2 | yes | yes | 6.1(b), its Checks, determinants |

**Library declarations opened at the pin** (Mathlib): `padicValInt_dvd`, `padicValInt_dvd_iff`, `padicValInt.mul` (`Mathlib/NumberTheory/Padics/PadicVal/Basic.lean`); `IsCoprime.pow_right` (`Mathlib/RingTheory/Coprime/Lemmas.lean`); `Prime.coprime_iff_not_dvd` (`Mathlib/RingTheory/PrincipalIdealDomain.lean`); `Nat.prime_iff_prime_int` (`Mathlib/Data/Nat/Prime/Int.lean`); `uniformly_extend_spec`, `uniformContinuous_uniformly_extend`, `uniformly_extend_unique` (`Mathlib/Topology/UniformSpace/UniformEmbedding.lean`); `Isometry.isUniformInducing` (`Mathlib/Topology/MetricSpace/Isometry.lean`); `continuous_of_le_add_edist` (`Mathlib/Topology/Instances/ENNReal/Lemmas.lean`, with a finite constant C, here 2); `PseudoEMetricSpace`, `EMetricSpace` (`Mathlib/Topology/EMetricSpace/Defs.lean`); `Matrix.fromRows`, `Matrix.fromCols`; `Matrix.mulVec_surjective_iff_exists_right_inverse`; `MeasureTheory.tendsto_integral_of_dominated_convergence`. All 17 exist in the files the contracts name. The pinned Tau Ceti has no submodule, lattice or closed systems (searched by object), as the contracts say. The README declares no name of its own.

**Sources: the sample.** All 15 sampled targets, and 1.1 and 3.1 as well, were checked against the cached files of AAC26. 1.1: products and powers in MS/RelIdentity.lean, the direct-sum step in TFR/GenDirectSumSubmodules.lean. 1.2: TFR/InstCompleteSpaceSub.lean (continuity of rel with constant 2, closed inclusion, complete strict system). 2.1, 2.2: LSD/GeneralPosition.lean (normal form with right-invertible stack, log-index identity, comparison with a nonnegative constant and no b-term, as the README says). 3.2, 4.1: TFR/Isomorphic.lean and SRI/DirectSumSubmodules3.lean (base index and joint scale index). 4.2: SRI/ClosedSubmoduleSystemAction.lean. 5.1–5.3: TFR/ShiftPreorder.lean (the five conditions) and TFR/SubEqApp.lean (the action with the five hypotheses of 5.3). 6.1: SRI/PiecewiseReplicateCol.lean (the same bound and limit). 6.2: SRI/UZeroMem.lean, SRI/SubUZero.lean. 6.3, 6.4, 7.2: SRI/CoordLeWithZero.lean (the action uses move alone; scalar conditions for Δ_ℓ and J). 7.1: SRI/DirectSumSubmodules2.lean (t = 1 over ℤ). The author flagged no locator as unverified. Every statement the README marks as its own (two-system morphisms, 4.1 between two systems, uniqueness 5.2 and 6.3, the b-term and c < 0 of 2.2, t ≠ 1 in 7.1) was recomputed rather than read off the source.

**Completeness.** Every target has hypotheses, a route, a needs line and a locator; every layer has Examples and Dependencies; every Check was evaluated and is true, and each separates the statement from a named wrong variant. The layers are the roadmap's own: the source is a file tree, and Layers 1–7 draw on its folders in mixed order (MS and TFR; LSD; SRI and TFR; TFR and SRI; TFR; SRI; SRI). No process words, paths or pull-request numbers in the README. No algorithm.

**Duplication audit.** Searched the open roadmaps and main by object (closed systems, lattice words, dense generation, scalar conditions, additivity of rel over ⊕, closed realisations, log index). The additivity of rel over ⊕ occurs as a route step in RealisationOfMatrixRankFunctionals 8.3 and LatticeSystemsWithRealScalingAndPlaces 7.2 and 13.2, and the bound of 6.1 and the tag form as route steps of EntropyProfilesAndGaussianModelsPartII 6.4; none is a stated target there, and the Scope's boundaries name the neighbouring statements (ContinuousRankLatticesAndFiltrations 10.2, RealisationOfMatrixRankFunctionals 3.1, 3.2, EntropyProfilesAndGaussianModelsPartII 8.3, 8.5). The base's Scope and that of LatticeSystemsWithRealScalingAndPlaces assign this subject to this roadmap; EntropyProfilesAndGaussianModelsPartII leaves it the action of 𝒢 and the scalar condition at a prime. The overlap facts list nothing dropped, shared or conflicting.

Overlap check: read RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels, ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII (and EntropyProfilesAndGaussianModelsPartII on the board); nothing shared.

Downstream use: closed realisations of Δ_ℓ (7.2(c), named by the planned ArithmeticGaussianGeometries), 9 clauses: coordinate alphabet → EntropyProfilesAndGaussianModels 1.1; closure conditions on Q → 8.5 there; pair for J → 8.4 there; PD(Q, J, Δ) → 8.4 there; closed realisation of Δ_ℓ for Q and its existence → EntropyProfilesAndGaussianModelsPartII 6.4; isomorphism → 3.1; uniqueness matching on Q → 6.3; scalar condition at ℓ → LatticeSystemsWithRealScalingAndPlaces 4.2 with 7.2(b), 7.1; action of 𝒢 → 6.4 with LatticeSystemsWithRealScalingAndPlaces 8.1.

Downstream use: actions from dense generation (4.2, named by the planned ArakelovDegreesOnArithmeticGaussianGeometriesPartII), 6 clauses: closed system over R → LatticeSystemsWithRealScalingAndPlaces 4.1; densely generating family → RealisationOfMatrixRankFunctionals 3.4; maps ψ_g with (a1) → 4.2; (c1)–(c3) → 4.1; Aut(C) → 3.1; isometric action on X fixing o → LatticeSystemsWithRealScalingAndPlaces 8.2, 3.4.

Downstream use: additivity of rel on products (1.1), 3 clauses: measured system → ContinuousRankLatticesAndFiltrations 10.1; products and powers → 9.2 there; values in [0, ∞] with 0·∞ = 0 → Conventions.

Source independence: 17 statements compared with 1 source (AAC26, 16 files of Lean code without prose or docstrings), none shared, and no identifier of it is used; largest share AAC26, 17 of 17 source lines; contents compared with AAC26's folders: independent.

Research link: the targets are prerequisites of the arithmetic Gaussian geometries of the Alpöge–Anonymous–Claude Lean proofs (2026, project 11-abc-roth-subspace-class-groups), whose files state the log-index identity, the dense-generation action theorem and the scalar condition at a prime; rests on the README's source lines and the files read.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics (measured submodule systems). Headline targets 1 and 4 and the one-system action theorem are carried by AAC26 (GitHub Lean development, unrefereed; files read), which the maintainers' decision 1 covers. Headline targets 2 and 3 (comparison of two closed systems, morphisms between them, uniqueness up to unique isomorphism) are the roadmap's own generalisations, in neither AAC26 nor any refereed source; no refereed source found, none cited.

## Not verifiable

- Nothing was elaborated: a design has no Lean file, and this lane does not elaborate.
- CA({zero}, f) for f(s) = ind(U[s]) in the ℚ system, used in the instance of R01, was checked axiom by axiom by hand (add, diag, mono, triangular, move, context, raise), not in a source.
- Whether a triple (Q, J, Δ) with pair and PD exists is outside every text read; the Scope says that 7.1 and 7.2(a), (b) are conditional and that no supplier constructs a closed system with a scalar condition at a prime.

## Source issues

- none

## For the human reviewers

- Scope: the two-system comparison (4.1), morphisms (3.1) and uniqueness theorems (5.2, 6.3) are the roadmap's own statements; AAC26 has the one-system forms (TFR/Isomorphic.lean, SRI/ClosedSubmoduleSystemAction.lean). Decision 1 may or may not be meant to cover such generalisations.
- Licence: the sole source is an unrefereed, machine-written Lean repository (Apache-2.0 per the manifest's note); the design uses none of its identifiers and declares no Lean name.
- Ownership: EntropyProfilesAndGaussianModelsPartII says its Layer 6 "belongs with" this roadmap and keeps it; this design cites that layer (6.3–6.5) and restates nothing of it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "310b0edfadb981e0c3bf315fdca34f5d502dbdcb", "job": "REV-DESIGN-RealisationOfMatrixRankFunctionalsPartII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->

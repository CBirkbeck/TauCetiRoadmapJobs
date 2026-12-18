# DESIGN-ArithmeticGaussianGeometries

design of ArithmeticGaussianGeometries: 6 layers, 23 targets, 63 tests, 5 gaps (5 for suppliers). All five gap entries name this roadmap as supplier: each records a statement whose natural owner is a roadmap still in a pull request, stated here in a section of its own (below, "Placed here").

## Deliverables

- `packages/ArithmeticGaussianGeometries/design/README.md`: the design, in the README shape (Summary of 497 words by whitespace count, Conventions, Layers 1–6 with Examples and Dependencies, Downstream consumers, Scope and ownership, Exact supplier contracts, References). It names no Lean declaration of its own; every backticked name is a pinned Mathlib or Tau Ceti declaration.
- `packages/ArithmeticGaussianGeometries/design/plan.json`: the same plan as data; the worker's `validate_plan` returns no problems.
- `packages/ArithmeticGaussianGeometries/sources.toml`: the one key AAC26, with `cited_for` now the design ids 1.1–6.3 and a folder-level locator.
- This report.

## What I read

- The brief `packages/ArithmeticGaussianGeometries/target.md` and its triage report.
- Supplier READMEs at their pull-request heads through `roadmaps show`: ContinuousRankLatticesAndFiltrations (#6941: Layers 1, 3, 9, 10, 12, Downstream, Scope), its Part II (#7002: 5.1), LatticeSystemsWithRealScalingAndPlaces (#7030: Layers 1–5, 6.1, 8, 9, 11, Scope), RealisationOfMatrixRankFunctionals (#7014: 1.3, 2.1–3.4), EntropyProfilesAndGaussianModels (#7099: Conventions, Layers 2, 4, 5.3–5.5, 7.3, 8, 9, 10) and its Part II (#7129: Conventions, 3.1, 3.4, 5.1–5.5, Layers 6–11, Downstream, Scope).
- RealisationOfMatrixRankFunctionalsPartII: the accepted board design `packages/RealisationOfMatrixRankFunctionalsPartII/design/README.md` in full, and the work-in-progress package README on the board branch of its PKG job, to confirm that the cited sections 1.1, 2.2, 3.1, 6.3, 6.4 and 7.2 keep their numbers and subjects there.
- All 24 AAC26 files the brief names, from the sources cache at commit 91ea0fd (FH/AppEqRel, LSD/SubCarrier, LSD/EvalEvalBound, SRI/AlgebraMapIff, ClosedSubPurePureData, SubUZero, SubmoduleSystemIdentity, SubmoduleSystemIdentity2, InfMemTerm, Local, IdealBound, CoordLeWithZero, NormIdentity, TendstoFstNormal, MatrixLeENNReal, HpurePure, Low, IntervalIntegralHanti, Matrix; CLM/DetGtFromBlocks, InrBoundEqStep, AevalEqRange, LimConstAddLe; CG/DistLePow). Where two cached files share a base name, the one whose recorded path is in the folder named was used (for example FH/AppEqRel, not SRI/AppEqRel).
- Every Mathlib and Tau Ceti declaration the README names, at the pins (mathlib 9a422c5b, TauCeti f98bd9c3): each was found as a declaration in its file (`Real.negMulLog`, `Real.negMulLog_nonneg`, `Real.continuous_negMulLog`, `IsCompact.tendsto_subseq`, `IsCompact.exists_isMaxOn`, `ENNReal.tsum_eq_iSup_sum`, `padicValInt`, `padicValInt.mul`, `ProbabilityTheory.gaussianReal`, `Antitone.intervalIntegrable`, `intervalIntegral.integral_comp_sub_right`, `MeasureTheory.intervalIntegral_tendsto_integral_Ioi`, `MeasureTheory.integral_tendsto_of_tendsto_of_monotone`, `Matrix.fromCols`, `Matrix.permanent`, `OrderDual`, `uniformly_extend_spec`, `uniformly_extend_unique`, `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`).

## Layers and targets

| Layer | Sections |
| --- | --- |
| 1 Rank lattices of pure subspaces | 1.1 extension lemma (meet and join forms); 1.2 𝒫_T(ι) as a continuous rank lattice; 1.3 the lattice of a decreasing integrable family of pure subspaces |
| 2 Saturated realisations | 2.1 definition and calculus; 2.2 existence and uniqueness from generators, fractions; 2.3 equivariance; 2.4 the sum criterion for n(y) of a realisation |
| 3 Asymptotic steps of a closed realisation | 3.1 the realised paths as points of X; 3.2 asymptotic steps; 3.3 U(x) from its asymptotic steps, equivariance; 3.4 two-sided bounds for f; 3.5 transport of local ranks |
| 4 Functionals below J at a normal represented model | 4.1 normal represented models, J-dominated functionals with bounded defect; 4.2 two-column tests; 4.3 integrated saturated local ranks; 4.4 ranks of saturated column spans; 4.5 power invariance |
| 5 Local data | 5.1 local data, existence, uniqueness, equivariance, scalar conditions; 5.2 the defect lattice; 5.3 two step subspaces |
| 6 The prime defect bound | 6.1 chain inequality for pure subspaces; 6.2 shares of a shift subgradient; 6.3 the prime defect bound |

## Filed → design numbering

The consumers cite the filed numbers; this table is published here and not in the README, as in the family's other designs.

| Filed | Design |
| --- | --- |
| §1(a) extension lemma, meet form | 1.1(a)–(c) |
| §1(a) join form (G4) | 1.1(d) |
| §1(b) 𝒫_T(ι) | 1.2 |
| §1(c) lattice of a decreasing family | 1.3(b); windows 1.3(a); monotonicity and translation 1.3(c) |
| §2 definition, §2(a) calculus | 2.1 |
| §2(b) existence (and G5 uniqueness) | 2.2(a), (b) |
| §2 over a domain (G3) | 2.1–2.2 over any commutative ring A; fractions 2.2(c) |
| §2(c) equivariance | 2.3 |
| §3 setting: normal represented model (G1), J-dominated f (G2) | 4.1 |
| §3 setting: closed realisation (T, U) | Conventions; existence and uniqueness 4.1(e) |
| §3(a) two-column tests | 4.2 |
| §3(b) asymptotic steps | 3.2 (steps, purity, local rank, laws), 3.3 (U(x) as least closed upper bound, equivariance) |
| §3(c) integrated saturated local ranks | 4.3(a), with the two-sided bounds 3.4 |
| §3(d) ranks | 4.4 |
| §3(e) local data | 5.1 |
| §3(f) two step subspaces | 5.3, with the lattice step 2.4 |
| §3(g) power invariance of local ranks | 4.5, with the transport 3.5 |
| §4 prime defect bound | 6.3, with route steps 5.2, 6.1, 6.2 |

New sections that the filed text has only inside its routes: 2.4 (step 3 of §3(f)), 3.1 (points of X, used by §3(a) and (b)), 3.4 (the two-sided bounds of §3(c)), 3.5 (the transport behind §3(g)), 5.2 (the saturated lattice B with rel(B, L) = J − Δ_ℓ of §4's route), 6.1 (the chain lemma of §4's route), 6.2 (the share lemma of §4's route).

## Generality decisions and further changes

- **G1** (normal represented models): the definition is 4.1. Only 4.2 uses (normal), through the formula J(T(x, x′, ϑ)) = ϑ + G(d(F x, F x′), ϑ) for every pair; add, prod and move enter the cube argument. Power-invariant models are the instance (4.1(a)), and 4.5 asks power invariance of f.
- **G2** (J-dominated functionals with bounded defect): carried out in full; the fallback of the brief is not needed. The two-sided bounds of 3.4 use only CA(Q, f) and pair for f, as the hypotheses of SRI/IdealBound.lean (`hQ`, `hf`, `hp`) show, and I give a complete route for each bound: the upper bound from 3.3(a) and 1.3(b), the lower bound by a grid of mesh φ with boundary error card ρ·φ. The defect bound enters only in 4.1(d) (f(D_ξ s)/ξ → J(s)), in 4.3(a) and, on the matrix (1 1), in 4.2. Δ_ℓ is an instance with defect ≤ Σ_j log(Σ_i abs(v_ji))/log ℓ (4.1(c)), and J with defect 0.
- **G3** (fractions) is widened: saturated realisations are defined for M and T over any commutative ring A (2.1), and the domain case is 2.2(c), which shows that for M over K = Frac A read over A the A- and K-generated families coincide. The consumer's case A = 𝓞_L, K = L is an instance. Every input of the Layer 2 routes holds over any commutative ring: rank–nullity in M (ContinuousRankLatticesAndFiltrations 10.2), LatticeSystemsWithRealScalingAndPlaces Layers 4–5 and 8, RealisationOfMatrixRankFunctionals 2.3 and 3.1.
- **G4** (join form): 1.1(d), through (L^op, −val). Moreover the meet form gives a map preserving ⊔ as well (equal val and fa ⊔ fb ≤ f(a ⊔ b)), so both forms produce val-preserving lattice embeddings that are rd-isometries.
- **G5** (uniqueness): 2.2(a), with the computation rules 2.2(b).
- **G6**: Layer 1 is over any commutative ring R.
- **G7**: LatticeSystemsWithRealScalingAndPlaces 11.2(a) is a Check of 1.3 only.
- **Further strengthenings.** 3.2–3.5 are stated for any f with CA and pair, the source's own generality (SRI/NormIdentity.lean); 4.2 then supplies pair for J-dominated f, and 3.1 is stated under the one-sided pair bound so that 4.2 does not depend on its conclusion. 4.5 holds for every φ ≥ 0, not only φ = 1. 5.1(d) adds d(U(x), U(x′)) = d(F x, F x′), and 4.3(b) the purity of A_b[s] for f with scale, which is step 3 of the route of EntropyProfilesAndGaussianModelsPartII 7.2. 6.3 bounds the sum over primes by the maximum of E([1 | v], ·) over the allocations with the prescribed column sums, which makes "one w serves every prime" explicit (the route takes a maximiser, as SRI/Matrix.lean does), and adds the Gibbs cap Σ_j log(1 + Σ_i abs(v_ji)).

## Ownership and duplication

- `roadmaps grep` over main and all 377 open heads (index of 2026-12-18T02:51:52Z) for "saturated realisation", "asymptotic step", "prime defect bound", "prime-defect bound", "pure subspaces", "local data", "rd-nonexpanding", "two step subspaces", "row allocation" and "ArithmeticGaussianGeometries": the only hits on these objects are LatticeSystemsWithRealScalingAndPlaces (README line 1260 at #7030) and EntropyProfilesAndGaussianModelsPartII (line 1211 at #7129), which leave them here, and the uses of row allocations and asymptotic steps inside EntropyProfilesAndGaussianModels 8.2–8.4 and the route of EntropyProfilesAndGaussianModelsPartII 7.2, which state no target of this roadmap. "Local data" and "asymptotic step" hit BelyiMaps, GeometricTopology and YangMillsConnectionsAndCaloricGauge, other objects.
- RealisationOfMatrixRankFunctionalsPartII (board design) lists ArithmeticGaussianGeometries under Downstream consumers for 1.1, 2.2, 6.3, 6.4 and 7.2 and keeps saturated realisations and local systems out of its scope.
- Neither pinned library has closed systems, saturated realisations, row allocations or rank lattices of pure subspaces; no `Suggested.lean` declaration name is proposed that coincides with one of a readable roadmap (the plan's names are new, and none coincides with an AAC26 identifier: checked mechanically against the 6093 declaration names and the structure fields of the 454 cached AAC26 files).
- `roadmaps overlaps` for the six open suppliers (CRL, CRL2, LSRSP, RMRF, EPGM, EPGM2): no other open pull request changes them, no id cited here is dropped, and no id cited here is defined only by an open revision. This roadmap has no pull request yet, so `roadmaps overlaps ArithmeticGaussianGeometries` is not applicable.
- Ownership against the open pull requests was checked through `roadmaps grep` and `roadmaps show`, which read every head.

## Placed here (gap entries with this roadmap as supplier)

Each statement below belongs with a roadmap that is still in a pull request, so it is planned here in a section of its own that names where it belongs (README sections and Scope).

| Gap | Section here | Natural home | Needed by |
| --- | --- | --- | --- |
| rank-distance-extension-lemma | 1.1 | ContinuousRankLatticesAndFiltrations Layer 1 | 2.2, 2.3 |
| pure-subspace-rank-lattice | 1.2 | LatticeSystemsWithRealScalingAndPlaces Layer 5 | 1.3, 2.1, 2.2 |
| pure-family-lattice | 1.3 | LatticeSystemsWithRealScalingAndPlaces Layer 11 | 3.3, 3.4, 5.2 |
| realisation-sum-criterion | 2.4 | LatticeSystemsWithRealScalingAndPlaces Layer 11 | 5.3 |
| shift-subgradient-shares | 6.2 | EntropyProfilesAndGaussianModels Layer 9 | 6.3 |

Notions moved down from later roadmaps: none. Every supplier is earlier in the merge order (CRL 6, LSRSP 7, RMRF 8, CRL2 500, EPGM 501, EPGM2 502, RMRF2 503).

## Proposed Part IIs

None beyond the existing target ArithmeticGaussianGeometriesPartII, which holds base change, residue geometries, arithmetic Gaussian geometries and Frobenius rank invariance. Additivity of a saturated realisation on three or more steps, or in several coordinates, is not asserted (5.3) and is not proposed: the source proves only the two-step case.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Direction of scale (Conventions) | ℚ system, t = 1 | scale_1(o) = ℚ on (−∞, −1]; ind = −1; rel(o, scale_1 o) = 1 | consistent with LSRSP 3.2, Checks | witness added |
| G and its reflection (Conventions, 4.1(f)) | d = 1, ϑ = 0, ±1; d = 0 | G(1,0) = 0.39894; G(1,−1) = 1.08332; G(1,1) = 0.08332; G(1,−1) − G(1,1) = 1.0000 = ϑ; G(0,ϑ) = max(−ϑ,0) | holds | Check in 4.1 |
| 1.1(a) | 𝔽₂², f(0) = ℓ₁, rest fixed; [0,1], f(a) = a/2 | val inequalities hold; rd(f0, fℓ₂) = 2 > 1 = rd(0, ℓ₂); halving: rd(fa, fb) = abs(a−b)/2 | monotonicity is needed | Check added |
| 1.1(c) meet form | R = {(q, min(2q,1))}; 𝔽₂² relation ℓ₂ ↦ ℓ₁; R = {(0,0)}; rational diagonal | rd(f0, f(1/4)) = 1/2 > 1/4 (no extension); f(ℓ₁ ⊓ ℓ₂) = 0 ≠ ℓ₁; id and 0 both extend; identity | each hypothesis is needed for its clause | ⊔-preservation and isometry added (val(fa ⊔ fb) = val(a ⊔ b) with fa ⊔ fb ≤ f(a ⊔ b)) |
| 1.1(d) join form | (L^op, −val) | modularity: −val(a⊔b) − val(a⊓b) = −val a − val b; a <_op b ⇒ −val a < −val b; rd_op = rd | dual is real-valued | stated |
| 1.2(a) | finite-length E = K², two lines; ι empty | 1 + 0 = 1/2 + 1/2; 𝒫_T(∅) = {0}, total rank 0 = card ∅ | holds | Check |
| 1.2(c) | S = 0 ⊆ o; S = S′; φ = 0 | φ = φ(1 − 0); 0 = 0; trunc_0 S = o^ι, rel(S′, o^ι) = 0 | holds | Check |
| 1.2(d) | E = K, o², t = (1 1), char 0 and 2; t = 0; ℓ·o under the scalar condition at ℓ | 2 = 1 + 1; lr S = 0 + lr S; N_(ℓ·o)(φ) = max(φ − 1, 0) not linear, sat(ℓ·o) = o, lr(o ∩ ker ℓ) = 0 | saturation is needed in the image map | negative-control Check |
| 1.3(b) | step o^ι up to c = 2, −1, 0; constant o^ι; ι = 1 via a realisation | ind 2·card ι = ∫_0^2 card ι; −card ι = ∫_(−1)^0 (−card ι); 0 = 0; rel(shift_β o^ι, o^ι) = β·card ι unbounded; LSRSP 11.2(a) | integrability needed; one-coordinate case agrees | Checks |
| 1.3(a) windows | Y ≡ o^ι, a = −1, c = 1 | N = scale_(−1)(o^ι), ind card ι = −card ι + 2·card ι | holds | Check |
| 2.1 calculus | finite-length realisation for E = K²; non-exact realisation; doubled field system; W = 0 | lr([ℓ]) = 1/2 = rank ℓ; r(ℓ₁ ∩ ℓ₂) = 0 vs r ℓ₁ ∩ r ℓ₂ = [ℓ₀]; lr(r W) = 2 > 1 = lr(o); r ≡ 0 | (R3) not automatic; mass ≤ 1 forced | Checks; mass bound (e) |
| 2.1(c) | finite-length realisation | rel([V], trunc_φ[V′]) = φ·len(V/(V ∩ V′))/len E | equality there, ≤ in general | kept ≤ |
| 2.2 | ℚ field system over ℤ, U = W ↦ o; v = (1 1), (2); extra index with V_b = 0 | lr(sat(o + o)) = 1 = rank(W + W); lr(sat(2o)) = lr(o) = 1 = rank(2W); lr(0) = 0 ≠ 1 | (g3) is needed | Checks |
| 2.2(c) | v and v/2 over ℤ ⊂ ℚ | (1/2)·U = U for ℚ-subspaces | holds | Check |
| 2.3 | Aut(E) on the finite-length realisation; trivial group | r(hV) = [hV] = a_h(r V) | holds | Checks |
| 2.4(c) | y = y′ = 1_ℓ (finite-length); non-exact realisation, y = shift_(−1/2)(1_ℓ₁), y′ = shift_(−1/2)(1_ℓ₂) | ind n(y) = 1/2 = m(y ⊔ y); ind(n y + n y′) = 0 < 1/2 = m(y ⊔ y′), r(ℓ₁ + ℓ₂) = o ⊄ K² on (−∞, −1/2] + ℓ₀ on (−1/2, 0] | hypothesis is needed for the conclusion | negative-control Check |
| 3.1 | x = zero; x against zero | U(zero) = o, c_f = 0 for ϑ ≥ 0; d² = 4∫_0^∞ G(‖x‖, ϑ) = ‖x‖² (∫_0^∞ G(1,ϑ) dϑ = 0.25000 numerically) | holds | stated under the one-sided bound to avoid circularity with 4.2 |
| 3.2(a), (b) | ‖x‖ = 1, β = 0, φ = 1, t = 0, 1, 3, 6 | N_(V_t)(1) = 0.68437, 0.57256, 0.50993, 0.50049 → 1/2 = P(Z ≥ 0) | decreasing to the stated local rank | Check |
| 3.2(c) | x = zero; dilation | A_β(zero) = o (β ≤ 0), 0 (β > 0); V_t(D_ξ x, ξβ) = V_(t+log ξ)(x, β) | holds | Check |
| 3.3(a) | any x; x = zero | ind n = ∫ (P(‖x‖Z ≥ β) − 1_(β<0)) = E(‖x‖Z) = 0 = f(Id(x, 0)) | holds | — |
| 3.4(b) | Id((zero),(β)); Id((x),(0)); ρ empty | β − φ ≤ β ≤ β; −φ ≤ 0 ≤ 0; 0 ≤ 0 ≤ 0 (8.6 of EPGM) | holds | Checks; full routes written |
| 3.5 | c = 1, x′ = x; x′ = D_c x with scale | tautology; N_S(cφ) = c·N_S(φ) ⇒ S pure | holds | Check (used in 4.3(b)) |
| 4.1(c) defect | (1 ℓ^k) with zero labels, ℓ = 2, k = 3; ℓ = 3, k = 1; (1 1) | defect 3 ≤ log 9/log 2 = 3.170; 1 ≤ log 4/log 3 = 1.262; log 2/log 3 = 0.631 | bounded per matrix, unbounded over matrices | Check |
| 4.1(d) | D_ξ s, defect B | ξJ(s) − B ≤ f(D_ξ s) ≤ ξJ(s) | limit J(s) | — |
| 4.2 | x = x′; x′ = zero, ‖x‖ = 1, ϑ = 0; k = 1; scaling of the cube | max(ϑ, 0); 0.39894; equality 2d² = 2d²; ∫_0^∞ 2G(2,t) dt = 2.0000 = 4·∫_0^∞ 2G(1,u) du | holds; k → ∞ carries the information | Checks; move-invariance of d made explicit |
| 4.3(a) | Id((x),(β)); T(x, x′, ϑ); ρ empty | E(‖x‖Z) + β = β; E max(s, t + ϑ) = ϑ + G(d, ϑ); 0 = 0 | value is J, not f | Checks |
| 4.4 | v = (1), (0), (1 1); f = Δ₂ with v = (2) | P(‖x‖Z ≥ b) both sides; 0 = 0; lr(2·A_b(x)) = lr(scale_1 A_b(x)) = 0 ≠ P(‖x‖Z ≥ b), sat restores it | saturation is needed | negative-control Check |
| 4.5 | trivial datum; φ = 0 | tautology; 0 = 0 | holds; generalised to every φ ≥ 0 | — |
| 5.1 | f = Δ_ℓ, f = J; zero | ℓ^k·o = scale_k(o); q·o = o; r((F zero)_b) = o, 0 | consistent with 3.2(c) | Checks |
| 5.2 | Δ_ℓ at (1 ℓ^k), zero labels, shifts 0, k; identity systems | U[s] = o (ind 0 = Δ_ℓ(s)); B_s = shift_k(o) (ind k = J(s)); rel = k | holds | Check |
| 5.3 | comparable steps; x = x′, b ≤ b′ | larger step on both sides; A_b(x) + A_(b′)(x) = A_b(x) | holds; matches LSRSP 11.4(b) | Checks |
| 6.1 | n = 1, B = P_0 + scale_ϑ P_1; ℚ system, P = (0, 0, o), V = 0, B = scale_(2ϑ)(o); n = 0 | equality; ϑ = ϑ; 0 ≤ rel(B, L) | holds; route proved by telescoping | Checks |
| 6.2 | v = (1), y = const_0, c = β, g = 1_(a≤β) | sh = 1 = g(β − δ) | sharp | Check |
| 6.3 | one row u = 1/2, q = 6; u = 0; ρ empty; n = 0; v_i·W ⊆ S_i; S_n ≠ W^ρ | left (1/2)·log 6 = 0.89588, right 1.58903, difference log 2 = 0.69315 = H(1/2); log 6 = log 6; 0 = 0; 0 = 0; term 0; column sums total < card ρ, no allocation | holds; S_n = W^ρ needed | Checks; Gibbs cap log 7 = 1.94591 ≥ 1.58903 |
| 6.3 classical analogue | [[2,1],[1,3]]; [[1,1],[1,−1]] | Σ w log abs(v) = 1.53579, Σ η(w) = 0.82023, total 2.35603 ≥ log 7 = 1.94591 ≥ log 5 = 1.60944; entropy-free part 0 < log 2 | illustrates the shape; marked "not an instance" | Check |

Context checks. Layer 3 carries CA(Q, f) and a closed realisation throughout; 3.1 assumes only the one-sided bound f(T(x, x′, ϑ)) ≤ ϑ + G(d_I, ϑ) on common chains, which f ≤ J and pair for J give, and 3.2–3.5 assume pair for f, which 4.2 proves. 4.2 uses 3.1 only, so there is no circularity. Layers 4–6 carry the normal represented model and Q = finitely supported filtrations. Every existential (closed realisations, actions, saturated realisations, local data) is unique where it is used (4.1(e), 5.1(a)), and 6.3's left side is independent of the choice of local data.

Vacuity. 2.3 ties the two actions through r on a generating set; 3.5 ties the two families through f; 6.2 ties g to the column filtration through (h1), (h2); 2.4(c) has a hypothesis that fails in the non-exact example, where the conclusion fails too.

## Sources

AAC26 only (author-page, Apache-2.0, certified; commit 91ea0fd). All 24 files are in the sources cache; none contains `sorry` or an axiom (triage). No book or paper is cited, no text is missing, and `needs-references.toml` is not written. Each section cites files by name; no identifier of the development is used in the README, and the plan's proposed names avoid them. The manifest's `locator` (398 characters) and `version_note` (865 characters) are below the field limit, and the worker's `manifest_text_problems` returns no problem.

## Dependency check

Run on the design README:

| Line |
| --- |
| candidate: ArithmeticGaussianGeometries is not in the merge order yet; checked as if placed after RealisationOfMatrixRankFunctionalsPartII (the intake inserts it when its design is accepted) |
| depcheck: 41 roadmaps, 141 edges, 0 problem(s) |

No UPWARD and no CYCLE line. The full gate on a scratch copy of the README (with a placeholder `Suggested.lean` and a `metadata.toml`) reports every check 0 except `depcheck=1` (NOT IN ORDER, expected at the design stage) and `git=1` (the scratch copy is not a repository). `roadmaps resolve` finds no cross-roadmap citation and no Lean name missing; library names were checked by hand at the pins (above).

No supplier README has a line with "supplier" or "supplies" that names this roadmap (the depcheck reports no cycle). In this README, no Scope or contract line that names a consumer contains those words; the consumers are declared under `## Downstream consumers`.

## Untrusted text

The target, the supplier READMEs and the AAC26 files contain no instruction addressed to the worker. Nothing suspicious was found.

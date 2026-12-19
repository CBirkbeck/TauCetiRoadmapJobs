# Port of ArakelovDegreesOnArithmeticGaussianGeometriesPartII

- Branch: `roadmap/arakelov-degrees-on-arithmetic-gaussian-geometries-part-ii`, from `c73f8cf`.
- Head commit: `c6640fa62`, message `ArakelovDegreesOnArithmeticGaussianGeometriesPartII: roadmap (README, Suggested.lean, metadata)`, with the attribution trailer.
- Files: `TauCetiRoadmap/ArakelovDegreesOnArithmeticGaussianGeometriesPartII/{README.md,Suggested.lean,metadata.toml}`. Nothing else in the repository changed.

## Checks

- Build, `lake build TauCetiRoadmap.ArakelovDegreesOnArithmeticGaussianGeometriesPartII.Suggested`: `Build completed successfully (6690 jobs).` There are 4 warnings, each `declaration uses 'sorry'`, one per headline theorem (lines 1095, 1143, 1200, 1276). No other warning and no error.
- Gate: `gate ArakelovDegreesOnArithmeticGaussianGeometriesPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Dependency check, the brief's command, output in full:

      depcheck: 48 roadmaps, 170 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line.
- Citations (`roadmaps resolve` on the final README): two leads. ArithmeticGaussianGeometries §2.1 and RealisationOfMatrixRankFunctionalsPartII §§4.2, 5.3 are both accepted board designs, earlier in the merge order. I read the cited sections in `packages/ArithmeticGaussianGeometries/design/README.md` and `packages/RealisationOfMatrixRankFunctionalsPartII/design/README.md`:
  - 2.1 there is "Saturated realisations and their calculus", with (R1)–(R4), r(S ∩ S′) = r(S) ∩ r(S′), the kernel law and r(W^ι) = o^ι at mass 1;
  - 4.2 is "Actions from dense generation", and 5.3 is "Symmetries".

  No Lean name is unresolved.
- `#check` pass. I appended `#check @name` for all 19 own declarations, and for the library names the README cites, to a copy of the file at the end of the namespace. I built it once and then restored the file byte for byte; the restored file rebuilt green, as above.
  - Each elaborated type agrees with its README statement. The file has no `variable`, `include` or section binder, so no hypothesis can drop out, and nothing changed.
  - Every library name resolved except `MonotoneOn.sum_le_integral` and `AntitoneOn.sum_le_integral`. Their module, `Mathlib/Analysis/SumIntegralComparisons.lean`, is not imported by the file, which does not need it. Both are at the pin there (lines 150 and 132).
  - `TauCeti.Probability.integral_sub_pow_four_gaussianReal` is at the pin in `TauCeti/Probability/Distributions/Gaussian/Moments.lean`, line 171.

## Draft pull request body

Adds the roadmap ArakelovDegreesOnArithmeticGaussianGeometriesPartII, which works out what the eight axioms of an Arakelov degree on an arithmetic Gaussian geometry imply. ArakelovDegreesOnArithmeticGaussianGeometries defines these degrees and proves that they exist; this roadmap develops the quantities that the later roadmaps of the family use to bound heights of filtered binary forms:
- the calculus of degree defects of rational matrices: denominators, the cocycle identity, upper and lower bounds, column joins, the join inequality with constant log 24, linear forms and row towers;
- filtration heights D(y) = −∫ deg(y_a) da;
- changes of integral structure at finitely many primes, with their local heights and pairings.

It proves three estimates, each with explicit constants:
- the Gaussian step estimate D(T) ≤ κ·‖x‖ + δ·log 2, with κ = ∫ h(P(Z ≥ u)) du ≈ 1.806;
- the box-sum inequality D(y ⊞ z) + Σ_ℓ log ℓ·sci_ℓ(y, z) ≤ D(y) + D(z) + C·R·log(2R/δ) for C ≥ 24·log 24, whose lattice core is a grid lemma for approximately supermodular functions on modular lattices;
- the invariance estimate −D_ν(y) ≤ 3·B^(3/4)·a·‖y°‖ + C·B^(3/2)·R·log(2 + R·B·a) on rich alphabets.

It ends with the asymptotic place that an ultrafilter attaches to sequences of such filtrations. Six lattice and metric lemmas that belong with ContinuousRankLatticesAndFiltrations and its Part II, which are still pull requests, are stated in a first layer of their own. `Suggested.lean` states the grid lemma and the three estimates. The asymptotic place is not statable at the pins, because no carrier for places exists there.

## Roadmaps this one depends on that are still pull requests

- Open roadmap pull requests:
  - ArakelovDegreesOnArithmeticGaussianGeometries;
  - ArithmeticGaussianGeometriesPartII;
  - LatticeSystemsWithRealScalingAndPlaces;
  - ContinuousRankLatticesAndFiltrations;
  - ContinuousRankLatticesAndFiltrationsPartII;
  - EntropyProfilesAndGaussianModels;
  - EntropyProfilesAndGaussianModelsPartII;
  - RealisationOfMatrixRankFunctionals.
- Earlier in the merge order, still at the design stage on the board, with no pull request yet: ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII.
- On main: CATZeroSpaces (a supplier) and ArakelovGeometryAndAbelianHeights (cited only to set its notion of degree apart).
- Cited for comparison only, in "Scope and ownership": SlopesOfHermitianVectorBundles. It is a folder of a multi-roadmap pull request and is not in the merge order. The dependency check takes no edge from it. No statement uses it.

## What moved from the Lean to the README

Nothing. `Suggested.lean` already met the Lean form:
- it states only the four statable headlines (1.1, 5.2(a)(b), 6.3, 7.4);
- it holds no sorry'd data, no padding and no `set_option`;
- its module docstring names the asymptotic place 8.2 as not statable, and says why.

The definitions it carries are those the headlines need. Fifteen are this roadmap's own. The others restate supplier definitions with their supplier bodies, since the file cannot import another roadmap; part I of this family does the same. The only change is the import header. `Mathlib.Order.ModularLattice` and `Mathlib.Order.Sublattice` stood after the Tau Ceti import, and the Mathlib imports are now sorted ahead of the single Tau Ceti import. Every module exists at the pin, and the build confirms it.

## Supplier replacements and duplication removals

- **Replacement.** In 1.5(a), d(p, P_K(p)) ≤ d(p, q) + d(q, P_K(q)) is Mathlib `Metric.infDist_le_infDist_add_dist`, at `Mathlib/Topology/MetricSpace/HausdorffDistance.lean` line 522: infDist x s ≤ infDist y s + dist x y. It is read through the nearest-point property of CATZeroSpaces §3.3, which makes d(x, P_K(x)) = infDist(x, K).
  - The item keeps its label (a), because 7.3 cites it. Its route now cites the Mathlib lemma instead of re-proving it.
  - The *Needs:* line of 1.5, the Layer 1 Dependencies and `### From Mathlib` name the lemma.
- **Duplication sweep, by object.** I searched main and all 411 open roadmap heads (`roadmaps grep`) for box defects, filtration heights, degree defects, changes of integral structure, the invariance estimate, Gaussian step estimates, grid lemmas, "supermodular up to", midpoint-concave functions, near-maximisers, row towers, word functionals, the asymptotic place, grid convolutions and coordinate subgroups. I also read the heads of the closest roadmaps, ArakelovDegreesOnArithmeticGaussianGeometries, ArithmeticGaussianGeometriesPartII, ContinuousRankLatticesAndFiltrations and its Part II, at their Layer 1–8 headings. No second owner exists, so nothing was removed.
  - Several hits share only a name with this roadmap's objects:
    - the polynomial grid lemma of NilpotentLieHeightsAndFiltrations and SubspaceTheorem;
    - the theta-lift row tower of the RiemannHypothesisForDirichletLFunctions family;
    - the degree defect of a bundle map in VectorBundlesAndIsocrystals;
    - the word functionals of RandomMatrices.
  - ArakelovDegreesOnArithmeticGaussianGeometries (Scope and ownership) lists the degree calculus, changed integral structures, preimages, the filtration-height estimates and the asymptotic place as outside it.
- **Ownership of the Layer 1 statements.** These are stated here, each with a sentence saying where it belongs. Their natural owners are open pull requests, and the rule for those is to state the statement here.
  - At its head, ContinuousRankLatticesAndFiltrationsPartII has no near-maximiser lemma (its "near-maximisers" are slope maximisers in Layer 10), no m-set projection bound and no halving.
  - Its Scope and ownership lists "a comparison of the ultralimit of the cones 𝔉(L_i) with the cone 𝔉 of the ultraproduct lattice", which 1.6 states, among what neither it nor its base states.
  - ContinuousRankLatticesAndFiltrations §8.2 has exact superadditivity only, not the approximate grid lemma 1.1.
  - The unimodal Riemann-sum lemma 5.1 has no owner, in Mathlib or in a roadmap; a grep for "unimodal" found only combinatorial uses.

## Fixes made on the upstream reviewer's read

1. **Package review, C01 remainder.** The bound of 3.4(a) is stated against the integral degree defect δ(S, t) of 2.1, but its *Needs:* line listed only 3.1–3.3. 2.1 is added there and to the Layer 3 Dependencies sentence. The other three needs lines named in C01 (3.2, 8.1, 8.2) had already been repaired in the package.
2. **Package review, N01.** The 5.2 locator now says what BSF/DoubleFactorialLePow.lean is cited for: the even moments of the standard Gaussian law by double factorials. The description is the one the package review gives after reading that file.
3. **Package review, N02** (docstring lines over 100 characters) and **C02** (involution and permutation in 7.1) were already fixed in the package; I confirmed both.
4. **2.1, Check "A line".** "For an integer q ≠ 0" is added. At q = 0 the comparison with log abs(q) is meaningless, and ArakelovDegreesOnArithmeticGaussianGeometries §2.3 gives a different pair (m, z) for v = (0, 1).
5. **Boundaries, "Hermitian slopes".** The text read "§§1.4, 1.5 and 2.4 state the counterparts of 2.2, 2.3 and 2.5", which pairs them in the wrong order. At the head of SlopesOfHermitianVectorBundles, §1.4 is degrees along a linear map, §1.5 supermodularity of the degree and §2.4 Bost's slope inequality. The sentence now pairs §1.4 and §2.4 with the bounds 2.2 and 2.3, and §1.5 with the join inequality 2.5.
6. **1.5(a)** now cites Mathlib, as described above.

The README was already in the upstream order:
- `**Summary.**` overview, 497 words, followed by `## How to read the build`;
- Conventions, Layers 1–8 each ending with Examples and Dependencies, Downstream consumers;
- Scope and ownership, Exact supplier contracts, References.

No reordering was needed. `metadata.toml` gained `core = true`, since this is number theory, as for part I of the family.

## Supplier citations checked at the heads

I printed the headings of every cited roadmap at its head and confirmed that each cited section exists with the subject used. These are part I (rev of its open pull request), ArithmeticGaussianGeometriesPartII, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations and its Part II, EntropyProfilesAndGaussianModels and its Part II, RealisationOfMatrixRankFunctionals, CATZeroSpaces on main and ArakelovGeometryAndAbelianHeights on main. Then I read the text of the sections whose content a claim depends on.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1, 2.2, 2.5, 3.1 | ArakelovDegreesOnArithmeticGaussianGeometries §§2.1, 2.2 | head | yes | (D1)–(D8); deg 0 = deg W^ι = 0, products, −log 2 ≤ −h(rank U) ≤ deg U ≤ 0 |
| Checks of 2.1–2.6, 8.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.3 | head | yes | −log(m/d) − z·log 2 ≤ deg(v·W) ≤ −log(m/d) + n·log 2, so for (q, 1) within 2·log 2 of −log abs(q) |
| 2.1, 2.5, 6.1 | ArakelovDegreesOnArithmeticGaussianGeometries §1.4 | head | yes | global calculus; jdef = gdef([1 \| 1], S ⊕ S′); Checks jdef(W ⊕ 0, (1, ℓ)W) = log ℓ and gdef(pr, v·W) = log abs(q) |
| 1.5 | ContinuousRankLatticesAndFiltrationsPartII §5.3 | head | yes | A closed convex nonempty, B nonempty, C ⊇ proj_A(B): d(y, C)² ≤ d(y, A)² + d(y, B)² |
| 7.1 | ContinuousRankLatticesAndFiltrationsPartII §§2.1, 2.3 | head | yes | 2.1(a) isometries, 2.1(b) decreasing directed families, 2.3(b) fixed point within r |
| 1.2, Conventions | ContinuousRankLatticesAndFiltrations §3.3 | head | yes | dilation, truncation at A, discretisation with value x_(θ + δ⌈(a − θ)/δ⌉) |
| 3.2, 3.3, 3.4, 6.4 | LatticeSystemsWithRealScalingAndPlaces §§12.3, 13.2, 13.5 | head | yes | b_y(o) = 0, ‖y°‖-Lipschitz, the mixed bound (c); h(S, o) = 0, h(o^ι, n) = card ι·ind n; b_y(n) = ∫ h(r(y_β), n) dβ for finite-step y and ind n = 0 |
| 8.1 | RealisationOfMatrixRankFunctionals §9.1 | head | yes | (s1)–(s4), (r1)–(r8), twelve axioms; model example r_φ((1), (x₀)) = max(0, φ + x₀) |
| 1.5 | CATZeroSpaces §3.3 | main | yes | unique nearest point in a complete convex set |
| 3.2, 2.4, 6.1 | ArithmeticGaussianGeometries §2.1 | board design | yes | (R1)–(R4), (a) meets and kernels, (d) r(W^ι) = o^ι at mass 1 |
| 8.2 | RealisationOfMatrixRankFunctionalsPartII §§4.2, 5.3 | board design | yes | actions from dense generation; symmetries of closed realisations, giving actions on X by isometries fixing o |
| Scope (comparison) | SlopesOfHermitianVectorBundles §§1.4, 1.5, 2.4 | multi-roadmap pull request head | comparison only | degrees along a map, supermodularity, slope inequality |

## Adversarial mathematics pass

Every value below was computed. The κ and constant values come from a scratch script (midpoint rule on [−12, 12] with 2·10⁵ cells). The grid lemma was brute-forced on the subspace lattices of 𝔽₂² and 𝔽₂³.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions λ | m = 0, 1, 2 | λ(0) = 0, λ(1) = log 2, λ(2) = 2·log 4 = 4·log 2; m·log(1 + m) ≤ m·log(2m) since 1 + m ≤ 2m for m ≥ 1 | true | — |
| Conventions den, m_p, ht | (1/2 1/3); e = 1; p = (2, −3) | den = 6, 6t = (3 2); m_p = (−p₁, p₂)ᵀ, the coefficients of (p₂X − p₁)·a₀; ht = log 3 | true | — |
| Conventions disc, trunc | const_(1/2), δ = 1, θ = 0 and θ = 1/2; trunc₁(const₅) | disc_(1,0): ⊤ iff ⌈a⌉ ≤ 1/2 iff a ≤ 0, giving const_0; disc_(1,1/2): ⊤ iff a ≤ 1/2, giving const_(1/2); trunc₁(const₅) = const₁ | true | — |
| 1.1 grid lemma | chain [0, 1], r = q = 1; K² with χ = −val²; r = 0; random χ on subspace lattices of 𝔽₂² (r ≤ 3) and 𝔽₂³ (r ≤ 2), e the least admissible error | chain: left 1.1, right 0.5 + 0.4 + 0.2 + 0 = 1.1. K²: e = 1/2, left −1/2, right −1, error 2·2·(1/2) = 2, so −5/2 ≤ −1. r = 0: −e ≤ 0 with e ≥ 0 from a = b = ⊥. Brute force: no counterexample; minimal slack 0 (𝔽₂²) and 1.38 (𝔽₂³) | true | — |
| 1.2(b), (e) | 1_(ℓ₁) ∗ 1_(ℓ₂) in K²; 1_ℓ | value at 1: (⊤ ⊓ ⊥) ⊔ (⊤ ⊓ ℓ₂) ⊔ (ℓ₁ ⊓ ⊤) = K²; at 2: 0; so const₁, and m adds 1/2 + 1/2 = 1. Rank measure (δ₀ + δ₁)/2, variance 1/4, ‖y°‖ = 1/2 ≤ 1 | true | — |
| 1.3 halves | w = const₀; w = 1_S on grid (1, 2); w = const₁ with y, z the two lines | u₁ = u₂ = const₀; u₁ = const₀, u₂ = 1_S; u₁ = const₀, u₂ = const₁. (c): d(1_(ℓ₁), 1_(ℓ₂))² = 2∫₀¹(1 − r) dr = 1, right side (1/4 + 1/4)/2 − 1/4 + 3 = 3 ≥ 0 | true | — |
| 1.4 near-maximisers | Ψ = −Λy²/2 | (Ψ(y) + Ψ(z))/2 + Λ(y − z)²/8 = −Λ(y + z)²/8 = Ψ((y + z)/2); near-maximiser has Λy²/2 ≤ ε, and 2·abs(y) ≤ 2√2·(ε/Λ)^(1/2) ≤ 4·(ε/Λ)^(1/2). (c): t² ≤ 2(a/Λ)t + 16ε/Λ gives t ≤ 2a/Λ + 4(ε/Λ)^(1/2) | true | — |
| 1.5 compatible projections | coordinate subspaces of ℝ³, p = (1, 1, 1), m = 2 and m = 3; two lines at angle θ | 2 ≤ 1 + 1 and 3 ≤ 1 + 1 + 1; for the lines, abs(p)² against 2·abs(p)²·sin²(θ/2), which fails for θ < π/2 | true | (a) cites Mathlib |
| 1.6 ultraproduct limits | const₀; const_(lam_J); const_(−1/(J+1)) with nonprincipal 𝒰; const_J | cls = const₀; cls = const₁ and m/lam_J = val(⊤); cls = const₀ and m = −1/(J+1) → 0; meet ⊤ at every level, not L² | true | — |
| 2.1 calculus | (q); (1/2); v = (q, 1)ᵀ with s = (1 0); p = diag(2, 1) | δ(W, (q)) = log abs(q); δ_ℚ(W, (1/2)) = −log 2; cocycle log abs(q) + 0 = −deg L_q + δ(L_q, s), and δ(L_q, s) = deg L_q + gdef = deg L_q + log abs(q); δ_ℚ(W², diag(2, 1)) = log 2 = log abs(det p). Cocycle degree terms checked symbolically: both sides equal deg S − deg(S ∩ ker t) − deg(stS) − deg(tS ∩ ker s) | true | q ≠ 0 added to a Check |
| 2.2 axioms | g = (q); X = W ⊕ W; X = L_q; t = (1/2), N = 1/2 | log abs(q) ≤ log abs(q) + log 2; 0 ≤ 2·log 2; deg L_q ≤ −log abs(q) + 2·log 2; −log 2 ≤ −log 2 + log 2 | true | — |
| 2.3 left inverses | t = (1/q), s = (q), M = q against the variant M = 1/q | −log q − 8·log 2 ≤ −log q, true; variant log q − 8·log 2 ≤ −log q fails iff q > 16 (λ(2) = 4·log 2). Route constant: card κ·log(1 + card ι) + card ι·log 2 + n·log 2 ≤ n·log(2n) + n·log 2 ≤ 2λ(n) | true | — |
| 2.4 joins and raising | G = [[1, −g], [0, 1]] on K₀; E = diag(1, x⁻¹); lines ι = ι′ = 1, x = q | G(x, x′) = (x − gx′, x′) lies in K, since t(x − gx′) + t′x′ = (t′ − tg)x′ = 0, and G is onto. At lines: left ≤ log abs(q) + 2·log 2, right ≥ log abs(q) + 4·log 2 | true | — |
| 2.5 join inequality | S = S′; S = W ⊕ 0, S′ = (1, ℓ)W | cost(g) = card ι·log 6, log 6 + 2·log 2 = log 24 ≈ 3.178 < 4; 0 + deg S′ + log ℓ − 2·log 24 ≤ 2·log 2 − 2·log 24 < 0 | true | — |
| 2.6 linear form | e = 1, p = (0, 1); p = (q, 1); p ↦ 2p | 0 = 0; within 2·log 2 of log abs(q); both sides move by log 2. Division matrix: p₂^e·a_(e−1−k) = Σ_i p₁^i p₂^(e−1−i) g_(e−k+i), entries ≤ abs(p₂)^(e−1) when abs(p₁) ≤ abs(p₂) | true | — |
| 2.7 row towers | R = 0; R = 1; z = 1_U | R = 0: both sides 0. R = 1: 6·5·log 10 = 69.08 ≤ 120·log 2 = 83.18, and (2R)⁴ ≥ 8R + 2 for R ≥ 1. m(1_U) = (1 + rank U) − 1 = rank U | true | — |
| 3.1 filtration heights | 1_U, trunc_(1/2); disc of 1_U with δ = 2, θ = 0 and θ = 1 | −deg(U)/2 < −deg U; θ = 0 gives const₀ with D = 0, θ = 1 gives D = −2·deg U; the average over θ is −deg U = D(y) | true | — |
| 3.2, 3.3 local heights | n = shift_c(o); n_ℓ = shift_c(o_ℓ), c ≠ 0 | h(W, shift_c o) = h(W, o) + c·lr(W) = c, by LatticeSystemsWithRealScalingAndPlaces §13.2(b); deg_ν(W) = c·log ℓ ≠ 0 while D_ν(const₀) = 0, so (a) diverges over a ≤ 0 | true | — |
| 3.4 pairing bound | trivial change; const_c; z = shift_c(y) | −D(y) ≤ 0; b_(const_c) = 0 since its centred ray is constant at o; z° = y°, both sides 0 | true | 2.1 added to *Needs:* |
| 4.1, 4.2 preimages | Λ = W^κ; t = 0; t = (q) with P dividing q, Λ = 0 | E·o^(ι⊔κ) = t·o^ι − o^κ = o^κ, so the defect is 0 and the claim is −card κ·log N − 3λ ≤ 0; rel(r(Λ), −r(Λ)) = 0; left side 1 − 0 = 1, right side rel(o_P, q·o_P) = v_P(q) ≥ 1 | true | — |
| 5.1 Riemann sums | tent of width η < 1 with δ = 1, θ = 0; indicator of [−1/2, 1/2] with θ = 1/2 | 1 ≤ η/2 + 1, and without the term 1 ≤ η/2 fails; 2 = 1 + 1 | true | — |
| 5.2 κ and constants | numerical integral; x = zero; δ = A = 1, θ = 1/2 | κ = 1.80639, 2h(P(Z ≥ 1)) = 0.87487 ≥ log 2 = 0.693, upper 2·log 2 + 4√3 = 8.3145, (3 + 4√3)π = 31.190; disc(const₀) = const_c with c = θ − δ⌈θ/δ⌉ = −1/2, T = const_(−1/2), D = 0. Tail bound: q·log(1/q) + q ≤ 2√q, since 2s·log(1/s) + s ≤ 2/e + 1 < 2 | true | — |
| 6.1, 6.2 box defects | nested pairs; finite-length model with r = id; one cell R = δ; χ ≡ 1 off 0 | every term 0; dim(S + S′) + dim(S ∩ S′) identity for both pairs; δ·2^q·(q + 1) = 4δ ≤ 24·δ·log 2 = 16.6δ, and in general 12 + 5.77·ln x ≤ 16.64 + 24·ln x for x = R/δ ≥ 1; e = 1 and divergent integrals | true | — |
| 6.3 box-sum inequality | constants | 24·log 24 = 76.273 < 96 | true | — |
| 6.4 local form | y = const₀ | b_z(n) − sci ≤ b_z(n), with sci ≥ 0 | true | — |
| 7.2, 7.3 | y = z = const₀; B = 1 | −ε₀ ≤ 0; I_(s̄∖{0}) = ∅, and the pairwise disjoint I_i make ⋂_i I_(s̄∖{i}) = ∅; d(y, const_γ)² = ‖y°‖² + (m(y) − γ)² | true | — |
| 7.4 invariance estimate | B = 0; a ≤ 1 or R = 0; main case; constants | no map from the primes to Fin 0. Small cases: B·R ≤ 2·B^(3/2)·R·(1/2). Main case: Bat ≤ βaϱ + 4√2·√(uv) ≤ 2βaϱ + 8β²ε with u = βaϱ, v = β²ε; 2RN ≤ 6(RBa)² ≤ (2 + RBa)⁴ (6 ≤ 81 at RBa = 1); 3β + 13.5β²R ≤ 16.5β²R ≤ 33β²R·log 3. 18·24·log 24 + 33 = 1405.92 < 1761 = 18·96 + 33; 3B^(3/4) < B iff B > 81, 5B^(3/4) < B iff B > 625 | true | — |
| 8.1 base word | φ ≤ 0 and φ > 0; κ empty | δ(W², [1 \| e]) within 2·log 2 of log e = −φ·s_J + O(1), so r = 0; δ_ℚ(W², [1 \| 1/E]) = δ(W², [E \| 1]) − log E = O(1), so r = φ; r = max(0, φ). κ empty: card ρ·φ − card ρ·φ = 0 | true | — |
| Lean 1.1, 5.2, 6.3, 7.4 | elaborated types (the `#check` pass) | hypotheses and conclusions match the README word for word: δ > 0, A ≥ 0, 0 < δ ≤ R, C′ ≥ 24·log 24, C′ ≥ 18·(24·log 24) + 33, n_ℓ of log index 0 | true | — |

## Unresolved, for the worker

- ArithmeticGaussianGeometries §2.1 and RealisationOfMatrixRankFunctionalsPartII §§4.2, 5.3 are read in accepted board designs. Their numbers may move when those roadmaps are packaged, and the citations should be resolved again then.
- SlopesOfHermitianVectorBundles appears only in a comparison sentence under "Boundaries with neighbours". It is a folder of a multi-roadmap pull request and is not in the merge order. If the worker prefers no mention of a roadmap off main and off the merge order, that sentence can be dropped without loss.
- The Downstream consumers name roadmaps at the board stage. HeightsOfFilteredBinaryForms, HeightsOfFilteredBinaryFormsPartII and PrimePowerFiltrationSystems have board packages. PrimePowerFiltrationSystemsPartII, RankDimensionComparisonAndPrimeVanishingPartIII and FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (and its Part II) are not on the board yet. The section says "planned to use", as in part I.
- Ownership against open pull requests was checked on all 50 listed checkouts and, through `roadmaps grep`, on every open roadmap head.
- No text read during the job asked me to do anything outside the brief. `scratch/board-packages-index.txt` describes how to read board packages with `gh api`; I did not use it.


Pull request: #7271 (roadmap/arakelov-degrees-on-arithmetic-gaussian-geometries-part-ii at c6640fa)

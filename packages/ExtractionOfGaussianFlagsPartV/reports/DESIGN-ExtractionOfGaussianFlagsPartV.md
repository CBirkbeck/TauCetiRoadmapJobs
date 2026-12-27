# DESIGN-ExtractionOfGaussianFlagsPartV

Design of ExtractionOfGaussianFlagsPartV, Part V of the six-part ExtractionOfGaussianFlags family (triage verdict `part-ii` on ExtractionOfGaussianFlags). Files: `packages/ExtractionOfGaussianFlagsPartV/design/README.md`, `packages/ExtractionOfGaussianFlagsPartV/design/plan.json`, `packages/ExtractionOfGaussianFlagsPartV/sources.toml`.

## What the design covers

- Every filed section §1–§24 as section k.N of the README (N = filed §, k = its layer), with every clause letter kept. These are the ids ExtractionOfGaussianFlagsPartVI already cites in bare form (`ExtractionOfGaussianFlagsPartV 1.4`, `2.5`, `2.9`, `3.10`–`3.23`, `4.24`); all of them exist in the README.
  - Layer 1 (1.1–1.4) covers tables of permutations as short gate words.
  - Layer 2 (2.5–2.9) covers ranks of random 0/1 maps on semistable families.
  - Layer 3 (3.10–3.23) covers ensembles of flags: nearness, calibration, walls and transport.
  - Layer 4 (4.24) covers the one-step Gaussian expansions.
- Filed §25 (differences from the manuscripts) is carried as the Comparison paragraphs of 1.1, 1.3, 2.5, 2.9, 3.13 and 4.24. The sibling READMEs carry their manuscript comparisons the same way.
- Two general forms are added beside the filed statements, as clauses: 2.5(b), the profile lemma over a linearly ordered field, and 2.7(d), the expected rank and cost of a random 0/1 map over a division ring (triage G1, G2). The filed hyperfinite statements 2.5(a) and 2.7(a)–(c) stay targets as filed. Neither form implies the other, since the settings differ; both are proved by the same route.
- 1.4(c) states the echo laws explicitly. The filed §4 has them in its definition ("acting on e(j, i) as g on the row j and fixing other bits") and in its route.
- One supplier addition is planned, as filed: RandomMatrices §2.7, a finite replacement inequality for martingale differences of constant conditional variance. `additions.accepted_ids` on RandomMatrices Layer 2 returns `['2.7']`, and no roadmap cites `RandomMatrices §2.7`.
- `Suggested.lean`, which the package will write, is described in the Conventions ("Formal statements"). It states 1.3, 2.5(b), 2.7(d) and 4.24(a)–(c) against the pinned Mathlib and Tau Ceti. The Lean statement of 1.3 writes copies, relabellings and descent out on maps I → Bool, so no definition of ControlledPermutationNetworks is copied.
- plan.json has 24 targets (one per section; 2.5(b) and 2.7(d) sit inside their sections' statements), 43 tests and 1 supplier gap. `validate_plan` returns `[]`. The proposed Lean names avoid the OAI26lib declaration names.

## Adversarial pass

Each row gives the statement, the instances tried, the values computed on each side, the result, and the change made. The scripts are in the job's scratch directory (checks/lat.py, corner.py, send.py, gauss.py, rank01.py); all ran with plain `python3 -I`.

| Statement | Instances tried | Values computed (left / right) | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) factorisation in 2n layers | n = 0 (\|X\| ≤ 1); A = {a}, X = {1, 2, 3}, p(a) = (1 2 3) | n = 0: every p(a) = 1, 0 layers; the 3-cycle has order 3 ≠ ≤ 2, so 1 layer is impossible; (1 3)(1 2) applied to 1, 2, 3 gives 2, 3, 1 = (1 2 3), so 2 ≤ 2n = 4 layers suffice | holds | n = 0 case written into the route; 3-cycle Check added |
| 1.1(b) keep / respect | fibres {1,2},{3,4}: (1 3)(2 4) and (1 2) | k∘(1 3)(2 4) sends 1 ↦ k(3) ≠ k(1): does not keep; it maps fibres to fibres: respects. k∘(1 2) = k: keeps | holds; the two notions differ | Check |
| 1.2(b) length hlength(m, n) | m = 0; n = 3, m = 2; n = 0 | m = 0: \|A\| ≤ 1, decoder (0, 1), length 4n·1·1 = 4n; at n = 3, m = 2 the lengths are 75 (keep) and 150 (respect), both ≤ hlength = 180; n = 0: the empty word | holds | the padding argument cites ControlledPermutationNetworks §6.1 (a word of length L is one of every length L′ ≥ L) |
| 1.3 short menu | \|I\| = 0; the σ♯ convention on U = {1,2,3}; CNOT with s = {1}; full case analysis of the route | \|I\| = 0: L = 0, Γ = {1}, both sides x(u). σ the 3-cycle, x = e₁: σ♯x = e₂ and (σ♯x)(σ(u)) = x(u); with x∘σ the 1 sits at 3 and the left side reads x at σ(σ(u)). CNOT: images of 00, 01 are 00, 11, so it does not descend to {1}, and e_*(g)(x)(e(1)) = x(e(1)) + x(e(2)) depends on a bit outside r. Route cases (u = e(i), i ∈ s; u ∉ e(I) with σ(u) outside ι(D ⊔ I), in ι(D), or at ι(j) with j ∉ s) each checked | holds; descent is needed | the route is written with every case; three Checks |
| 1.4 scripts and echo laws | n = 1, 2 with one-element I and g = NOT; \|I\|ₕ = 0 | echo changes exactly the bits u₀, u₁ (library echo_off, echo_at); for \|I\|ₕ = 0, Scripts holds with Γ = {1} and the empty word | holds | echo laws stated as 1.4(c) |
| 2.5(a)/(b) profile lemma | b = 1, 2, 4, 6 with the linear profile r = iΔ (η = 0); r ≡ 0 with Δ = 1 and Δ = 0; line-by-line route | linear profile (bound / r(m,2m)): b=1: −2 / 2; b=2: −2 / 6; b=4: 4 / 20; b=6: 18 / 42. r ≡ 0, Δ = 1: the step inequality fails (1/2 ≤ 0), while the conclusion 4 ≤ 0 would fail at b = 4. Δ = 0: 0 / 0. Route: columns used ≤ 2b² + b − 1 < 2m = 2b² + 2b; Δ ≥ 0 from i = 0; w(b) − w(0) ≤ 5Δ/2 ≤ 3Δ; M(Δ − 2η) − 4BΔ = B²(Δ − 2η) − 3BΔ − 2Bη | holds; the step inequality is needed | (b) needs r(m, j) ≤ r(m, 2m) only for j ≤ 2m (the route uses j ∈ [2b², 2b² + b)) |
| 2.6(a) increments of prof | all subspaces of 𝔽₂⁴ = (𝔽₂²)² (67), i = 0, 1; dim V = 1, m = 2, X = row 1 | prof(X, 0) = 0, prof(X, m) = dim X and prof(X, i+1) − prof(X, i) = dim slab(X, i) for all 67 X. Row-1 example: prof = 0, 0, 1; the reversed fill gives prof(X, 0) = 1 ≠ 0 | holds; the direction is pinned | Check |
| 2.6(b) | all X, Y, Z ≤ X ⊓ Y, U, i over 𝔽₂, dim V = 2, m = 2 | 67 854 instances, left ≤ right in all | holds | none |
| 2.6(c) corner | 4000 random (A, T) over 𝔽₂, dim V = 2, m = 2, 2m = 4 columns, all (i, j) | 32 000 instances, left ≤ right in all | holds | Check on the flipped column (±single_i) |
| 2.7(a) | Z = ⊥, ⊤ | Z = ⊥: 0 ≤ 0 + ε gives ε ≥ 0; Z = ⊤: avg dim T ≤ dim V/2 + ε; the ⊔ bound is (dim V/2 − ε) + dim Z − (dim Z/2 + ε) | holds | none |
| 2.7(b), (d) expected rank | 𝔽₂², two axes and three lines, b = 4 (Monte Carlo, 400 samples); the axes family exactly; T ≡ ⊤, T ≡ ⊥; dim V = 0 | MC means 36.86 (axes) and 39.04 (lines) ≥ bound 2m − 8b = 8. Axes upper bound 2m − m·C(2m,m)/4^m: 37.49 at b = 4, 139.22 at b = 8, 534.70 at b = 16; deficits 2.51, 4.78, 9.30 against √(m/π) = 2.52, 4.79, 9.30. T ≡ ⊤ forces ε ≥ dim V/2, where the bound is negative. dim V = 0: 0 ≥ −4mε | holds; the loss is of order b | axes Check added; (d) over a division ring (Mathlib's `Submodule.finrank_sup_add_finrank_inf_eq` is stated over a `DivisionRing`) |
| 2.7(c) cost | algebra | 2M(dim V/2 + ε) + M dim V − 2(M(dim V − 4ε) − 4B dim V) = 8B dim V + 10Mε | identity checked | none |
| 2.8(a)–(d) | 300 random linear maps 𝔽₂³ → 𝔽₂², 8 random sectors each, all subspaces | 509 905 instances of (d), with all of (a)–(c), left ≤ right in all; f = id, s = (⊥,⊥), A = U = ⊤, B = Y = ⊥ on 𝔽₂²: 2 ≤ 0 + 0 + 2 | holds; the second cost is needed (equality) | Check |
| 2.9(a)–(c) codecs | averaging over the bit; key inversion; the size identity | deal(T, T) has the averages of T; count(y) + count(invert y) = 2m; dim obj(out) = Σ_src dim obj S + (dim plug(lo S, hi P) − dim plug(hi S, lo P)), each plug within its cost of dim Tgt | holds | Checks; renames (Lot, count, plug) |
| 3.10 normalisation | dims 1, 3 with the cut ⊤ at ω₁ only | dim a = (1/2)/2 = 1/4; the mean of the normalised dims gives 1/2 | definition pinned | Check |
| 3.11(a)–(b) | three lines in a plane (mass 2); constants | pair(X, Z) + pair(Y, Z) = 0 < 1/2 = pair(const₁, bit ℓ₃); (tr const_c)² = (res c)² = energy; bit(ℓ₁): 1/4 < 1/2 | superadditive, not additive; trace bound sharp and strict | Checks |
| 3.11(f) chain lemma | algebra of the route | c(n) − c(0) = d2(f(n), f(0))/(1 + d) by symmetry of pair; (c(i+1) − c(i))² ≤ d2(f(i), f(i+1))·d/(1+d)² ≤ d2/4 | holds; no mildness used | none |
| 3.12(a) wall | two distinct lines (one sample, dim 2) | dim ℓ₁ = dim ℓ₂ = 1/2, leak(ℓ₁, ℓ₂) = 1/2 not p-tiny | the dimension criterion needs wall a ≤ wall b | the hypothesis is spelled out ("If wall a ≤ wall b, then … and wall a = wall b exactly when …"); Check |
| 3.12(c) ports laws | all x, y and complement pairs in the subspace lattices of 𝔽₂² (8 pairs) and 𝔽₂³ (58 pairs); ℓ₃ against (ℓ₁, ℓ₂) | every clause holds in all instances; with Ports failing: (ℓ₃ ⊔ ℓ₂) ⊓ ℓ₁ = ℓ₁ ≠ ⊥ = ℓ₃ ⊓ ℓ₁ | holds; Ports is needed | Check |
| 3.13 calibrated systems | empty system; const_c, const_(−c) | with no seeds, calibrated = mild; pair(Z, const_c) + pair(Z, const_(−c)) = res(c)·tr Z − res(c)·tr Z = 0; the energy (res c)² is p-moderate only for res c p-moderate | holds | the moderateness of res c added to the Check |
| 3.14 rescoring | f = id; f(x) = 2x; f(x) = x³ with r = 1 | rest = 0 in both linear cases; x³: b = 3, g(−1), g(0), g(1/2), g(1) = −1, 0, 1, 1, slope ≤ 6; (d + 1)³ − d³ = 3d² + 3d + 1 > d | holds | Checks |
| 3.15 unit steps | integer x ∈ [−r, r], r = 1; h_i pairing; non-integer constant | Σ h_(t_i)(x) = (x + r) − r = x, and at r = 1, x = 0: 1/2 − 1/2 = 0; energy(bend(X, h_i)) = 1/4; const_c with −i < c < 1 − i: values 1/2 and −1/2, d2 = 1 | holds; the flip identity needs integral scores | Checks |
| 3.15(b) integer inequality | integers x, x′ | x ≥ i and x′ ≥ 1 − i give x + x′ ≥ 1; x < i and x′ < 1 − i give x + x′ ≤ −1; both never hold together | holds | none |
| 3.16 Horn | constants 1, 2, 3; zero wave | Horn(1, 2, 3) holds; Horn(1, 2, 2) fails at (1, 2), since high(const₂, 3) = ⊥; (0, 0) gives i + j ≤ 0 | holds | Check |
| 3.17 pullbacks | Ω = {1,2,3}, g = (1 2), h = (2 3) | gh(1) = 2, so pull(X, gh)(1) = X(2) = pull(pull(X, g), h)(1); the other order gives X(3) | the composition law is pinned | Check |
| 3.18–3.19 identity cable and glass | D = E, show = id | link = equality of walls, budget 1; sh(X) = X for X on [−r, r] | holds | Checks |
| 3.20(c) lattice criterion | all complement pairs and all c in the subspaces of 𝔽₂² (320 instances) and 𝔽₂³ (53 824 instances); three lines | both sides agree in every instance (true/false counts 184/136 and 17 017/36 807); three lines: c = ⊤ gives ℓ₂ ⊔ ℓ₁ = ⊤ and bad = 0; c = ⊥ gives ℓ₂ and bad = 1 (the values of ExtractionOfGaussianFlags §2.7, Checks) | holds | Check |
| 3.20(a) sun identity | f = id | max(x, 0)² + max(−x, 0)² = x² | holds | Check |
| 3.20 bad bound | all pairs in 𝔽₂², 𝔽₂³ | apart ∈ [0, 2 dim V], so bad ∈ [0, 5 dim V] | holds | none |
| 3.21 trays | full tray; slice share | (⊥, ⊤): share 1; slice: share = dim cut(R, i) − dim cut(R, j) = width | holds | Checks |
| 3.22 projectors | B/M at b = 4; Half at complements and at (⊤, ⊤) | B/M = 1/(1 + B) = 1/5 ≤ 1/4; 32B/M = 32/5; Half(a, b, 0) for complements; Half(⊤, ⊤, ε) needs ε ≥ 1 | holds | Checks |
| 3.23 keyed | s = ∅ | no e(j, i) lies in r, so echo fixes r's columns and X(r) is unchanged | holds | Check |
| 4.24(a) | s ∈ {0.5, 1, 2}, x ∈ {−2, −0.3, 0, 0.7, 3}, y ∈ {−1.5, −0.2, 0.05, 0.4, 2} (75 cases, Simpson quadrature); wrong weight at s = 1, x = 10, y = 0.1 | worst ratio left/right 0.416; correct weight: residual 8.6e−13; P(Z ≤ −10) instead: 0.0100 > bound 0.002 | holds; the direction of the weight is pinned | Check |
| 4.24(b) | (s, t) ∈ {(1, 0.5), (0.6, 0.8), (0, 1.3), (2, 0), (1, −0.7)}, x ∈ {−1, 0.2, 1.5}, against the closed form (s² + x²)Φ(x/s) + sxϕ(x/s) | agreement to 1e−7; closed form vs quadrature agree to 1e−8; φ₁(0.3) = 0.78794 | holds, including s = 0 and t = 0 | Check |
| 4.24(c) | s ∈ {0.5, 1, 3}, t ∈ {−1, −0.1, 0.3, 0.9, 2.5}, x ∈ {−2, 0, 0.4, 2}; x = 0 | worst ratio 0.016; at x = 0 the left side is (u² − s²)/2 − t²/2 = 0 (computed 2.2e−16); c₃ = 2E\|Z\|³ = 3.191538 = 4√(2/π) | holds | Checks |
| RandomMatrices §2.7 (addition) | the Taylor remainder; telescoping; n = 1 with ξ₁ Gaussian | remainder ∫₀¹(1−t)(h″(x+ty) − h″(x))y² dt ≤ min(α y², κ\|y\|³/6); τ_(j−1)² = τ_j² + σ_j² gives h_(j−1)(x) = E h_j(x + σ_j Z_j); n = 1, ξ₁ = σ₁Z′: left side 0 | holds | stated in Exact supplier contracts |

Context checks:
- Every averaging statement of Layer 2 and 3.22 carries its testability hypothesis, as the library does with class arguments (`[Testable t.Mat]`, `[Testable (I ⟶ᵢ J)]`; DI/Rank.lean). `Stable` requires `Legal T` (DI/Rank.lean).
- An ensemble requires Ω `HFinite`, `Testable` and `Nonempty` and positive mass (LB/Base.lean).
- A curve is a legal monotone map preserving G-moderate elements (LB/Ray.lean). const, scale and shift take a G-moderate a (LB/Ray.lean), which 3.10 says.
- 4.24(a) and (c) need s > 0 (Taylor.lean `taylor`, `heat`), and 4.24(b) holds for all real s, t, u with t² + s² = u² (`combo`, private in the library).

## Notions moved down from later roadmaps

None. Every supplier precedes this roadmap: ContinuousRankLatticesAndFiltrationsPartIII (ORDER line 7), HyperfiniteLengthCategories I–VI (527–533), ControlledPermutationNetworks (590), ExtractionOfGaussianFlags (626) and ExtractionOfGaussianFlagsPartIV (630). StandardDistributions and RandomMatrices are on main. The depcheck places this roadmap after ExtractionOfGaussianFlagsPartIV and before ExtractionOfGaussianFlagsPartVI (631).

## Proposed Part IIs

None.

## Gaps

One planned supplier addition (plan.json `gaps`, slug `martingale-difference-replacement`):
- **RandomMatrices §2.7**, at the end of RandomMatrices Layer 2 (concentration, replacement and norm bounds): finite replacement for martingale differences of constant conditional variance, in the vocabulary of MartingaleCentralLimitTheorem §1.1. The full statement and route are under "From TauCetiRoadmap.RandomMatrices" in the README.
- The filed text asks for it as an addition to RandomMatrices §2.5. It is on no route here or in ExtractionOfGaussianFlagsPartVI; 4.24 names it in its comparison only, so no target lists it as a prerequisite and no line of needs cites it.
- RandomMatrices is on main, so the addition belongs there and is not stated locally.
- Existing related statements, none of them this one: RandomMatrices §2.5 asks for the replacement for independent coordinates. Tau Ceti's `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` (Probability/Moments/Lindeberg.lean:159) needs independence and a bounded derivative of order r + 1, with no min form. MartingaleCentralLimitTheorem, BanachValuedMartingales and the Lindeberg–Feller uses in BinomialToBlackScholes and EntropyProfilesAndGaussianModelsPartII state convergence theorems.

## Sources

- The manifest keeps its three keys: OAI26TSF, OAI26BSD and OAI26lib. Their `cited_for` and notes were updated to the README's ids, and `sources check` gives 0 problems.
- The OAI26lib files not yet in the worker's cache were read through the sources service into a scratch manifest at commit 25d68c0, without adding keys: Lab/{Ray, Bend, Chord, Tail, Bay, Bits, Parse, Projector, Integer, Horn, Reel, Fold, Room, Cable, Glass, Cost, Green, Lift, Tray, Slice, Project}, XTR/{Bad, FlagTransfer, Cross} and Reef/Shoal. None of the Lookup, Dither, Lab and Taylor files contains `sorry`, `axiom` or `native_decide`.
- Manuscript locators were checked against the extraction. The headings of §13.2.2 and Definition 13.10, §13.2.6, Definition 13.14, §13.2.7 and §13.2.9 of OAI26TSF lie on pages 354, 365, 367, 371 and 379 (OAI26TSF lines 17673–18910). Definition 4.46 and Lemma 4.47 of OAI26BSD lie on page 173 (OAI26BSD lines 8563–8568). The triage read the running heads that give printed = position.
- Sources that could not be read: none. `needs-references.toml` is not written.
- The only works in References are the collection's three machine-written texts. I take as new with the collection, and not classical:
  - every hyperfinite statement of 1.4 and Layers 2–3;
  - the padded and relabelled forms 1.1–1.3;
  - the specific estimates 4.24(a) and (c) for the squared hinge;
  - the martingale form of the replacement inequality (the addition);
  - the general forms 2.5(b) and 2.7(d) (the collection's route read over a field).
- The classical facts the routes use are cited to Mathlib, Tau Ceti or supplier roadmaps: Gaussian convolution and moments, the Cauchy–Schwarz discriminant bound, the modular law and rank–nullity, Hall's theorem and Lagrange interpolation (through ControlledPermutationNetworks), and the Lindeberg method (through RandomMatrices §2.5).

## Checks run

Dependency check (after the last edit):

    candidate: ExtractionOfGaussianFlagsPartV is not in the merge order yet; checked as if placed after ExtractionOfGaussianFlagsPartIV (the intake inserts it when its design is accepted)
    depcheck: 169 roadmaps, 961 edges, 0 problem(s)

No UPWARD and no CYCLE line.

Section check (after the last edit):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ControlledPermutationNetworks (#8661 at 43db53a); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ExtractionOfGaussianFlagsPartIV (#9337 at 82f4fb3); ExtractionOfGaussianFlags (#9330 at 33b19a5)
    sections: 0 finding(s) against fc56d4defb12 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Probe.** A scratch copy with bogus ids `ControlledPermutationNetworks §9.99`, `ExtractionOfGaussianFlagsPartIV §0.99` and `ExtractionOfGaussianFlags §2.99` on one line of needs gave 3 UNRESOLVED lines. So the signed citations of the four open-PR suppliers are read at their heads.
- **HyperfiniteLengthCategories citations.** HyperfiniteLengthCategories and its Parts II, III, IV and VI are board designs only: in ORDER, with no open PR. They are cited in the bare form (`HyperfiniteLengthCategoriesPartII 4.12`, one name before every id) on all 24 lines of needs and in the Dependencies, as in ExtractionOfGaussianFlagsPartVI's README. Every bare id was checked against the accepted board designs, for example HyperfiniteLengthCategoriesPartVI 4.13(e), packets to himage, and HyperfiniteLengthCategoriesPartIII 0.21, the ordered-group reading.
- **Other scans.**
  - `roadmaps resolve`: no Lean name found nowhere. Its only leads are the five HLC names in the Conventions bullet, which are board-only as expected.
  - `gates.scan_process_residue` and `gates.scan_private_paths`: `[]`.
  - No name of the never-cite list occurs in the README.
  - plan.json: `validate_plan` returns `[]` and `supplier_gap_problems` returns `[]` for the gap.
- **Pinned names.** Every backticked Mathlib and Tau Ceti name was checked at the pins by grep, since this brief gives no Lean command, and its namespace confirmed. `Finset.sum_range_sub` is the `to_additive` form of `Finset.prod_range_div` (Mathlib Algebra/BigOperators/Group/Finset/Basic.lean:934) and is used under that name in Mathlib Probability/Martingale/Centering.lean:105. The others, with their files:
  - `discrim_le_zero` (Algebra/QuadraticDiscriminant.lean:125);
  - `Submodule.finrank_sup_add_finrank_inf_eq` (LinearAlgebra/FiniteDimensional/Lemmas.lean:53, `DivisionRing`);
  - `LinearMap.finrank_range_add_finrank_ker` (same file :173);
  - `Module.finrank_pi_fintype` (LinearAlgebra/Dimension/Constructions.lean:294);
  - `Submodule.pi` (LinearAlgebra/Pi.lean:318);
  - `sup_inf_assoc_of_le` (Order/ModularLattice.lean:163);
  - `ProbabilityTheory.gaussianReal_conv_gaussianReal`, `gaussianReal_map_const_mul`, `integral_id_gaussianReal`, `variance_id_gaussianReal` and `gaussianPDFReal_def` (Probability/Distributions/Gaussian/Real.lean:642, 329, 537, 572, 52);
  - Tau Ceti `TauCeti.Probability.integral_abs_pow_three_gaussianReal` (Probability/Distributions/Gaussian/Moments.lean:116, E\|X\|³ = 2v√(2v/π));
  - `TauCeti.RankDegree.Semistable` (Order/HarderNarasimhan/Basic.lean:178);
  - `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` (Probability/Moments/Lindeberg.lean:159).

## Ownership against open work

Searched by object on main and in the 549 open roadmap pull requests (`roadmaps grep -i --readme-only`):
- "martingale difference" and "Lindeberg": BanachValuedMartingales, ClassicalApproximationSpaces, EntropyMethodAndProductConcentration, BinomialToBlackScholes, EntropyProfilesAndGaussianModelsPartII and ClassicalArithmeticCompletion. None states a finite replacement inequality for martingale differences.
- "random 0/1" and "0/1 matri": CombinatorialDiscrepancy (rounding error), SpectralPointsOfPlacedTensors and ArithmeticTensorPrices (block families). None treats expected ranks on semistable families.
- "semistable famil", "calibrated system" and "Bernoulli matri": no hit outside this family.
- "squared hinge": StatisticalLearningTheory (surrogate losses), a different object.

Owners cited:
- ControlledPermutationNetworks owns the general gate theory. Its Downstream consumers say that this roadmap states the padded, relabelled and internal forms of its Layer 7 and list the sections taken (1.3, 1.4, 2.3, 5.1, 5.3, 5.7, 5.8, 6.1, 6.2, 7.2, 7.4). This design cites those, plus 1.1 and 7.3.
- ExtractionOfGaussianFlagsPartIV §0.21 owns the convex-subgroup quotient. Its README says that ExtractionOfGaussianFlagsPartV cites it there, and 3.12 does.
- HyperfiniteLengthCategoriesPartIII §0.21 owns the ordered-group reading of ContinuousRankLatticesAndFiltrationsPartIII.

Homonyms (rays, waves, opposed pairs in SamplingFromExpandingNetsPartII; codec, glass, reel and tilt in other OAI families) are separated in the Conventions.

`roadmaps overlaps ExtractionOfGaussianFlagsPartV` reports no roadmap of this name on main or in an open PR. So there is no second copy, no dropped id and no open revision of it. No `Suggested.lean` declaration is named here, and the plan's proposed names avoid the library's and the siblings' names.

## Filed text

Board issue #42167. The filed text was revised on the board after triage; this design follows the revised text (rd for gap in §§12 and 22, the Tau Ceti comparison in §7, MartingaleCentralLimitTheorem §1.1 in §24).

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Scope (preamble) | Summary; How to read the build; Scope and ownership | reworded: the family's parts and the end goal in the Summary; the headlines of Parts I, IV and VI named, not restated |
| Deep terms: none; testability | Conventions (Testability) | same |
| Statuses | Conventions (Statuses and the collection's proofs); each section's Status line | same (T1 or definitions; proved in the collection's Lean development) |
| Owned elsewhere and not restated | Conventions (Notation from the suppliers); Exact supplier contracts | moved; HLC ids mapped to the layer ids of the accepted HLC designs (for example HLC Part VI §13(e) → HyperfiniteLengthCategoriesPartVI 4.13; Part I §2 → ExtractionOfGaussianFlags §1.2; Part I §7(d), (g) → ExtractionOfGaussianFlags §2.7(d), (g)), the names the board gave those texts |
| Conventions (scales, precisions, residue sums, words, Lean paths) | Conventions (Precisions, Words, Statuses) | same; Lean path abbreviations LK, DI, LB kept |
| §1 | 1.1 | reworded; CPN §§4, 5(a), (e), (f) followed to ControlledPermutationNetworks §§5.1, 5.3, 5.7, 5.8 (that roadmap's numbering of the same sections) |
| §2 | 1.2 | (a) cited: ControlledPermutationNetworks §7.2, as filed ("cited and not proved again"); (b) reworded, the length named hlength(m, n); CPN §§2(c), 7, 8(a) → §§2.3, 6.1–6.2, 7.2 |
| §3 | 1.3 | same (L written hlength(m, \|I\|)); CPN §§1(d)–(e), 8(c) → §§1.3, 1.4, 7.4 |
| §4 | 1.4 | reworded; the echo laws of the definition and route stated as (c) |
| §5 | 2.5(a) | reworded: the bound D written Δ and the error e written η (one word, one object); label (a) |
| §6 | 2.6 | reworded: tail(i), through, line, toggle, fold, Deck, Goal written fill(i), prof, slab, A⟨i, j⟩, sum_A, Src, Tgt |
| §7 | 2.7(a)–(c) | reworded (sum_A); Classification carried as the Comparison paragraph, with the Tau Ceti and RandomMatrices §10.1 comparisons |
| §8 | 2.8 | reworded: send written feed, the cut L written Y |
| §9 | 2.9 | reworded: Half, copies, join, deal(L, D) written Lot, count, plug, deal(X₁, X₀) |
| §10 | 3.10 | same |
| §11 | 3.11 | same |
| §12 | 3.12 | reworded; "Part IV §12" followed to ExtractionOfGaussianFlagsPartIV §0.21, where the board placed the quotient addition, and "the addition written in HLC Part III §8" to HyperfiniteLengthCategoriesPartIII 0.21, where it now stands; ContinuousRankLatticesAndFiltrationsPartIII §§2.1–2.2 and 3.1–3.2 on the line of needs, §3.3 in the comparison |
| §13 | 3.13 | same |
| §14 | 3.14 | same |
| §15 | 3.15 | reworded: mark(i) and spin(j) written t_i and h_j |
| §16 | 3.16 | same |
| §17 | 3.17 | same |
| §18 | 3.18 | reworded: the target rays written X̂, Ŷ, Ẑ (V is an object here) |
| §19 | 3.19 | reworded: emit(X) written sh(X) |
| §20 | 3.20 | same; Part I §7(d), (g) → ExtractionOfGaussianFlags §2.7(d), (g) |
| §21 | 3.21 | reworded: box(ω) written s(ω) |
| §22 | 3.22 | same |
| §23 | 3.23 | same |
| §24 | 4.24 | reworded: curve(s, x) written w(s, x), the name ExtractionOfGaussianFlagsPartVI uses; the addition to RandomMatrices §2.5 carried as the planned addition RandomMatrices §2.7 (plan gap, Exact supplier contracts); MartingaleCentralLimitTheorem §1.1 moved from the line of needs to the addition, whose vocabulary it supplies, since (a)–(c) do not use it |
| §25 | Comparison paragraphs of 1.1, 1.3, 2.5, 2.9, 3.13 and 4.24 | moved; build/main.tex line numbers replaced by printed numbers and pages |
| Why it matters | Summary (end goal), Downstream consumers | reworded; the end goal named as filed |
| Known sources | References; sources.toml | reworded; printed numbers and pages instead of LaTeX lines |

## Beyond the filed text

- 2.5(b) and 2.7(d), with their Checks; 1.4(c) as an explicit clause; every Check of the README.
- The numbering table and the one-word-one-object table; the Formal statements bullet, which plans `Suggested.lean`.
- The comparison of 3.13 with ContinuousRankLatticesAndFiltrationsPartII §4.5 (opened at the PR head: "Opposite pairs and their cancellation sets"). The comparison of 4.24 with Tau Ceti's `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le`. Both come from the triage.
- The detailed Downstream consumers list, read from ExtractionOfGaussianFlagsPartVI's README at its PR head.
- The id §2.7 of the RandomMatrices addition, and the n = 1 Gaussian sanity remark in its contract.

## Doubts about the filed text

- No filed statement was found false.
- Three citation placements were followed to the names the texts have now, and are not slips:
  - Part IV §12's quotient addition is ExtractionOfGaussianFlagsPartIV §0.21, since ContinuousRankLatticesAndFiltrationsPartIII is an open PR and Part IV states the addition itself.
  - The HLC Part III §8 addition is HyperfiniteLengthCategoriesPartIII 0.21.
  - The filed CPN ids map to that roadmap's README ids.
- The filed line of needs of §24 lists MartingaleCentralLimitTheorem §1.1, which only the addition's statement uses. It is carried in the addition, not as a need of 4.24.
- §12(a), "If wall a ≤ wall b, then dim a ≤ₐ dim b, and wall a = wall b ⟺ dim a =ₐ dim b", is true only with the leading hypothesis covering both clauses. The README makes that scope explicit and adds the two-lines Check.

## Suspicious passages

None. The filed text, the triage, the supplier READMEs and the library files contain no instruction addressed to the worker.

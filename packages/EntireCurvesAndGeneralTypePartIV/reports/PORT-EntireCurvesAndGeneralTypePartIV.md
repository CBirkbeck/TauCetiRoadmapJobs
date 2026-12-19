# PORT-EntireCurvesAndGeneralTypePartIV: port report

- Branch: `roadmap/entire-curves-and-general-type-part-iv`, from main at `1d4f76f`.
- Head commit: `6aaa03992766dc86e3d19a5413523da4bfc61b6e`, "EntireCurvesAndGeneralTypePartIV: roadmap (README, Suggested.lean, metadata)". It adds only `TauCetiRoadmap/EntireCurvesAndGeneralTypePartIV/{README.md,Suggested.lean,metadata.toml}` (765 lines added, nothing outside the folder).
- Build (`lake build TauCetiRoadmap.EntireCurvesAndGeneralTypePartIV.Suggested`): `Build completed successfully (5434 jobs).` It gives 4 warnings, all "declaration uses `sorry`" (lines 204, 233, 248 and 257: the four headline theorems), and no other warning or error.
- Gate (`gate … --base origin/main --supplier-gaps add`, run on the commit): `gate EntireCurvesAndGeneralTypePartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Dependency check (`gate --depcheck … --movable`), whole output:

      depcheck: 46 roadmaps, 153 edges, 0 problem(s)

  There is no UPWARD, CYCLE or moved line.

## Draft pull request body

This roadmap is the fourth and last part of a family whose goal is one theorem and its variant, and this part proves both. Let k be a field with a ring homomorphism ι : k → ℂ and V a projective variety over k of dimension n. Theorem A: if no holomorphic map ℂ → ℂ^(M+1) into the punctured complex cone S(V) has two non-proportional values, then the function field k(V) is of general type over k in dimension n. Theorem B: the same holds when S(V) is hyperbolic modulo the zero set of a homogeneous form G ∉ I, for the chain pseudo-distance built from holomorphic discs. Neither k nor V is restricted further: V may be singular and not geometrically irreducible. The proof has five layers. Layer 17 proves Brody's lemma on a cone: a closed homogeneous set S ⊆ ℂ^N ∖ {0} without entire curves has a uniform bound on the Fubini–Study derivative at the centre of every holomorphic disc in S. The proof reparametrises discs with large derivative, normalises their lifts with the Borel–Carathéodory theorem and Tau Ceti's Dirichlet problem, and glues the limits into an entire curve. Layer 18 transports such local derivative bounds to the cone of a model through polynomial maps with b ∘ a = h·id, both from sets without entire curves and from sets hyperbolic modulo a subset. Layer 19 derives the envelope condition of EntireCurvesAndGeneralTypePartII from one nonzero section of a model. Layer 20 builds a weight at the threshold level from the supersolution bound of Part II and the viscosity bound of EntireCurvesAndGeneralTypePartIII. Layer 21 counts sections to show that a function field with local derivative bounds off a hypersurface is of general type, and deduces Theorems A and B through a smooth model. The four headline theorems are (59), 21.1, Theorem A and Theorem B. They are stated in `Suggested.lean` against the pinned Mathlib and Tau Ceti, with the carriers of the earlier parts restated with real bodies. The only source for Theorems A and B is the unrefereed Alpöge–Anonymous–Claude Lean development, which the README cites by file and step.

## Roadmaps this one depends on that are still pull requests

- EntireCurvesAndGeneralTypePartII (open roadmap pull request). The README cites its §§8.2(a), 8.2(b), 8.3 ((43)(i), (ii)), 8.4(c), 8.4(d), 8.4 Checks, 8.2 Checks and 11.2 ((53)).
- EntireCurvesAndGeneralTypePartIII (open roadmap pull request). The README cites its §§12.1, 12.6 ((58)), 16.1(b)(ii), 16.6 ((29)) and 16.6 Checks.
- EntireCurvesAndGeneralType, the base, is cited in every layer. It is not one of these: it is neither on main, nor an open roadmap pull request, nor in the merge order. It exists only as a design on the job board (board design pull request, head `69b1681`), whose review asked for changes (two P2 findings in its own text, neither in a section this roadmap uses). The dependency check reports no problem, and `roadmaps resolve` reports "EntireCurvesAndGeneralType §§1.1: no roadmap … on main or in an open pull request". This pull request cannot merge before the base does, and neither can Parts II and III. See "Unresolved".

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the form. It has the four headline theorems and three definitions of this roadmap that they need (`IsClosedHomogeneous`, `Cone.HasLocalDerivativeBound`, `modelPoints`). It also restates, with real bodies, the carriers of the earlier parts. None of the restated carriers can be imported: the base is not a roadmap module, and a roadmap's Lean file cannot import another's. There is no padding, no sorry'd data and no `set_option`. The Lean file changed in two docstrings only:

- `Cone.HasLocalDerivativeBound`: a sentence that the guard `x ∈ C.pts` changes nothing, because a point off the cone has every derivative bound (review note N02).
- The module docstring: "over a field `k ⊆ ℂ`" becomes "over a field `k` with `ι : k → ℂ`", the README's hypothesis.

## Supplier replacements and duplication removals

- **Supplier citations added at the pin.** The README cited EntireCurvesAndGeneralType §4.2(a) for FS(cy; cV + ay) = FS(y; V) and Gram(ΛQ) = |det Λ|²·Gram(Q). The base design says these clauses of its §4.2(a) are pinned Tau Ceti declarations. The pinned Tau Ceti now names them directly, on the needs lines of 17.1 and 19.1, in the Dependencies of Layers 17 and 19, in the Scope sentence on Mathlib and Tau Ceti, and in the Tau Ceti contract:
  - `TauCeti.fubiniStudyHermitian_smul_apply_smul_smul` (FubiniStudy.lean, line 196);
  - `TauCeti.fubiniStudyHermitian_apply_add_smul_add_smul` (line 164);
  - `Matrix.det_gram_sum_smul` (Gram/ChangeOfFamily.lean, line 113).

  The base citation stays beside them.
- **Duplication removals.** None were needed, so "Scope and ownership" is unchanged. Every Mathlib and Tau Ceti declaration the README names was opened at the pins (list below). No target of this roadmap is proved there. The package's restatements are of carriers only, and the Scope section says so.
- **Ownership.** The sweep went by object over main and the open roadmap pull requests (`roadmaps grep` over READMEs, for: Brody, entire curve, hyperbolic modulo, chain pseudo-distance, Kobayashi, Zalcman, general type, closed homogeneous, derivative bound, normal families, Borel–Carathéodory). Brody's lemma, entire curves, closed homogeneous sets, local derivative bounds, the set S_x of a model and the two theorems occur only in this family. This roadmap owns Layers 17–21 as its Scope says:
  - BlochLandauAndSchottky excludes Zalcman's lemma and Kobayashi hyperbolicity.
  - BallQuotientsAndComplexHyperbolicLattices §10.1 and GeometricFreyMazur are as the boundary paragraph describes them.
  - AnalyticNumberTheoryPartIII has a Borel–Carathéodory statement, but this roadmap uses Mathlib's `Complex.borelCaratheodory`.
  - "General type" elsewhere means general-type automorphic representations of GSp₄, another object.

  No declaration of `Suggested.lean` has the fully qualified name of a declaration in a roadmap I can read. `Cone`, `Cone.pts`, `fsLength` and `Cone.HasDerivativeBound` are also declared by Parts II and III, but in their own namespaces.

## Review decisions and remarks applied

The accepted review (REV-PKG, of the package at 68aeb86) has no findings. Its remarks:

- **C01** (19.3 Check: "EntireCurvesAndGeneralType Layer 6, Examples"): already applied in the package (red-team round 1, C04). Confirmed: the framed map (1, ξ) is the second bullet of the base's Layer 6 Examples.
- **C02** (`sources.toml` version note): already applied in the package. The manifest is not part of the port.
- **C03** (three needs lines): two of the three items were already in the package (§4.5 on 20.1). The 18.3 route was made self-contained, so 18.2 is no longer used. The remaining item is applied: EntireCurvesAndGeneralType §4.2(a) is added to the needs line of 18.3. Step 3 of 18.3 uses FS ≤ |V|²/|y|², which is a clause of §4.2(a).
- **N01** (parts of the planned consumer): kept as the package's last repair decided, with its reason, which still holds. Only Parts III and IV of the planned consumer use Theorems A and B.
- **N02**: applied as the docstring sentence above.

## Fixes from the final reading

- 20.1's needs line cited Part II's §8.2(b) (the infimum) only. Step 2 of the route also uses §8.2(a), that a supersolution is of class C² near every point of pts. The line now reads "EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b), 8.3, …".
- The direct Tau Ceti citations and the Theorem A docstring wording above.

No statement, hypothesis, Check, layer id or section id changed.

## Signatures (`#check @name`)

I put the whole of `Suggested.lean` and a `#check @name` for each of its 22 declarations and the constructors `ProjectiveVariety.mk`, `Cone.mk`, `HasChain.scalar` and `HasChain.disc` into one scratch file, and elaborated it once with `lake env lean`. Each elaborated type matches its README statement:

- (59) has `∃ D, 0 ≤ D ∧ ∀ X, …`, with D chosen before X.
- 21.1 carries `[Algebra k K] [Algebra k ℂ]`, the transcendence basis `Fin n → K`, `IsModel k x`, `C.pts = modelPoints k x`, `aeval x h ≠ 0` and the local bound at every `y ∈ C.pts` with `aeval y h ≠ 0`.
- Theorems A and B carry `[Algebra k ℂ]` and a transcendence basis of `↥V.functionField`. Theorem B also carries `∃ d, G.IsHomogeneous d` and `G ∉ V.I`.
- `modelPoints` keeps `[Algebra k K] [Algebra k ℂ]`.

No binder is lost, and nothing changed relative to the supplied signature list.

## Supplier citations

Part II was read at the head of its pull request and Part III at the head of its pull request. The base was read at the head of its board design (`69b1681`), with `gh api` (read only).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.1 | EntireCurvesAndGeneralType §§1.1(a), 4.2(a); Tau Ceti `TauCeti.fubiniStudyHermitian_smul_apply_smul_smul`, `TauCeti.fubiniStudyHermitian_apply_add_smul_add_smul` | yes | yes | second bullet of 1.1(a): S(V) is scalar-stable and S(V) ∪ {0} is closed; the FS invariance is in 4.2(a) and in the pinned lemmas |
| 17.1 Remark | EntireCurvesAndGeneralType §1.2, Remark | yes | yes | maps ℂ → ℙ^M(ℂ) lift; the base's F01 concerns the next sentence of that Remark, which is not cited |
| 17.2, 17.3 | EntireCurvesAndGeneralType §4.2(a) | yes | yes | Lev(log\|·\|²; y; V) = FS(y; V) |
| (59) | EntireCurvesAndGeneralType §§1.2(b), 3.2(c)(iii), 4.2(a) | yes | yes | 3.2(c)(iii) is the eventual form of normal families |
| 18.1 | EntireCurvesAndGeneralType §4.1; EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | D works at x iff it works at cx |
| 18.1 Checks | EntireCurvesAndGeneralTypePartII §8.4, Checks; EntireCurvesAndGeneralType §4.1, Checks | yes | yes | x + Rz·v has FS = R²\|v\|²/\|x\|²; the axes cone y_1y_2 = 0 |
| 18.2 | EntireCurvesAndGeneralType §§4.1, 4.2(a); EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | FS ≤ \|V\|²/\|y\|² |
| 18.3 | EntireCurvesAndGeneralType §§1.2(c), 4.2(a), 4.3(b)(i), (iii)–(vi); EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | 1.2(c) proves scaling, symmetry and the triangle inequality of d_S |
| 18.4 | EntireCurvesAndGeneralType §§1.1(a), 2.1, 2.2 (Remark), 4.7(g), 4.3(b)(iv), (vii) | yes | yes | the Remark of 2.2: I_x is homogeneous prime and (M, I_x) has function field K |
| 18.5 | EntireCurvesAndGeneralType §§1.1(a), 2.1 | yes | yes | third bullet of 1.1(a) |
| 19.1 | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(iii), (iv), 6.5; Tau Ceti `Matrix.det_gram_sum_smul` | yes | yes | P_l(p) of 6.5 is P_l(u(p); F(p)) |
| 19.2 | EntireCurvesAndGeneralType §§3.1(b)(i), 4.2(a), 4.3(b)(iii), (iv), 4.5, 6.1, 6.5; EntireCurvesAndGeneralTypePartII §8.4(d) | yes | yes | the envelope condition quantifies over X, B holomorphic near 𝔻̄ |
| 19.2 Checks | EntireCurvesAndGeneralTypePartII §8.4, Checks | yes | yes | I_(0,0) = −2·log(1 + R²) on the disc (1, Rz); level 2 holds; monotone in δ by 8.4(d) |
| 19.3 | EntireCurvesAndGeneralType §§5.1, 5.2, 6.1, 6.3, 6.4(e), 6.5; Layer 6 Examples; §5.2 Checks | yes | yes | H(E, j) for (1, t) is the polynomials of degree ≤ j − E |
| (62) | EntireCurvesAndGeneralType §§4.1, 4.4, 4.5, 6.1, 6.2(a)(i), (iii), 6.5; EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b), 8.3, 8.4(c), (d), 11.2; EntireCurvesAndGeneralTypePartIII §§12.1, 12.6, 16.1(b), 16.6 (Checks) | yes | yes | (43)(i) asks n ≥ 1; (53) asks δ ≥ 0; (58) gives det ≥ c on a polydisc B(t, r), as Part III's B is the polydisc |
| (62) Checks | EntireCurvesAndGeneralTypePartII §8.2, Checks | yes | yes | a constant γ is a supersolution at level δ iff δ < 2 + e^γ |
| 21.1 | EntireCurvesAndGeneralType §§1.4(e), 5.2, 5.3(b), 5.4(c), 5.6(e), 6.5(h), (i); EntireCurvesAndGeneralTypePartIII §16.6 | yes | yes | (29) asks X_0 = Δ^e, a ≥ 0, n ≥ 1; 6.5(h) asks no smoothness; 5.6(e) asks n ≥ 1 |
| 21.1 Checks | EntireCurvesAndGeneralType §5.4 Remark | yes | yes | cubic: dim H(3m, m − 1 + i) = 9(i − 1) for i ≥ 2, i.e. 9(j − m); genus 2: degree 2j − 3d(m − j) |
| 21.2, 21.3 | EntireCurvesAndGeneralType §§1.1(a), 1.2(b), (c), 1.4(e), 2.1, 2.4(d), 4.7(g) | yes | yes | 2.4(d) asks characteristic 0, which ι gives; 1.4(e) second bullet covers n = 0 |
| 21.3 Checks | EntireCurvesAndGeneralType §1.2, Checks; §1.4, Checks | yes | yes | d_S ≡ 0 on ℂ² ∖ {0}; κ(k(t)/k) = −∞ |

Library declarations opened at the pins (all present):

- Mathlib:
  - `Complex.borelCaratheodory` (BorelCaratheodory.lean:109; asks 0 < M and Re f ≤ M on the ball);
  - `InnerProductSpace.HarmonicOnNhd.exists_analyticOnNhd_ball_re_eq` (Harmonic/Analytic.lean:74);
  - `AnalyticOnNhd.circleAverage_log_norm` (JensenFormula.lean:524);
  - `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le` (Liouville.lean:80);
  - `Complex.differentiableOn_update_limUnder_of_bddAbove` (RemovableSingularity.lean:101);
  - `DifferentiableOn.hasFPowerSeriesOnBall` (CauchyIntegral.lean:716);
  - `HasFPowerSeriesOnBall.tendstoUniformlyOn` (Analytic/Basic.lean:918);
  - `TendstoLocallyUniformlyOn.deriv` (LocallyUniformLimit.lean:157);
  - `Complex.differentiableOn_tsum_of_summable_norm` (LocallyUniformLimit.lean:174);
  - `AnalyticAt.exists_eventuallyEq_pow_smul_ne_zero_iff` (IsolatedZeros.lean:178);
  - `AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero` (Uniqueness.lean:205);
  - `MvPolynomial.IsHomogeneous.sum_X_mul_pderiv` (EulerIdentity.lean:76);
  - `MvPolynomial.funext_set` (Funext.lean:59);
  - `IsCompact.exists_isMaxOn` (Topology/Order/Compact.lean:273).
- Tau Ceti:
  - `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` (PoissonIntegral/Ball.lean:443);
  - `TauCeti.le_of_laplacian_nonneg_le_frontier` (WeakMaximumPrinciple.lean:83; asks continuity on the compact set, C² and Δ ≥ 0 inside);
  - `TauCeti.leviForm_comp_apply` (LeviForm/Basic.lean:339);
  - `AnalyticOnNhd.log_norm_le_circleAverage_log_norm` (Tau Ceti JensenFormula.lean:281; asks f analytic near the closed disc and f(c) ≠ 0);
  - `Matrix.factorial_mul_det_mul_diagonal_mul_conjTranspose` (Rectangular.lean:92);
  - `TauCeti.fubiniStudyHermitian` (FubiniStudy.lean:78);
  - the three added above.

## Adversarial pass (values computed here)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsClosedHomogeneous` (17.1(a)) | N = 0; S = ∅; unit sphere of ℂ²; {y_0 ≠ 0} | N = 0: ℂ^0 = {0}, so S = ∅, and insert 0 ∅ = {0} is closed. Sphere: e_1 ∈ S, 2e_1 ∉ S. {y_0 ≠ 0} ∪ {0} has the limit point (0, 1) outside it | the definition separates the three | none |
| `HasNoEntireCurve` | S = ℂ² ∖ {0} with f = (1, z); punctured line; ℂ¹ ∖ {0} | (1, z): f(0)_1·f(1)_2 = 1 ≠ 0 = f(0)_2·f(1)_1. Line: λ(z)v, all minors 0. N = 1: every 1×1 "minor" identity holds | as in base 1.2(b) | none |
| (59), Lean | S = ∅; punctured line; ℂ² ∖ {0} (hypothesis fails) | ∅: the conclusion holds with D = 0, since X(0) ∈ ∅ is impossible. Line: FS(λ(0)v; λ′(0)v) = 0, D = 0. ℂ² ∖ {0}: discs (1, Rz) give FS = R² → ∞, and HasNoEntireCurve fails at (1, z) | true; hypothesis needed | none |
| 17.2 | z_0 = 1/2, w = 1/2; X = (1, Mz), M > 2R | φ(1/2) = 1/(5/4) = 4/5; φ′(1/2) = (3/4)/(25/16) = 12/25; (3/4)(12/25) = 9/25 = 1 − 16/25. u(z) = 2R(1 − \|z\|²)/(1 + 4R²\|z\|²) is decreasing in \|z\|, λ = 2R, Y = (1, ζ), FS = (1 + \|ζ\|²)^(−2) ≤ 1 ≤ 16/9; (1 − 1/4)^(−2) = 16/9 | true | none |
| 17.3 | Y = (1, z), Λ = 1; Λ = 0 | Δ(H − v − Λ(r′² − \|z\|²)) = 4Λ − Δv ≥ 0, so −Λr′² ≤ v − H ≤ 0; example ratio (1 + \|z\|²)/(1 + r′²) ≥ 1/(1 + r′²) ≥ e^(−r′²) ≥ e^(−2r²) when r′² ≤ 2r². Λ = 0: ratio ≡ 1 | true | none |
| (59) route, steps 3 and 5 | bounds of step 2 at radii m + 1, m + 2 | 2Re ψ ∈ [−(Λ+1)(m+2)², (Λ+1)(m+1)²], so \|Re ψ\| ≤ (Λ+1)(m+2)²/2 = A_m > 0, as Borel–Carathéodory asks (M > 0). θ_(m+1) − θ_m = E_m + (ψ_m − E_m) = ψ_m | consistent | none |
| 17.1(d) | X = (z, z²); X = (z − 1/2)(1, z); S = graph {(w, w²)} | p = z, X̃ = (1, z). X(0) = (−1/2, 0), X′(0) = (1, −1/2): FS = ((1/4)(5/4) − 1/4)/(1/16) = 1 = FS((1,0);(0,1)). Graph: (2, 2) ∉ S, no pair (p, X̃) | true; scalar-stability needed | none |
| 18.1, Lean `Cone.HasLocalDerivativeBound` | C = ℂ² at (1, 0) and at 0; axes cone; y off pts | ℂ²: X = (1, Rz) has FS = R², so the predicate is false at (1, 0) and at 0. Axes: FS(x; λ′(0)v) = 0, D = 0, true. Off pts and y ≠ 0: a neighbourhood misses pts, so the predicate is vacuously true | as the README says (N02) | docstring sentence |
| 18.2 | Veronese a, b = (w_0, w_1), h = y_0; x = (1, 1), (1, 0), V = (0, 1) | b(a(y)) = (y_0², y_0y_1) = y_0·y. At (1, 1): FS(x; V) = (2·1 − 1)/4 = 1/4; Da·V = (0, 1, 2), FS(a(x); ·) = (3·5 − 9)/9 = 2/3; κ = 1·3/(1·2) = 3/2; 1/4 ≤ 1. At (1, 0): 1 ≤ 1·1 | true | none |
| 18.3 | y = (1, 0), x = (1, s); r_k = 2(ε/(1 − ε))^(1/2)/k | ν = 1/(1 + \|s\|²), Y = (0, s), \|Y\|² = \|s\|² = \|y\|²(1/ν − 1). Cauchy: FS ≤ ε/((1 − ε)r_k²) = ε(1 − ε)k²/((1 − ε)·4ε) = k²/4 < k². Chain step: for \|z\| < 1, ‖z·t/s‖_∞ < (‖t‖_∞ρ)^(1/2) < ρ | true | needs line: §4.2(a) added (C03) |
| 18.4 | x = (1, t, t²); non-homogeneous variant; cusp (1, u², u³) | I_x = (Y_0Y_2 − Y_1²). Variant: (1, 1, 1) in, (2, 2, 2) out (2 ≠ 4). Cusp: gradient (y_2², −3y_1², 2y_0y_2) = 0 at (1, 0, 0), dim 3 ≠ 2 | true | none |
| 18.5 | V = ℙ¹, x = (1, t, t²) | a = (Y_0², Y_0Y_1), e′ = 2; B = (X_0², X_0X_1, X_1²), T = X_0², e = 2; h = Y_0·Y_0² = Y_0³, degree 3 = ee′ − 1; b(a(Y)) − hY = (0, 0, Y_0²(Y_1² − Y_0Y_2)) ∈ I_x | true | none |
| 19.1 | y = (1, ξ), Q = ((1, ξ), (0, 1)), c = 2, Λ = diag(1, 3) | P_l(y; Q) = 1; ΛQ = ((1, ξ), (0, 3)), minor = 3, P_l(2y; ΛQ) = 2·3 = 6 = c·det Λ·1; without the factor y_i: 3 | true | needs line: Tau Ceti `Matrix.det_gram_sum_smul` added |
| 19.2 | ℂ², (1, Rz) with frame ((1, Rz), (0, R)); sign of r | Gram = (1 + R²\|z\|²)R² − R⁴\|z\|² = R²; m(log\|X\|²) − log\|X(0)\|² = log(1 + R²); m(Φ) − Φ(0) = −(2 − δ)log(1 + R²), unbounded below iff δ < 2. r = (1 + δ)m − j ≥ 0 iff j ≤ (1 + δ)m | true | none |
| 19.3 | K = k(t), x = (1, t) | H(3m, j) = polynomials of degree ≤ j − 3m, nonzero iff j ≥ 3m; then j ≤ (1 + δ)m forces δ ≥ 2, matching 19.2, Checks | true | none |
| (62) | ℂ², K = 0, δ = 2, u = (1, ξ) | (W2): w ≤ A + 3ℓ − 3·log(1 + \|ξ\|²) = A; constants are supersolutions at level 2 (2 < 2 + e^γ for all γ), so φ_min,2 = −∞. A bounded-above function on ℂ with det ≥ c > 0 is constant, and a constant has det ≥ c > 0 nowhere | (H1) needed | needs line: §8.2(a) added |
| 21.1 count | a = 1, τ = 1/2, E_1 = 3, m = 10; general | j_0 = 10 − 1 = 9, j_1 = 15 + 3 = 18, i = 9 ∈ [4, 10), j_1 + 1 = 19 < 20 = m(a + 2τ). In general E_1 + 1 ≤ i < mτ + E_1 + 2 ≤ 2mτ and ν_m ≤ C′·2mτ·(m(a + 2))^(n−1) = 2C′(a + 2)^(n−1)τm^n < C_1τm^n. With C′ = 0, 0 < τm^n gives the contradiction directly | true | none |
| 21.1 Checks | cubic, base Remark; genus 2 | j = m − 1 + i: dim 9(i − 1) = 9(j − m) for j ≥ m + 1. Genus 2: 2j − 3d(m − j) ≥ 2 iff j/m ≥ (3d + 2/m)/(3d + 2) → a = 3d/(3d + 2) < 1 | true | none |
| `IsOfGeneralType`, n = 0 and n ≥ 1 | K algebraic, m = 0; K = k(t) | n = 0: Fin 0 basis, ω = tprod of the empty family = 1 ∈ K ≠ 0, regular with c = 1; g empty, independent. k(t): R_m = 0 for m ≥ 1 and R_0 = k (base 1.3, Checks), so false, as Theorem A needs for ℙ¹ (whose cone has (1, z)) | not vacuous; consistent | none |
| Theorem A, Lean | V = (0, (0)); ℙ¹; plane quartic | (0, (0)): k(V) = k, S(V) = ℂ ∖ {0}, no entire curve in ℂ¹, n = 0, general type in dimension 0. ℙ¹: hypothesis false. Quartic: no entire curve, genus 3, general type | consistent | none |
| Theorem B, Lean | ℙ¹ with G ≠ 0; G = 1; cubic | ℙ¹: d_S ≡ 0, two non-proportional points off the finitely many lines G = 0, so the hypothesis fails. G = 1: the zero set is empty, so hyperbolic modulo ∅. Cubic: chain log((R + 1)/(R − 1)) → 0 (R = 3: log 2 ≈ 0.693; R = 101: log(102/100) ≈ 0.0198) | consistent | none |
| Conventions FS witness | e_1, e_2 in ℂ² | FS = (1·1 − 0)/1 = 1; `fubiniStudyHermitian ℂ e_1 e_2 e_2` = (1·1 − 0·0)/(π·1) = 1/π | true | none |

The context check passed: every `def` and `theorem` carries its binders in its own signature, there is no `variable` that a statement silently loses, and the `ProjectiveVariety` section's `[Algebra k ℂ]` appears in both theorem types. The generality agrees: n ≥ 0 in both the README and the Lean (the source has n ≥ 1, and the README proves n = 0 separately); k is any field with `Algebra k ℂ`.

## Unresolved

- **The base roadmap.** EntireCurvesAndGeneralType is cited in every layer but is neither on main, nor an open roadmap pull request, nor in the merge order. It is a board design whose review (of `69b1681`) asked for changes. The citations resolve at that head, but they rest on text that may still change. Parts II and III are in the same position. A human decides whether Part IV proceeds before the base.
- **Scope.** Theorems A and B (Brody hyperbolicity, or hyperbolicity modulo a hypersurface section, implies general type) are, in the refereed literature, a case of Lang's conjecture. Their only source is the unrefereed machine-written Lean development AAC26. The README says so. The review applied the maintainers' decision 1.
- **Planned consumer.** EffectiveBombieriLangAndLangVojta (Parts III and IV) is named as a planned consumer. It exists nowhere in the repository, the open pull requests or the board's packages. The text calls it planned.
- **Ownership against open pull requests** was checked by search over the heads of all open roadmap pull requests (`roadmaps grep`). Only Parts II and III were read in full; the rest were not read one by one.

No suspicious instruction was found in any text read (package, reviews, reports, Parts II and III, the base design).


Pull request: #7268 (roadmap/entire-curves-and-general-type-part-iv at 6aaa039)

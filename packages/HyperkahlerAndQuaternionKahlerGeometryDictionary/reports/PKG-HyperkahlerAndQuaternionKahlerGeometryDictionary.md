# PKG-HyperkahlerAndQuaternionKahlerGeometryDictionary

Package of the accepted design (four design rounds; the fourth review accepted it with no
findings and two notes, N01 and N02, both applied). Deliverables: `README.md`, `Suggested.lean`,
`metadata.toml` (`topic = "math.DG"`, as RiemannianGeometry), `sources.toml` (unchanged: no new
work is cited), `additions.json` and `additions/quaternionic-hyperbolic-space.md`.

## Headline theorems

| headline | README | status | Lean name or what is missing |
|---|---|---|---|
| Closed-triple criterion: g-orthogonal J₁, J₂, J₃ with J₁J₂ = J₃ are Levi-Civita parallel iff their Kähler forms are closed | §1.1 | stated (metric form; the forms-only form of Hit92 Theorem 2 is it read through §0.1) | `isHyperkahler_iff_isClosed_kahlerTwoForm`, on the predicate `IsHyperkahler` |
| A hyperkähler metric is Ricci-flat | §1.1 | stated | `IsHyperkahler.ricciTensor_eq_zero` |
| For real t ≠ 0, U(n) acts freely on the level μ_ℝ = (t/2i)·1 of the ADHM data | §7.1 | stated | `ADHMData.eq_one_of_unitaryAction_eq`, with `ADHMData`, `ADHMData.unitaryAction`, `ADHMData.realMoment` |
| Hyperkähler quotient (free proper action on a central level is a manifold, quotient hyperkähler of dim 4n − 4 dim G); with it the ADHM quotient is hyperkähler of dim 4nr | §2.2, §7.1 | not statable | Tau Ceti builds the quotient of a regular level by a free proper action only for one equivariant moment map (`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.orbitRelQuotientChartedSpace`), from regularity proofs; the level of a triple of moment maps carries no smooth group action at the pins (and stating one through local instances is `letI` in a signature, which the gate refuses) |
| Gibbons–Hawking: the triple is hyperkähler iff dθ = ∗dV; smooth extension of multi-centre metrics | §3.1, §3.2 | not statable | the pins have topological principal bundles (`TauCeti.PrincipalBundle`), no smooth principal circle bundle with a connection 1-form |
| ℍH^m (m ≥ 2) and its quotients are quaternion-Kähler | §6.1, §6.2 | not statable | no smooth subbundle of End(TM) at the pins (no carrier for a parallel rank-3 subbundle) |

The other layers are definitions (definite triples, gravitational instantons, model ends, special
Kähler structures, monopole moduli spaces) whose facts stay in the README.

## Elaboration

`lake env lean packages/HyperkahlerAndQuaternionKahlerGeometryDictionary/Suggested.lean` from the
content checkout, after `lake build TauCeti.Geometry.Manifold.Riemannian.AlmostComplex` (its object
file was missing; built, 10510 jobs): exactly 3 warnings `declaration uses 'sorry'` (lines 102, 119,
169), no other message. Imports are the four `TauCeti.*` modules `#min_imports` printed; no
`set_option`, no sorry'd data, no `letI`, no `.choose`.

`#check @` on every declaration in a scratch copy: `IsHyperkahler` carries
`[RiemannianBundle …] [IsContMDiffRiemannianBundle I ∞ E …]` explicitly (no instance was lost);
the Ricci theorem carries `[T2Space M]` (needed by `CovariantDerivative.ricciTensor`); the
closed-triple theorem takes the three orthogonality hypotheses and `J₁J₂ = J₃` as explicit
arguments; `unitaryAction` and the freeness theorem carry `[DecidableEq n]` (for
`Matrix.unitaryGroup`). Each elaborated type equals its README statement; nothing changed.

## Supplier addition

`RealSemisimpleLieGroups` "Layer 5: Riemannian symmetric spaces", new `### 5.8 Quaternionic
hyperbolic space` after §5.7 (5.8 is free on main; no open pull request or board package adds
there; `roadmaps overlaps RealSemisimpleLieGroups` lists only a metadata pull request). Written in
the supplier's style (math in code spans, **Checks.**, *Needs:* §0.4, §5.2, §5.3, §5.7; LieGroups
Layer 9), no record line, no source citation: every value is derived from §5.3 (`R(Y, Z)W =
−[[Y, Z], W]`, `Ric = −½B`) and §0.4. Against the design's text: the Hum26 locator is dropped (the
supplier's reference list lacks Humbert and the normalisation needs no source), and the curvature is
given in closed form, `−1 − 3|v*w|²` for g_ℍ𝔹-orthonormal v, w. RealSemisimpleLieGroups' sections
carry no Lean signatures for the symmetric spaces (its docstring: no smooth structure on G ⧸ K), so
there is no `.lean`. The worker's `additions.package_problems` returns 0 problems. The README cites
`RealSemisimpleLieGroups §5.8` in §6.2 and in the supplier contracts.

## Changes against the design README

- Overview rewritten: object list merged into the layer guide (515 words); headline 1 now names
  the metric form and Ricci-flatness; headline 2 adds ADHM freeness; "current work" removed.
- Conventions: new bullet "Manifolds and metrics" (Mathlib `IsManifold`, `Bundle.RiemannianBundle`
  with `IsContMDiffRiemannianBundle`, `CovariantDerivative.leviCivitaConnection`, parallel = zero
  derivative for Tau Ceti's `CovariantDerivative.hom`; §1.1 holds at boundary points, matching the
  Lean model with corners).
- §1.1: `IsHyperkahler` defined; the closed-triple criterion stated in the metric form and named;
  Ricci-flatness named; a Check named Lean declarations (the lattice quotient), now prose with the
  names moved to *Needs:*; new Check (I, J, −K) on flat ℍ separating the predicate from "three
  parallel orthogonal structures".
- §7.1: `ADHMData`, `ADHMData.unitaryAction`, `ADHMData.realMoment` named; n, r ≥ 0; freeness
  stated on the level of μ_ℝ alone (stronger; it covers the ADHM and centred levels); dimension
  bullet adds that r = 0, n ≥ 1 gives an empty level; non-emptiness Check restricted to r ≥ 1.
- N01: §4.6 now reads "by the rescaling V' = V/L², x' = L²x, as in the Checks of §4.8".
- N02: "No other roadmap defines any of these."
- Scope: the single-moment-map symplectic quotient is HamiltonianReduction §R3.0a and Tau Ceti's
  `TauCeti.SmoothTwoForm.IsEquivariantMomentMap.isManifold_orbitRelQuotient`; the hyperkähler
  quotient is owned here.
- Supplier contracts: the RealSemisimpleLieGroups §5.8 entry is now what is consumed (the unit
  itself is in `additions/`); Mathlib adds `IsManifold`, `Bundle.RiemannianBundle`,
  `IsContMDiffRiemannianBundle`, `Matrix.conjTranspose`; Tau Ceti adds `TauCeti.SmoothForm.IsClosed`,
  `CovariantDerivative.hom`.

Every target, Check and worked example of the design stays. No notion moved down from a later
roadmap; nothing the README could not support.

## Duplication sweep

By object, in pinned Mathlib and Tau Ceti (hyperkähler, Gibbons–Hawking, Taub–NUT, ADHM,
quaternion-Kähler, special Kähler, monopole, Bogomolny, gravitational instanton, Nakajima,
twistor, Eguchi–Hanson, quaternionic hyperbolic): no hit on these objects (hits are
HyperKloosterman sums, "Monopoles and contact structures" in reference lists, `twistOrder`). In the
roadmaps on main and the 337 open heads (`roadmaps grep`): K3Surfaces §2.1/§5.2 (K3 cases, kept as
Checks), HorizonThermodynamicsAndUnruh (Gibbons–Hawking temperature, another object),
LengthSpacesAndPointedLimitsDictionary (cones, cited), SpecialFunctionsRankOneSymmetricSpaces (says
the geometry of Sp(n, 1)/(Sp(n) × Sp(1)) belongs to RealSemisimpleLieGroups, which the addition
realises). Tau Ceti's Marsden–Weinstein quotient is the one-moment-map object, cited in the scope.
**Removals: none.** Ownership against the open pull requests was checked through `roadmaps grep`
and `roadmaps overlaps` at the heads.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsHyperkahler` | flat ℍ, constant (I, J, K); (I, J, −K); dim 0 | I(J(1)) = I(j) = k = K(1), ∇ = 0; for −K: I(J(1)) = k ≠ −k; dim 0 all fields hold | true, separates | Check added |
| quaternion relations from J₁J₂ = J₃ and J_a² = −1 | general | K² = IJIJ = −1 ⇒ JIJ = I ⇒ JI = −IJ; KI = IJI = J | true | none |
| `isHyperkahler_iff_isClosed_kahlerTwoForm` | flat ℍ; f·g on ℝ⁴, f = 4/(1 + \|x\|²)²; dim 0 | both sides true; d(fω_I) = df ∧ ω_I ≠ 0 and I not f·g-parallel: both false; dim 0 both true | true | none |
| type (2,0) of σ = ω_J + iω_K | u, v ∈ ℍ | σ(Iu, v) = ω_J(Iu, v) + iω_K(Iu, v) = −ω_K(u, v) + iω_J(u, v) = iσ(u, v) | true | none |
| `IsHyperkahler.ricciTensor_eq_zero` | flat ℍ; unit S² factor; trace lemma | Ric = 0; Σ⟨R(e₁, Ie₁)e_l, Ie_l⟩ = −1 − 1 = −2, ρ(e₁, Ie₁) = 1 = −½·(−2); tr(IA) = tr(J⁻¹IJ·J⁻¹AJ) = −tr(IA) | true | none |
| `ADHMData.eq_one_of_unitaryAction_eq` | n = 2, r = 1, t = 1; t = 0; r = 0; n = 0 | B₁ = e₂e₁ᵀ, i = √2e₁: [B₁, B₁*] + ii* = diag(−1, 1) + diag(2, 0) = 1; g commuting with B₁ is [[a, 0], [b, a]], unitary ⇒ b = 0, gi = i ⇒ a = 1; t = 0: x = (diag(1, 2), 0, 0, 0), μ_ℝ = 0, fixed by diag(e^(iα), 1); r = 0, n = 1: [B₁, B₁*] = 0 ≠ 1, level empty; n = 0: U(0) trivial | true; t ≠ 0 needed | none |
| `ADHMData.realMoment` normalisation | n = r = 1; skewness | μ_ℝ = (1/2i)(\|i\|² − \|j\|²), level t ⇔ \|i\|² − \|j\|² = t; (t/2i)* = −t/(2i), both sides skew-Hermitian (without 1/2i the bracket is Hermitian and only t = 0 would match) | true | none |
| §7.1 dimension, r = 0 | n ≥ 1 | tr([B₁, B₁*] + [B₂, B₂*]) = 0 against tr(t·1) = nt | empty level | sentence added |
| centred dimension | n = 2, r = 1 | 4(n² − 1) + 4n − 4n² = 4n − 4 = 4 | true | none |
| §5.8 Killing form | §0.4 | 𝔰𝔭(m, 1)_ℂ = 𝔰𝔭_(2m+2)(ℂ), B = (2m + 4)tr_ℂ = (2m + 4)·2 Re tr_ℍ = 4(m + 2) Re tr_ℍ; Re tr(Y_v²) = \|v\|² + Σ\|v_l\|² = 2\|v\|² (numeric 2.0) | true | none |
| §5.8 curvature −1 − 3\|v*w\|² | m = 1, 2, 3, random orthonormal pairs; e₁/e₁i; e₁/e₂ | Re tr([Y_v, Y_w]²) = −2 − 6\|v*w\|² to 10 digits (e.g. −3.02087 both sides, m = 2); K = −4 at w = vi, −1 at w = e₂; m = 1: −4 for every pair | true | closed form added |
| §5.8 Ricci | m = 1, 2 | −(3·4 + (4m − 4)) = −12, −16 = −4(m + 2); −½·8(m + 2) = −4(m + 2) | true | none |
| §5.8 stabiliser and isotropy | diag(a, A) | (Ax + 0)(0·x + a)⁻¹ = Axa⁻¹; Ad(diag(a, A))Y_v = Y_(Ava⁻¹) since (Ava⁻¹)* = av*A*; kernel: gz ∈ zℍ ∀z ⇒ g real scalar, unitary ⇒ ±1 | true | none |
| §5.8 restriction to ℂ^m | m = 1 | ½·2\|dw\|²/(1 − \|w\|²)² = \|dw\|²/(1 − \|w\|²)², curvature −4 vs −2 for g_𝔹 | true | none |
| §5.8 one-term metric (negative Check) | m ≥ 2 | \|dx\|²/(1 − \|x\|²)² = ¼ of the curvature −1 ball metric: constant −4, no −1 plane, not a multiple of g_ℍ𝔹 | true | none |
| Conventions: §1.1 at boundary points | closed half-space of ℍ, constant structures | closed and parallel on both sides; tensors continuous up to the boundary | true | none |
| overview headline 2 (ADHM dimension 4nr) | n = r = 1 | quotient ℂ², dim 4 = 4nr | true | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ComplexKahlerGeometry §1.3 | yes, main | yes | Nijenhuis tensor and eigenbundles |
| 1.1 | ComplexKahlerGeometry §6.1 | yes, main | yes | Kähler metrics, ∇J = 0 |
| 1.1 | RiemannianGeometry §1.1 | yes, main | yes | Bianchi identity |
| 1.1 | RiemannianGeometry R4 item 7 | yes, main | yes | free properly discontinuous isometric quotients |
| 1.1 | K3Surfaces §2.1 | yes, main | yes | Check only |
| 6.2 | RealSemisimpleLieGroups §5.8 | the addition | yes | ball model, g_ℍ𝔹, curvature, Ricci |
| 5.8 (addition) | RealSemisimpleLieGroups §0.4, §5.2, §5.3, §5.7 | yes, main | yes | θ = −X*, G/K, curvature and Ricci at o, g_𝔹 |
| 5.8 (addition) | LieGroups Layer 9 | yes, main (RepresentationTheory/LieGroups) | yes | matrix model K̃ × 𝔭 |

## Checks run

- Gate on a scratch copy: `set_option=0 … readme-ids-missing=0 … statement-hygiene=0 …
  depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`; `git=1` is "not a git
  repository", an artefact of the scratch copy.
- Dependency check (command of the brief): `depcheck: 38 roadmaps, 147 edges, 0 problem(s)`; no
  UPWARD, CYCLE or moved line.
- `roadmaps resolve` on the README: one lead, `RealSemisimpleLieGroups §5.8` (the addition); no
  Lean name missing. Library names the resolver does not check were confirmed at the pins by
  `#check` or in source (`TauCeti.SmoothForm.IsClosed`, `CovariantDerivative.hom`,
  `CovariantDerivative.ricciTensor`, `Bundle.RiemannianBundle`, `IsContMDiffRiemannianBundle`,
  `TauCeti.PrincipalBundle`, `TauCeti.SmoothTwoForm.IsKahler`,
  `TauCeti.SmoothTwoForm.IsEquivariantMomentMap.orbitRelQuotientChartedSpace`,
  `…isManifold_orbitRelQuotient`).

## Sources

No new work cited; the manifest is unchanged and holds no path. Hit92 Theorem 2 re-read (Hit92
line 246): stated for forms with pointwise stabiliser Sp(n); the Lean docstring says it states the
metric form. No `needs-references.toml`. No suspicious instruction was found in any text read.

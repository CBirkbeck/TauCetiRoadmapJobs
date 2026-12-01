# Review of BoundaryIntegralEquationsAndBoundaryElements (pull request #3323 at de2b96f)

**Verdict:** needs changes

**Summary.** Changes are needed for one sentence: the negative control of 1.1 says the quadrature of the half-circle energy grows by log 2 per doubling of the nodes, while the growth is 4 log 2, as the four values printed beside it show. Both findings of the previous review are repaired (the shell example of 3.2, and the outer normal now tied to GeometricMeasureTheory §6.2), and no stated theorem was found false; `Suggested.lean` elaborates with 27 `sorry` warnings and nothing else. There are one small correction and one format note, neither blocking. The human reviewers are asked to note that the two most-cited books could not be read.

## R01 (P2) — The half-circle quadrature of 1.1 grows by 4 log 2 per doubling, not by log 2

The negative control of 1.1 (README lines 126–128) says of the indicator of a half circle at s = 1/2 that "the quadrature grows by log 2 per doubling: 26.59, 29.36, 32.13, 34.91". The increments of the values quoted are 2.77, 2.77, 2.78, which is 4 log 2 = 2.7726 and not log 2 = 0.6931, so the sentence contradicts its own numbers and a reader who reruns the quadrature to test the definition expects the wrong rate.

The computation. With N equispaced nodes of spacing h, the pairs straddling one jump at index distance m contribute `h² / (m h)²`, and there are m such pairs, so one jump and one order of the pair give `Σ 1/m ≈ log N`. The energy counts both orders of the pair and the indicator has two jumps, hence `4 log N + O(1)`, and doubling N adds 4 log 2.

The smallest change: "grows by 4 log 2 ≈ 2.77 per doubling". The conclusion of the Check (infinite energy at s = 1/2, finite at s = 1/4) is unaffected.

## C01 — The constant c ≈ 1.6444 in the second Check of 5.3 fits neither the truncation of the first Check nor ℓ²

The negative control "eventually, not always" of 5.3 (line 530) takes `c = 1/v₁² ≈ 1.6444` for v proportional to (1/k). On the 400 coordinates of the preceding Check `1/v₁² = Σ_{k ≤ 400} k⁻² = 1.6424`, and on ℓ² it is π²/6 = 1.6449; 1.6444 is the value for about 2000 coordinates, which the text does not mention. Nothing else depends on it: the Galerkin eigenvalues `1 − Σ_{k ≤ n} k⁻²` are 0, −0.25, −0.361, −0.550 for n = 1, 2, 3, 10 whatever the truncation, as stated. It would be enough to say on how many coordinates the value was computed, or to write c = π²/6 on ℓ².

## N01 — The `*Needs:*` line of 3.2 omits a supplier its route names

The route of the bijectivity in 3.2 uses the Fredholm alternative in the dual system of SecondKindIntegralEquations §2.1, but the line reads "*Needs:* 2.4, 3.1"; 3.3 does list that section. Adding it to 3.2 would let an implementer see the dependency without reading the route.

## Verified sound

Previous findings at this head: R01 (shell example of 3.2) repaired, lines 376–388 now put the indicator of the inner sphere in the nullspace of one half minus K and use two disjoint balls for one half plus K, both recomputed below; R02 (outer normal without owner) repaired, 1.4 states the agreement with `TauCeti.outerNormal`, cites GeometricMeasureTheory §6.2 in the routes, the `*Needs:*` line, "Not owned" and the supplier contracts, and the declaration is renamed `outerUnitNormal`; C01, N01, N02 applied (3.1 and 3.3 name the two Tau Ceti theorems; the estimate of 2.3 is prose; the circle Check is in 1.1).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Slobodeckij energy, chord form | cos mθ on unit circle, s = 1/2; diagonal | `2π·(1/2)·∫(1−cos mh)/(1−cos h) dh = 2π²m`; `0/0 = 0` in ℝ≥0∞ | agrees with Check | none |
| 1.1 half-circle indicator | s = 1/2 with N nodes | `4 Σ_{m≤N/2} 1/m`: +4 log 2 = 2.7726 per doubling; README increments 2.77, 2.77, 2.78 | diverges; stated rate log 2 false | R01 |
| 1.1 comparison with the circle energy of Tau Ceti | cos mθ, m = 1, 2, 3 | `2m(Si(mπ) − (1−cos mπ)/(mπ))` = 2.4306, 5.6726, 8.7753; ratios to 2π²m: 8.12, 6.96, 6.75, inside [2π, π³/2] | Check true | none |
| 1.2 trace space, `ofL2` | interval (0,1); unfolding | `∫ (eˣ sin πx + π eˣ cos πx) = [eˣ sin πx]₀¹ = 0`; `ofL2 φ v = ⟪φ, γ v⟫` | sound | none |
| 1.3 range, lifting, norm equivalence, Gelfand triple | two-point boundary; empty domain | exponent k + 2s = 1, off-diagonal terms finite, range ℝ²; Ω = ∅: both sides {0} | sound; Ern–Guermond Thm 3.10(iii) at s = 1, p = 2 supports (i), (iii) | none |
| 1.4 normal a.e. | point of differentiability of γ, n = (−1, ∇γ)/N | `γ(y − t∇γ/N) = γ(y) − t|∇γ|²/N + o(t) < γ(y) + t/N`; `⟨n, Δ⟩ = o(|Δy|)` | exists, unique | none |
| 1.4 agreement with `TauCeti.outerNormal` | definition at the pin | `outerNormal = −lim` of averages of the polar density, `Dχ = −ν|Dχ|`: outward | sign matches | none |
| 1.4 Green's formula | unit disk, U = x₁ = w | `∫|∇U|² = π`; `∫ cos²θ dθ = π` | sound | none |
| 2.1 C² domains, normal estimates | unit disk; square corner | `⟨x, x − y⟩ = 1 − x·y = |x − y|²/2`; `|ν(x) − ν(y)| = |x − y|`; corner: n ⟂ e₁, e₂ forces n = 0 | sound, L = 1 serves both | none |
| 2.2 kernels and potentials | plane and space | `∂Φ/∂ν(y) = ⟨ν(y), x−y⟩/(ω_m|x−y|^m)`, m = finrank E + 1; `K′` kernel `⟨ν(x), y−x⟩/(ω_m|x−y|^m)` | matches `doubleLayerKernel` and its transpose | none |
| 2.3 weakly singular kernels | unit circle; α = 0; d = 0 | `(x·y − 1)/(4π(1 − x·y)) = −1/(4π)`; `|x−y|^(−d)` not integrable; α ≤ 0 < α unsatisfiable | sound | none |
| 2.4 jump relations, Gauss | unit circle, φ = cos θ, φ = 1 | D: −r cos θ/2 inside, cos θ/(2r) outside, K φ = 0; S: r cos θ/2, cos θ/(2r), normal derivatives ±cos θ/2; Gauss −1, −1/2, 0 | signs match Lean | none |
| 3.1 uniqueness | Tau Ceti statement at the pin | `eqOn_of_harmonicOnNhd_of_eqOn_frontier`: compact K, harmonic on interior, equal on frontier | as README says | none |
| 3.2 bijectivity, nullspaces | circle; ellipse 2:1; shell; annulus mode n; two balls | ψ₀ = 1/(2π); ellipse: least eigenvalue 1/2 − 1/6 = 1/3, ψ₀ ∈ [1/(4π), 1/(2π)], S ψ₀ = −log 1.5/(2π) = −0.064532; shell: K φ = 1/2, 0; annulus: (1 ± 2⁻ⁿ)/2, least 1/4; balls: K ψ = −ψ/2 | sound; controls true | N01 |
| 3.3 Dirichlet, Neumann | f = cos θ; g = 1 | φ = −2 cos θ, D φ = r cos θ, interior limit K φ − φ/2 = f; ∫ g = 2π ≠ 0 | sound | none |
| 4.1 potentials of finite energy | unit sphere, φ = 1, ψ = 1 | `∫∇S1·∇χ = −4π∫₁^∞ χ′ = 4π = ∫φχ`; D1 = −1, 0, outer minus inner = 1; conormal sum `⟨γ₁ⁱ − γ₁ᵉ, χ⟩ = 0` | signs match Lean | none |
| 4.2 single-layer mapping | t = 1/2 + s | `−(1 − t) = −1/2 + s`; `V Yₙ = Yₙ/(2n+1)` | orders agree with README | none |
| 5.1 ellipticity | sphere; two balls; unit circle in the plane | `∫φVφ = 4π = ∫₁^∞ r⁻⁴·4πr² dr`; energy 0 with ψ non-constant; S1 = −log max(|x|, 1) = 0 on the disk | sound; connectedness and dimension needed and present | none |
| 5.2 isomorphism, Galerkin bound | X = ⊥ | l_h = 0, `‖λ‖ ≤ (‖V‖/c)‖λ‖` from `c‖λ‖² ≤ λ(Vλ) ≤ ‖V‖‖λ‖²` | sound | none |
| 5.3 Gårding | I + (2w − 3v)vᵀ; A = I, T = −c vvᵀ | v·w = −0.61718, σ² root of `x² − 13.9374x + 10.4611`: σ = 0.8922; B₁₁ = −2.25; eigenvalues 0, −0.25, −0.361, −0.550; Σ_{k≤400} k⁻² = 1.6424 | sound; c misquoted | C01 |
| Hypotheses in scope | all 27 `sorry`'d theorems | each elaborated type carries its Lipschitz, boundedness, C², dimension and connectedness hypotheses (`include` where the statement does not mention them) | sound | none |

- Source locators checked against the text: 2 (ern-guermond-2021-I lines 1341–1344 for §3.2 before Definition 3.9, lines 1352–1364 for Theorem 3.10 (iii)); the Sauter–Schwab and Kress locators could not be read.
- Library declarations opened at the pins: 11 (`TauCeti.outerNormal` and `reducedBoundary`, `TauCeti/Analysis/BoundedVariation/ReducedBoundary.lean` lines 95–108; `TauCeti.CircleSobolev.slobodeckijEnergy`, `Slobodeckij.lean` line 95; `eqOn_of_harmonicOnNhd_of_eqOn_frontier`, `Comparison.lean` line 115; the exterior-sphere theorem, `Barrier.lean` line 281; `isLipschitzDomainWith_of_contDiffAt_fderiv_eq_zero`, `ContDiff.lean` line 94; `planarNewtonianKernel`, `newtonianKernel_three` and their harmonicity; `W1p.frontierTrace`, `W1p.ker_frontierTrace`).
- Cross-roadmap citations resolved: PDE §§1.1, 1.2, 1.6, 3.2, 3.4, 4.1, 4.3, GeometricMeasureTheory §6.2, ClassicalApproximationSpaces CA-D07, BanachAlgebras §8.1 on main; SecondKindIntegralEquations §§1.2, 1.3, 2.1 and GalerkinMethodsAndLagrangeFiniteElements §1.3 at their open heads. `IsKernelOperator` is identical to the supplier's.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both open suppliers add new roadmap folders.
- Elaboration: 27 `sorry` warnings, no error, no other warning. One-tactic probe (`simp`, `rfl`, `infer_instance`, `trivial`) on a scratch copy closed none of the 27. No `set_option`, no sorry'd data; the three proved declarations are marked as Checks.
- Changes outside the folder: none. Pull request text against the head: 27 targets, 3 proved Checks, pins 1b1ccf4 and 2fd255d, suppliers and the two open dependencies all agree with the head.
- Duplication: no target is proved at the pins; nothing in the roadmaps read states layer potentials, boundary spaces of order one half, or Galerkin methods under a Gårding inequality.
- Overlap check: read SecondKindIntegralEquations, GalerkinMethodsAndLagrangeFiniteElements, MixedAndNonconformingFiniteElements, ParabolicAndSpectralGalerkinMethods, PDE, SobolevDifferentialForms, StokesReciprocity; shared objects: the measure-theoretic normal and divergence theorem (owner GeometricMeasureTheory §6.2, cited), abstract Galerkin bounds (owner GalerkinMethodsAndLagrangeFiniteElements, cited), integral operators on `C(G)` and Fredholm theorems in dual systems (owner SecondKindIntegralEquations, cited; its scope hands surface operators here).

Source independence: 2 passages compared with 1 source (Ern–Guermond I), none shared; largest share Kress, about half of some 60 locators, text and contents page not read; by the numbers cited, Layers 2–3 draw on Kress Chapters 2 and 6 with uniqueness placed after the potentials, and Layers 1, 4, 5 on Sauter–Schwab §§2.4–2.7, 3.1–3.5, 4.2: not one to one.

Research link: Layers 4–5 are the mapping and ellipticity theorems for layer potentials on Lipschitz boundaries and the Galerkin convergence theory under a Gårding inequality on which boundary element analysis rests (Sauter–Schwab 2011, Theorems 3.1.16, 3.5.3, 4.2.9); Layer 3 is classical potential theory (Kress 2014, Chapter 6). Rests on the README's locators.

## Not verifiable

- Every Sauter–Schwab locator, including those of the sampled targets 1.1, 1.3, 1.4, 4.1, 4.2, 5.2, 5.3: the book resolves only to the publisher's paywalled page and no legal copy was found.
- Every Kress locator, including those of 2.1–2.4, 3.1–3.3 and 5.3, and the sentence opening Layer 3 that attributes the connected boundary to Kress §6.2, p. 83: the same.
- The printed pages of Ern–Guermond I (§3.2, p. 30; Theorem 3.10, p. 31): read in the authors' HAL deposit, where the numbering agrees and the pages are 23–24 of that pagination.
- Numerical values with no closed form were not rerun: the half-circle energy at s = 1/4, the third singular value 0.425 for two disks, the Galerkin error ratios of 5.3.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kress (about half of the locators) and Sauter–Schwab (most of the rest) are paywalled; wording and arrangement were compared only with Ern–Guermond I (2 locators). Parts 1 and 2 of the source comparison were not checked against the two main sources.
- **Licence.** `README.md`, "Prior formalization", says a form of 5.3 is proved in github.com/bjbraams/lean-NASC (`NASC/BoundaryElements.lean`), a repository of the pull request's author; its licence and its closeness to `eventually_galerkin_quasiOptimal_of_garding` were not examined.

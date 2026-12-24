# PORT-GeometricCalculusOfVariationsDictionary

- Branch: `roadmap/geometric-calculus-of-variations-dictionary`, head `70ef20c2a`
  ("GeometricCalculusOfVariationsDictionary: roadmap (README, Suggested.lean, metadata)"), on top of
  `43d810b39` (the worker's supplier additions §§G4l and G4m to `TauCetiRoadmap/GeometricCurrents/README.md`).
- Folder: `TauCetiRoadmap/GeometricCalculusOfVariationsDictionary/{README.md,Suggested.lean,metadata.toml}`.
  Nothing outside the folder is changed by the port commit.
- Build: `lake build TauCetiRoadmap.GeometricCalculusOfVariationsDictionary.Suggested` →
  `Build completed successfully (8646 jobs).` 8 warnings, all `declaration uses 'sorry'` (the eight
  theorems), no error.
- Gate: `gate GeometricCalculusOfVariationsDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
  (note: citations of HarmonicMapsDictionary and PolyhedralAndCubicalComplexesDictionary read against
  the heads of the open pull requests that add them).

## Draft pull request body

This roadmap is a dictionary of the vocabulary in which recent work on area-minimizing
hypersurfaces modulo p, stable codimension-one varifolds, min-max minimal hypersurfaces,
nonuniformly elliptic Schauder theory, free-boundary problems and knot energies states its main
theorems: it gives each definition in the generality those theorems need, with the computed Checks
that pin the formal definition to the intended one, so that later roadmaps proving the papers'
theorems cite one owner for each notion. It builds Almgren's multiple-valued functions in De
Lellis–Spadaro's form (Q-points with Almgren's metric and the special Q-points of the theory
modulo 2Q, Q-valued maps with Lipschitz extension, Rademacher's theorem and the two notions of
differentiability, graphs, graph varifolds and graph currents, Q-valued Sobolev maps and the
Dirichlet energy, Dir-minimizers and the frequency function); Almgren–Pitts min-max theory on a
closed Riemannian manifold (nonconcentration of mass, the 𝐅-metric, the boundary double cover
𝐈_(n+1)(M; ℤ/2) → B_n(M; ℤ/2) and its class, cohomological sweepouts, the volume spectrum,
Almgren–Pitts widths, almost minimizing varifolds, Allen–Cahn energy varifolds and min-max minimal
hypersurfaces); integral functionals with (p, q)-growth and ellipticity, local and relaxed
minimizers, the Lebesgue–Serrin–Marcellini relaxation and the Lavrentiev gap; inner variations,
stationary and stable points; and O'Hara's Möbius energy. Its acceptance test states eight headline
theorems at the pins: the isometry of A_Q(ℝ) onto the ordered cone, Lipschitz extension of Q-valued
maps with a constant independent of the target dimension, Rademacher's theorem for Q-valued maps,
the Sobolev criterion and Dirichlet energy of real Q-valued maps by their ordered sheets, ℱ ≤ ℱ̄ for
convex Carathéodory integrands (no negative Lavrentiev gap), the first inner variation of ∫ F(Du) at
a Lipschitz map through the energy–momentum tensor, and the stationarity of the Alt–Caffarelli
half-space solution λxₙ⁺ exactly when λ = Q. The same pull request adds to GeometricCurrents two
sections at the end of its Layer G4, §G4l (the constancy theorem modulo p, oriented and
nonorientable, with its converse) and §G4m (small fillings of cycles modulo p with a linear mass
bound), which the double cover of 3.3 rests on.

## Roadmaps this one depends on that are still pull requests

- HarmonicMapsDictionary (§7.1 two-valued sections, cited by 1.4; §4.3 the stress–energy tensor, in
  a Check of 6.2).
- PolyhedralAndCubicalComplexesDictionary (§§4.1–4.2, cube complexes I(m, j), refinements and
  nearest-vertex maps, cited by 3.4 and 4.1).

Both are earlier in the merge order. No id this roadmap cites is defined only by an open revision.
AllenCahnPhaseTransitions (an open pull request outside the merge order) is named in 4.3 and in
"Scope and ownership" only as the roadmap where the double-well objects of 4.3 belong, as the
supplier-addition rule asks for a statement whose owner is still a pull request; it is not on any
`*Needs:*` line.

## Summary and end goal

The README was already in the upstream order (Summary, `## How to read the build`, Conventions,
Layers 1–7, Downstream consumers, Scope and ownership, Exact supplier contracts, References); no
section was moved. The filed "Why it matters for the library" gives no end goal (it counts the
papers that need the definitions and names no headline result or roadmap the dictionary serves),
the downstream consumers are papers, not roadmaps, and no supplier statement names one; so the
Summary names no end goal, and this report records that. One edit to the Summary: its
neighbours paragraph is cut from six roadmaps to five (GeometricCurrents, Varifolds, PDE,
GeometricMeasureTheory, HarmonicMapsDictionary); SobolevMapsBetweenManifolds stays in the supplier
contracts.

## What changed from the package

The review's decisions are kept (accepted, no finding). Its non-blocking remarks, against the
package as it stands after the two red-team repairs:

- **C01 (1.8)** applied: the graph current is now defined by the displayed integral against
  compactly supported smooth m-forms, and the push-forward notation is said to abbreviate it (the
  pieces [[Ω]] ⌞ Ω_k are neither normal nor integral and the f_i^k are Lipschitz on Ω_k only, so
  GeometricCurrents §G2's push-forward is not used). The `*Needs:*` parenthesis of §G2 now reads
  "integer-rectifiable currents and mass".
- **C02 (2.3)** already applied by the second red-team repair (the sentence relating the source's
  definition on a bounded Lipschitz Ω to the one of 2.3, converse not claimed); unchanged.
- **N01 (3.3)** applied: with §§G4l and G4m now in GeometricCurrents on this branch, the `*Needs:*`
  lines of 3.3 and 3.4 cite them by id (`GeometricCurrents §§G4e, G4f, G4h, G4l and G4m`;
  `GeometricCurrents §§G4e, G4h and G4m`) instead of "Layer G4 (its sections …)". The section
  check resolves both (0 findings).
- **N02** applied: `Wkp0.extendByZeroₗᵢ` is written `TauCeti.Wkp0.extendByZeroₗᵢ` in 2.3 and under
  "From Tau Ceti" (it is declared in `namespace TauCeti`, `TauCeti/Analysis/Sobolev/Wkp/Extension.lean`
  line 130 at the pin); `Distribution.IsIntegerRectifiable` is added to the `*Needs:*` line of 1.8
  (it was already under "From Tau Ceti").
- **N03 (7.1)** applied: the last Check now computes a corner of any angle α ∈ (0, π), integrand
  `(s² + t² − 2st cos α)⁻¹ − (s + t)⁻²`, positive because cos α > −1 and homogeneous of degree −2,
  with the right angle of the square as the special case.

Reviewer-style fix of my own: in 3.4 the source locator "MarquesNeves2017 Definition 4.1 and §4"
now reads "… and Section 4", since `§` is reserved for roadmap sections in this README and every
other source locator says "Section".

## What moved from the Lean to the README

Nothing. `Suggested.lean` already had the form the brief asks for: one module docstring naming the
stated headline theorems and the three not statable at the pins (the boundary double cover of 3.3
and the volume spectrum of 3.5, lacking integral currents modulo 2 on a manifold with their flat
metric; the area formula and boundary of the graph current of 1.8, lacking the graph current as a
defined object), ten definitions with real bodies that the eight theorems need, no padding (the
review's one-tactic probe failed on all eight theorems), no `set_option`, no sorried data. The file
is byte-identical to the package's. Imports are individual Mathlib modules and
`TauCeti.Analysis.Sobolev.W1p.Basic`, all present at the pins (the build elaborates them).

Signature check: I appended `#check @TauCetiRoadmap.GeometricCalculusOfVariationsDictionary.<name>`
for all 18 declarations to the file, built it once with the brief's build command (18 infos, no
error), and restored the file. Each elaborated type matches its README statement: the file has no
`variable` block, so no binder can be lost; `exists_qLipschitz_extension` quantifies C before n;
the two real-valued Sobolev theorems carry `Bornology.IsBounded ↑U`;
`integralFunctional_le_relaxedFunctional` carries nonnegativity, measurability in x, continuity and
convexity in z, with p and q free; `hasDerivAt_integral_comp_innerVariation` carries open Ω and D,
compact `closure D ⊆ Ω`, `ContDiff ℝ 1 F`, `LipschitzOnWith K u Ω` and a C^∞ (`ContDiff ℝ (↑⊤)`) ξ
with `tsupport ξ ⊆ D`; `altCaffarelli_halfSpace_stationary_iff` carries `0 < lam`, `0 < Q`. Nothing
changed.

## Supplier replacements and duplication removals

None. Library names: every backticked Mathlib and Tau Ceti name of the README was grepped at the
pins (Mathlib `Sym.ofVector`, `Multiset.sort`, `LipschitzOnWith.extend_real`,
`LipschitzOnWith.ae_differentiableWithinAt` and `LipschitzWith.ae_differentiableAt` in
`Mathlib/Analysis/Calculus/Rademacher.lean`, `MeasureTheory.Measure.euclideanHausdorffMeasure`,
`MeasureTheory.Measure.toSphere`, `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`,
`IsCoveringMap`, `Convex.toWeakSpace_closure`, `naturalParameterization`, `eVariationOn`, and the
rest; Tau Ceti `W1p.value`, `W1p.gradient`, `Wkp0.extendByZeroₗᵢ`, `mapDirichletEnergyOn`,
`riemannianVolume`, `singularCup`, `Distribution.IsIntegerRectifiable`,
`Distribution.exists_isIntegerRectifiable_of_bilipschitz`, `Distribution.lipschitzPushforward`), and
`roadmaps resolve` on the ported README reports no Lean name found nowhere. The supplier units
§§G4l and G4m are the package's two additions, applied by the worker before the port; no further
statement of the README is stated by a supplier.

Duplication sweep after the edits, by object, over the READMEs of every roadmap on main and of all
490 open roadmap pull requests at their heads (`roadmaps grep -i --readme-only`): Q-valued,
multiple-valued, Dir-minimizing, frequency function, sweepout, volume spectrum, Almgren–Pitts,
almost minimizing, (p, q)-growth, Lavrentiev, inner variation, domain variation, Alt–Caffarelli,
Möbius energy, O'Hara, Lebesgue–Serrin, energy–momentum tensor, special Q-point, graph current,
width. No second owner:

- "Q-valued" elsewhere is ℚ-valued (AnalyticNumberTheoryPartII, CharacteristicClasses) or a
  q-valued tensor index (ArithmeticTensorPricesPartII).
- Sweepouts: MinimalSurfacesInThreeManifolds (open) has Simon–Smith sweep-outs of surfaces and
  lists Almgren–Pitts outside itself; TamenessAndTheCoveringTheorem (open) uses "sweep-out" for a
  family of surfaces in a 3-manifold argument; Varifolds and PolyhedralAndCubicalComplexesDictionary
  name Almgren–Pitts only as outside or as a consumer.
- "Almost minimizing" elsewhere is almost minimizing curves (LengthSpacesAndPointedLimitsDictionary,
  open) and loop families under Ricci flow (Poincare3D); different objects.
- Domain variations: HarmonicMapsDictionary §4.3 (open) states stationarity of harmonic maps into a
  Riemannian manifold, already cited by the last Check of 6.2; FukayaTheory and AnalyticStableMaps
  use domain variations of pseudoholomorphic maps, another object.
- Energy–momentum tensor elsewhere is the Lorentzian wave-equation tensor
  (WaveEquationsOnLorentzianManifolds, GeometricWaveEquations, QuasilinearHyperbolicSystems,
  EinsteinEvolutionAndBlackHolesDictionary); LocalVariationalFieldTheory Layer 4's Noether currents
  are already compared in "Scope and ownership".
- "Graph current" in GeometricCurrents is the multiplicity-one graph of a C^(1,α) function inside
  the ε-regularity statement of §G6.3, not a definition of the graph current of a Lipschitz
  (Q-valued) map.

Ownership against open pull requests was checked by these searches over all open heads; no
declaration of `Suggested.lean` reuses a fully qualified name of another roadmap. Notions moved down
from later roadmaps: none.

## Dependency and section checks

`gate --depcheck … --movable`:

    depcheck: 119 roadmaps, 538 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

`gate --sections … --base origin/main`:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HarmonicMapsDictionary (#7289 at 1e55253); PolyhedralAndCubicalComplexesDictionary (#6414 at 03c1044)
    sections: 0 finding(s) against a20f90748540 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the ported README lists GeometricCurrents §G4l and §G4m as found nowhere: it
reads GeometricCurrents on the current main, which does not yet carry the two units this branch
adds in its first commit. That is expected and not a defect of the README.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.8 | GeometricCurrents §G2 | main | yes | integer-rectifiable currents and mass; push-forward no longer used |
| 1.8 | GeometricCurrents §G6.1 | main | yes | associated varifold |
| 1.8 | GeometricMeasureTheory §2.2 | main | yes | graph Jacobian √det(I + A*A) |
| 3.3 | GeometricCurrents §G4e | main | yes | mass modulo p |
| 3.3 | GeometricCurrents §G4f | main | yes | integral currents modulo p; class independent of the orientation |
| 3.3 | GeometricCurrents §G4h | main | yes | B_k(M; G), flat topology, continuity of ∂ |
| 3.3 | GeometricCurrents §G4l | this branch | yes | constancy modulo p with its converse, oriented and nonorientable |
| 3.3 | GeometricCurrents §G4m | this branch | yes | small fillings of cycles modulo p, M^p(S) ≤ C F^p(T) |
| 3.3 | CharacteristicClasses §1.5 | main | yes | w₁ of a real line bundle, trivial and Möbius lines over S¹ |
| 3.4 | GeometricCurrents §G4e | main | yes | |
| 3.4 | GeometricCurrents §G4h | main | yes | |
| 3.4 | GeometricCurrents §G4m | this branch | yes | B_k open and closed in Z_k |
| 3.4 | AlgebraicTopology §6.2 | main | yes | cup product |
| 3.4 | PolyhedralAndCubicalComplexesDictionary §4.2 | open head | yes | I(m, j) |

## Adversarial pass on the changed text, with spot checks

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.8 graph current as the integral | f = [[x]] + [[−x]] on (−1, 1), pieces (−1, 0), {0}, (0, 1) | piece (0, 1), sheet x: ω ↦ ∫₀¹ ω(x, x)(1, 1) dx, a segment of mass √2; four such segments, total mass 4√2; the point piece {0} contributes 0 | agrees with the Checks of 1.8 | wording (C01) |
| 7.1 polygon Check | right angle; α = π/3; α → π | α = π/2: (s² + t²)⁻¹ − (s + t)⁻², at s = t = 1: 1/2 − 1/4 = 1/4 > 0; α = π/3: (s² + t² − st)⁻¹ − (s + t)⁻², at s = t = 1: 1 − 1/4 = 3/4 > 0; α = π: (s + t)⁻² − (s + t)⁻² = 0, no divergence (straight segment); on the quarter plane ∫∫ r⁻²·r dr dφ over r < δ diverges logarithmically | holds for α ∈ (0, π) | Check generalised (N03) |
| 7.1 circle | unit circle, θ ∈ (0, π] | antiderivative −½cot(θ/2) + 1/θ: at π equal to 1/π, at 0⁺ equal to θ/12 → 0; inner integral 2/π; E = 2π · 2/π = 4 | holds | none |
| 3.3, 3.4 needs by id | section check on the ported README | 0 findings; §§G4l, G4m resolved | holds | ids (N01) |
| 2.1 square-root map | u(z) = Σ_(w² = z)[[w]] on B₁ | \|D√z\|² = 2\|1/(2√z)\|² = 1/(2\|z\|); two sheets: 1/\|z\|; ∫_(B₁) 1/\|z\| = ∫₀¹∫₀^(2π) dθ dr = 2π | holds | none |
| 2.4 frequency of the square root | r > 0 | D₀(r) = 2πr, H₀(r) = ∫_(∂B_r) 2r = 4πr², I = r·2πr/(4πr²) = 1/2 | holds | none |
| 1.4 comparison with 2-points | a, b ∈ ℝⁿ | matchings 2\|a − b\|² and 2\|a + b\|²; G = √2 min(\|a − b\|, \|a + b\|); \|[[a]] + [[−a]]\| = √2\|a\| | holds | none |
| 4.3 normalisation | W = (1 − u²)²/4, u = tanh(x₁/(√2ε)) | u′ = (1 − u²)/(√2ε), εu′²/2 = (1 − u²)²/(4ε) = W/ε; √(2W) = (1 − s²)/√2, σ_W = (4/3)/√2 = 2√2/3 | multiplicity one | none |
| 5.6 nonconvex negative gap | F = 2z⁴ − 2z² + 1 | discriminant of (2 − ν)s² − (2 + 2ν)s + (1 − ν): 20ν − 4 ≤ 0 iff ν ≤ 1/5; F(2^(−1/2)) = 1/2 − 1 + 1 = 1/2 < 1 = F(0) | ℒ(0, B) < 0 | none |
| 5.6 Maniá | u(x) = x | ∫₀¹ (x − x³)² dx = 1/3 − 2/5 + 1/7 = 8/105 | holds | none |
| 6.1 sign of the first inner variation | E = ∫u′², n = 1 | along u ∘ Ψ_t: ∫u′(y)²(1 + tξ′) dy, derivative +∫u′²ξ′; along u ∘ Ψ_t⁻¹: ∫u′²/(1 + tξ′), derivative −∫u′²ξ′ | as in Conventions | none |
| 6.1 remainder example | u = \|x\|^(5/2), ξ ≡ 1 near 0 | r_t(x) = u(x − t) − u(x) + t u′(x); r_t′(0) = u′(−t) − u′(0) + t u″(0) = −(5/2)t^(3/2) (u′(0) = u″(0) = 0) | o(t), not O(t²) | none |
| 6.2 area integrand, N = 1 | u ∈ C², W = √(1 + \|∇u\|²) | g⁻¹ = I − ∇u∇uᵀ/W², T = W g⁻¹; Σ_i ∂_i T_ji = ∂_jW − Σ_i ∂_i∂_ju ∂_iu/W − ∂_ju div(∇u/W) = −∂_ju div(∇u/W) | holds | none |
| 6.2 half-space (`altCaffarelli_halfSpace_stationary_iff`) | n = 1, u = λx⁺ | zero of x + tξ(x) at −tξ(0) + O(t²); volume part +Q²ξ(0); Dirichlet part λ²(ξ(0) − 2ξ(0)) = −λ²ξ(0); total (Q² − λ²)ξ(0) | zero iff λ = Q (λ, Q > 0) | none |
| 6.2 first variation (`hasDerivAt_integral_comp_innerVariation`) | n = N = 1, F(P) = P², u = x²/2 | direct: d/dt at 0 of ∫(u′(Ψ_t x)Ψ_t′(x))² is ∫(2u′u″ξ + 2u′²ξ′) = ∫(2xξ + 2x²ξ′) = 2∫xξ − 4∫xξ = −2∫xξ; formula: ∫(∂F(Du)[Du Dξ] − F(Du) div ξ) = ∫(2x·xξ′ − x²ξ′) = ∫x²ξ′ = −2∫xξ | agree | none |
| 1.1 isometry (`qDist_eq_dist_sortedValues`) | Q = 0; A₂(ℝ) | Q = 0: both sides 0 (empty tuples); crossing minus monotone matching = 2(b − a)(d − c) ≥ 0 | holds | none |
| 2.1 real values (`memQW1p_two_iff_sortedValues`) | Q = 0; U unbounded | Q = 0: ψ = 0, f = 0 give the left side, the right is vacuous; U of infinite measure, Q ≥ 1: left side empty (G(u, Q[[e]]) ≥ √Q/2 on {\|u\| ≤ √Q/2}), right side holds for a_i = 0 | boundedness needed, present | none |
| 5.6 (`integralFunctional_le_relaxedFunctional`) | p = ∞; no admissible sequence | sublevel sets of g ↦ ∫F(x, g) convex and norm-closed (Fatou along an a.e. subsequence), hence weakly closed in L^∞ too; empty infimum is ∞ | holds for all p, q | none |

## Unresolved

Nothing blocking. Carried for the human reviewers from the package review: the venues of the
sources read as arXiv versions, and the four sources cited only as other sources cite them
(OHara1991, HutchinsonTonegawa2000, DePauwHardt2014, Almgren1962).

## Filed text

| Filed section | In the roadmap | Status |
|---|---|---|
| Homogeneous Q-valued map | 1.5 | same |
| Differentiable Q-valued map | 1.6 | same (De Lellis–Spadaro's notion added beside it as "strongly differentiable") |
| Graph of a Q-valued map | 1.7 | reworded (Check 1 through v(Γ_u, 1), Varifolds §2.2) |
| Graph current of a Q-valued function | 1.8 | reworded (Check 3 for the extension to [−1, 1]; the push-forward notation now said to abbreviate the integral that defines G_f) |
| Q-valued Sobolev map | 2.1 | reworded (p = ∞ admitted; the Lipschitz-test clause and Check 1 for bounded Ω, both classes being empty for infinite measure and p < ∞) |
| Dir-minimizing Q-valued map | 2.3 | same |
| Almgren frequency function | 2.4 | corrected: F01 of the first design review (filed "I_x(0) = lim I_x(r), which exists because I_x is nondecreasing by Almgren's monotonicity theorem"; now: either u ≡ Q[[0]] near x, with no frequency, or H_x > 0 and I_x nondecreasing) |
| Two-valued section of a vector bundle | 1.4 | cited: HarmonicMapsDictionary §7.1 (the comparison with A₂(ℝⁿ) and the three filed Checks stated in 1.4; §7.1 states the sections, fibre distance, norm and sign cover as filed) |
| Space of Q-points | 1.1 and 1.2 | moved (special Q-points in 1.2) |
| Q-valued function | 1.3 | same |
| Cohomological sweepout | 3.3 and 3.4 | reworded ("a continuous map"; Z_n(M; ℤ/2)_0 read as B_n(M; ℤ/2), shown in 3.4 to be the path component of 0; the class of the double cover defined in 3.3) |
| Volume spectrum | 3.5 | same |
| Min-max minimal hypersurface | 4.4 (with 4.3) | same |
| Uniform nonconcentration of mass | 3.1 | same |
| F-metric in geometric min-max theory | 3.2 | same (the varifold of a current cited as GeometricCurrents §§G6.1 and G6.7) |
| Almgren–Pitts width | 4.1 | same ("PolyhedralAndCubicalComplexes (proposed)" followed to PolyhedralAndCubicalComplexesDictionary §§4.1–4.2, the name the board gave that text) |
| Almost minimizing varifold | 4.2 | reworded (spt read as the support modulo 2, GeometricCurrents §G4g) |
| (p,q)-growth condition | 5.2 | same |
| (p,q)-ellipticity condition | 5.3 | same (Check 3 with n ≥ 2) |
| Local minimizer of an integral functional | 5.4 | same |
| Lebesgue–Serrin–Marcellini relaxation | 5.5 | same, with Check 1 corrected: N01 of the third design review (filed "for w ∈ W^{1,q}(U)"; now "for w ∈ W^{1,p}(U) ∩ W^{1,q}(U)") |
| Lavrentiev gap | 5.6 | same |
| Inner variation | 6.1 | same |
| Stationary point under inner variations | 6.2 | reworded (maps into ℝ^N, the letters of Layers 5–6), with Check 1 corrected: N01 of the fourth design review (filed "along −⟨ξ, ∇u⟩"; now "along ⟨ξ, ∇u⟩" for the section's convention u ∘ Ψ_t, "−⟨ξ, ∇u⟩" for u ∘ Ψ_t⁻¹) |
| Möbius energy of a curve | 7.1 | same; the filed citation "TotalCurvatureAndFaryMilnor (pr 3336) Layer 4" is refused by the dependency check (not in the merge order before this roadmap) and recorded as a supplier citation not carried: 7.1 uses none of that layer, closed rectifiable curves and arclength being GeometricMeasureTheory §§1.1–1.2, which DifferentialGeometry names as their owner |
| Rules for this roadmap | whole roadmap | same (one place per notion; no gaps, the two notions GeometricCurrents lacked being its new §§G4l–G4m; one numbered section with its own `*Needs:*` line per definition; the filed rule on `Suggested.lean` carried in the brief's form: headline theorems and the definitions they need, the Checks in the README) |

## Beyond the filed text

- From the design and package (unchanged by the port): strongly differentiable maps, regular and
  singular points (1.9), generalised-C¹ maps (1.10), special Q-valued Sobolev maps (2.2), the
  boundary double cover as a theorem (3.3), the Allen–Cahn energy and its varifolds (4.3), relaxed
  minimizers (5.5), stability (6.2), integral functionals (5.1); the eight headline statements of
  `Suggested.lean`; the general normed-group form of the definitions of 1.1, 1.6 and 2.1; the
  negative-gap Check of 5.6; `## How to read the build`; GeometricCurrents §§G4l and G4m.
- In the port: the generalisation of the polygon Check of 7.1 to every corner angle; the sentence
  of 1.8 saying the integral is the definition of G_f.

## Doubts about the filed text

Carried from the design and package reports, unchanged and not acted on: the Lipschitz-test clause
and Check 1 of the Q-valued Sobolev map fail for Ω of infinite measure and p < ∞ (both classes
empty); the ellipticity-ratio growth in Check 3 of (p, q)-ellipticity needs n ≥ 2; the filed
"differentiable" is weaker than De Lellis–Spadaro's Definition 1.9 (carried as filed, the source's
notion added as "strongly differentiable"); the filed almost-minimizing definition uses absolute
cycles and 𝐅 on all of M, unlike Marques–Neves Definition 2.9; its Check 4 is true only through the
metric-independence of 3.2. No new doubt.


Pull request: #8626 (roadmap/geometric-calculus-of-variations-dictionary at 70ef20c)

# Review of GaussianFreeFieldSLE4Coupling (pull request #10939 at 09c5861)
**Verdict:** needs changes

**Summary.** One change is needed. The time-zero covariance comparison in §1.2 covers square-integrable disk densities, but its Lean signature excludes even the constant density 1. There are no small corrections and two format notes. Human verification is still needed for the comparison with Bonanno’s two Lean declarations.

## R01 (P2) — The signature of `start` excludes densities reaching the boundary.

The Lean version of the comparison named in §1.2, lines 106–121, cannot be applied to the same densities as `form_bounds` and `transported`. Take the zero driver and f = k = 1. The squared L² norm is π, and the Dirichlet potential π(1 − |z|²)/2 gives Q₀(1,1) = π²/4. Yet `Suggested.lean`, lines 93–95, requires two `DiskTest` arguments. Every such test vanishes on a collar of the boundary, so none equals 1 almost everywhere (Mathlib/Analysis/Distribution/TestFunction.lean, lines 67–71).

Use the two `MemLp` hypotheses of `transported` and pass the integration functionals directly to `dualCov`. This type elaborates with the same supplier prototypes. The supplier's `density` shorthand only accepts tests (TauCetiRoadmap/PlanarGaussianFreeField/Suggested.lean, lines 53–57).

```lean
theorem start (W : Driver) (hw : W 0 = 0) (f k : ℂ → ℝ)
    (hf : MemLp f 2 (volume.restrict disk)) (hk : MemLp k 2 (volume.restrict disk)) :
    meanAt W 0 f = initial f ∧
    formAt W 0 f k = dualCov disk (fun u => ∫ z in disk, f z * u z)
      (fun u => ∫ z in disk, k z * u z) := by sorry
```

## N01 — The README uses TeX delimiters and commands throughout.

In lines 5–6 and displays such as lines 55–65, use Unicode or code spans and indented formulas.

## N02 — The prototype imports two other roadmaps.

Lines 4–5 of `Suggested.lean` import the SLE and GFF prototypes. Use library imports only and name any headlines that depend on unavailable supplier carriers in the module note, keeping their full statements in the README.

## Verified sound

| statement | instances tried | values on the two sides | result | change |
|---|---|---|---|---|
| Conventions and Sample | SS height and kernel scaled | √(2π)√(π/8) = π/2 and 2π/(2π) = 1 | agree | — |
| 1.1 chart_spec | W = 0, t = 0, z = 0, w = 1/2 | i, 3i invert to 0, 1/2. log(4/2) = −log(1/2) | agree | — |
| 1.1 height and kernelAt | c(±i), z = w, z = 1 | ∓1 give interior limits ∓π/2. Diagonal and excluded pole give kernel 0 by both guards | agree | — |
| 1.1 slit_trace | W = 0, t = 1/4 | tip i maps to 0, both removed sets (−1,0] | agree | — |
| 1.1 full_area | fixed z, integers n | P(T ≤ n) = 0, expected area of union = 0 | agree | — |
| 1.2 start | W = 0, f = k = 1 | M₀ = initial = 0, Q₀ = dualCov = π²/4, test binder rejects 1 | narrower signature | R01 |
| 1.2 form_bounds | zero density, then k = −f | 0 ≤ 0 ≤ 0, Qₜ(f,−f) = −Qₜ(f,f) ≥ −Qₛ(f,f) | diagonal order only | — |
| 1.2 transported | t = 0, W₀ = 0, f = −Δe₀/(2π), k = −f | amplitudes δ₀ⱼ and −δ₀ⱼ, sum −1 = dualCov | agree | — |
| 2.1 mean_martingales | c(0) = i, c(1/2) = 3i | (−2)(−2/3) = 4/3, ∂ₜG = −4/3, drift 0 | agree | — |
| 2.1 bracket | k = −f, loss a | mixed compensation −a = (0 − 4a)/4 | agree | — |
| 2.2 characteristic_martingale | d⟨M⟩ = da, dQ = −da | −da/2 + da/2 = 0, modulus exp(−Q/2) ≤ 1 | agree | — |
| 2.2 stopped measurability | τ ≡ ∞ | every finite cut ∅, value C₀ by untopD 0, stopped σ-algebra = driver Borel | agree | — |
| 3.1 finite_horizon and Through | T = τ = 0, f = −Δe₀/(2π) | Y₀ = ξ₀, both integrals on the whole space exp(i initial(f) − 1/2) | agree | — |
| 3.1 AtStop | tests f, −f with coefficients 1,1 | summed mean 0, variance q − 2q + q = 0, both integrals P(A) | agree | — |
| 3.2 consistency | s = 1, t = 3, observe at 2 | both paths give W₁, both evaluations h(f) | agree | — |
| 3.2 extend_windows | indices ∅, then {0,2,3} | empty mass 1, glued value at 3/2 equals W₂(3/2) = W₃(3/2), R(b(h)) = h a.s. | agree | — |
| 4.1 coupling | Aₙ, cut r below or above n | intersections A ∩ {τ ≤ r} for r < n, Aₙ otherwise, limiting mass P(A) | agree | — |
| 4.1 through_of_coupling | τ ≤ T a.s., T finite | P(τ = ∞) ≤ P(τ > T) = 0 | agree | — |
| 4.2 terminal_cov | f, −f, q = lastForm(f) | mixed (0 − 4q)/4 = −q, eigenvalues 0, 2q. Empty matrix quadratic form 0 | agree | — |
| 4.2 lastKernel | zero driver, z = 0, w = 1/2 | after 1/4 kernel 0, integer infimum 0 | agree | — |
| 4.2 height_limit | angle limits 0, π | full limits π/2, −π/2 equal integer limsups | agree | — |
| 4.2 fixed_sign | z = −i/2, θ = arctan(3/4) | c(z) = (4+3i)/5, P(+) = 1−θ/π, expected height π/2−θ = m₀ | agree | — |
| 4.2 terminal | A = all drivers, f radial, Q₀ = q | integer expectations exp(−q/2) equal shifted field characteristic function since initial = 0 | agree | — |
| Worked examples | bump at 0, capped exit and radial f | lifetime 1/4, support meets Uᶜ. Reflected initial integrals cancel, imaginary part exp(−Qτ/2) sin Mτ | agree | — |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ChordalSchrammLoewnerEvolution §1.1 | yes | yes | survival, nesting and joint continuity |
| 1.1 | ChordalSchrammLoewnerEvolution §1.2 | yes | yes | conformal inverse and tip |
| 1.1 | ChordalSchrammLoewnerEvolution §2.1 | yes | yes | causal history |
| 1.1 | ChordalSchrammLoewnerEvolution §2.2 | yes | yes | based law, scale √4 |
| 1.1 | ChordalSchrammLoewnerEvolution §5.1 | yes | yes | generation given IsTip |
| 1.1 | ChordalSchrammLoewnerEvolution §5.2 | yes | yes | simple trace through κ = 4 |
| 1.1 | ChordalSLEInteriorPoint §2.2 | yes | yes | fixed point, infinite lifetime |
| 1.1 | PlanarGaussianFreeField §1.3 | yes | yes | pointed map on bounded simply connected set |
| 1.2 | PlanarGaussianFreeField §1.1 | yes | yes | L² charge bound |
| 1.2 | PlanarGaussianFreeField §1.2 | yes | yes | signed Green duality |
| 1.2 | PlanarGaussianFreeField §2.3 | yes | yes | charge Parseval |
| 1.2 | PlanarGaussianFreeField §3.2 | yes | yes | basis transport, fixed chart |
| 2.1 | ChordalSLEInteriorPoint §2.2 | yes | yes | fixed pair by two full events |
| 2.1 | StochasticCalculus §0.2 | yes | yes | versions and progressiveness |
| 2.1 | StochasticCalculus §0.3 | yes | yes | completion and augmentation |
| 2.1 | StochasticCalculus §0.4 | yes | yes | stopped paths |
| 2.1 | StochasticCalculus §1.3 | yes | yes | filtered Brownian adapters |
| 2.1 | StochasticCalculus §2.4 | yes | yes | bounded local martingales |
| 2.1 | StochasticCalculus §3.3 | yes | yes | integral process |
| 2.1 | StochasticCalculus §3.4 | yes | yes | localization |
| 2.1 | StochasticCalculus §4.1 | yes | yes | continuous bracket uniqueness |
| 2.1 | StochasticCalculus §4.3 | yes | yes | product and polarization |
| 2.1 | StochasticCalculus §5.1 | yes | yes | open-domain Itô |
| 2.2 | StochasticCalculus §0.4 | yes | yes | stopped measurability |
| 2.2 | StochasticCalculus §2.4 | yes | yes | bounded upgrade and restriction |
| 2.2 | StochasticCalculus §5.1 | yes | yes | continuous finite-variation coordinate |
| 3.1 | PlanarGaussianFreeField §2.1 | yes | yes | L² realization and distribution law |
| 3.1 | PlanarGaussianFreeField §2.2 | yes | yes | isonormal coordinates |
| 3.1 | PlanarGaussianFreeField §2.3 | yes | yes | independent standard normals |
| 3.2 | PlanarGaussianFreeField §2.1 | yes | yes | common marginal |
| 3.2 | PlanarGaussianFreeField §2.3 | yes | yes | measurable reconstruction |
| 4.2 | ChordalSLEInteriorPoint §1.1 | yes | yes | before_top, guarded observations |
| 4.2 | ChordalSLEInteriorPoint §2.1 | yes | yes | angular dichotomy |
| 4.2 | ChordalSLEInteriorPoint §2.2 | yes | yes | survival at four |
| 4.2 | ChordalSLEInteriorPoint §2.3 | yes | yes | Cauchy probability |
| 4.2 | ChordalSLEInteriorPoint §3.2 | yes | yes | passage for any a.s. tip version |

- All 8 sampled sections compared with [SS v1](https://arxiv.org/pdf/1008.2447v1), Theorem 1.3 p. 12, Propositions 2.1–2.3 pp. 13–15, Lemmas 2.4–2.7 and (2.2)–(2.6) pp. 15–19. The finite-window construction is derived here. SS uses terminal components.
- Mathlib pin 3b556f8, 6 process declarations in Probability/Process/Stopping.lean:73,446,465, Adapted.lean:264, Filtration.lean:435 and Probability/Martingale/Basic.lean:51. Stopped events also require measurability in the supremum filtration.
- Mathlib, 4 measure declarations in MeasureTheory/Measure/CharacteristicFunction/Basic.lean:256 and MeasureTheory/Constructions/{KolmogorovExtension.lean:127,BorelSpace/ContinuousMap.lean:149,155}. Finite measures and Polish path/sequence spaces suffice.
- Tau Ceti pin cfcbe3f, 5 inputs in Analysis/Complex/UpperHalfPlane/Cayley.lean:313,331, Analysis/PDE/GreenFunction/Planar.lean:58, Analysis/PDE/FundamentalSolution/Planar/Basic.lean:66 and Probability/BrownianMotion/WienerMeasure.lean:283.
- 36 references to 4 suppliers resolved. The targeted build and supplier-gap check passed. The form checks found TeX and two roadmap imports. No outside changes or fingerprint transitions. Probability has `core = true`.
- Direct elaboration succeeded with 16 admission warnings only. All 41 explicit types inspected with `#check @`, no dropped variables. None of 16 goals closed by `rfl`, `infer_instance` or `simp`. The broader §1.2 type and constant-density witness elaborated.
- Filed text: none found.

```text
depcheck: 160 roadmaps, 1121 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ChordalSLEInteriorPoint (#10935 at 58eefd6)
sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: unique stopped coupling (Summary, §4.1), 6 clauses: sample → conventions and PlanarGaussianFreeField §2.1; driver → ChordalSchrammLoewnerEvolution §2.2; centered marginal → §3.1; arbitrary a.s. finite raw stop → IsCoupling.rule; crossing-test integral → AtStop and §2.2; existence and uniqueness → §§3.1–4.1. Given the coupling, the integral identity elaborated with hτ, a.s. finiteness and stopped-event measurability.

Downstream use: full-driver conditional characteristic function (Summary, §4.2), 5 clauses: joint law → coupling; limiting height → height_limit; sign and passage → fixed_sign and ChordalSLEInteriorPoint §3.2; mixed covariance → terminal_cov; every Borel event and test → terminal. The integral signature elaborated with no additional instances.

Overlap check: read ChordalSchrammLoewnerEvolution (flow, law, trace), ChordalSLEInteriorPoint (one-mark angle, survival and passage), PlanarGaussianFreeField (charges, basis, reconstruction), ChordalConformalRestriction (restriction), LiouvilleQuantumGravityArea (random area), PlanarLoopSoupIsomorphism (occupation and Wick square), PositiveSelfSimilarMarkovProcesses and CriticalBranchingRandomWalks (no shared targets). This roadmap owns the slit integrals and joint law.

Source independence: 13 passages compared with 1 source, including five further comparisons of conventions, proofs, examples and docstrings. No borrowed wording or lists found. SS accounts for 15 of 17 distinct section, result, equation and declaration locators. The four layers do not track its contents on p. 2. §§2.1, 3.1 and 4.1 require integration, compensation and consistent windows in that order. The two Bonanno files were unavailable.

Research link: Schramm and Sheffield (2013), Lemma 2.7 and the proof of Theorem 1.3 in §5 of SS v1, use the coupling to identify the GFF zero contour and study recovery. The first disk calculations use Tau Ceti’s Cayley bijections and planar kernel with the SLE flow.

Scope: mainstream mathematics — Probability, GFF level lines. Schramm and Sheffield, Probability Theory and Related Fields 157 (2013), 47–80, verified on [Springer’s first page](https://link.springer.com/content/pdf/10.1007/s00440-012-0449-9.pdf). Neither author nor comparison author Leonardo Bonanno (leobon12) matches igor-kortchemski.

## Not verifiable

- The sources service could not classify the two GitHub file URLs at README lines 468–469. I could not verify the support restriction in Bonanno’s comparison or compare its Lean wording.

## Source issues

- **Error** in SS v1 at Proposition 2.1 proof, p. 13: the source says Hilbert–Schmidt T suffices for squared norm ⟨Tf,f⟩; it should be positive injective trace class, since eigenvalues 1/n give divergent Gaussian squared norm; affects the proof.
- **Error** in SS v1 at §2.1, p. 14: the source says arbitrary distributions can test harmonicity against the entire Dirichlet closure on B; it should be against smooth compactly supported tests in B; affects nothing.
- **Misprint** in SS v1 at Lemma 2.4, p. 15: the source says the centered map at x uses the forward map at z; it should be evaluated at x throughout; affects nothing.
- **Error** in SS v1 at Lemma 2.5, p. 16: the source says (2.3) holds for any two fixed interior marks; it should be restricted to distinct marks since the diagonal Green value is infinite; affects a stated result.
- **Misprint** in SS v1 at Lemma 2.5 proof after (2.4), p. 17: the source says the difference of forward images equals each centered image; it should be the difference of the centered images; affects nothing.
- **Misprint** in SS v1 at Lemma 2.6 proof, p. 18: the source says to add a differential in (2.7) and an area element at fixed marks; it should be the energy and the pointwise kernel respectively; affects the proof.
- **Error** in SS v1 at Lemma 2.6 proof, p. 18: the source says the pointwise martingales have a common upper bound over the supports; it should be a pair-dependent integrable bound λ² + G₀(x,y) off the diagonal for overlapping supports; affects the proof.

## For the human reviewers

- Can you verify the support restriction and any reuse against Leonardo Bonanno’s two declarations at revision bd7b80b, linked at README lines 468–469? The repository comparison was inaccessible through the sources service.

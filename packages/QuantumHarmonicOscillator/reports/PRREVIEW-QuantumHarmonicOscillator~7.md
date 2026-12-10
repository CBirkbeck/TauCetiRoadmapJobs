# Review of QuantumHarmonicOscillator (pull request #3033 at c3e0212)

**Verdict:** accepted

**Summary.** Accepted: the previous finding is repaired (the two growth statements of 4.0 are now cited from Tau Ceti and are gone from `Suggested.lean`), and the eight stated theorems, recomputed at their degenerate cases and against Dixmier, Teschl and DLMF, hold as written in the README and in the Lean file. There are three small corrections, the main one that the pinned Tau Ceti now has the Ornstein–Uhlenbeck kernel and semigroup that `Suggested.lean` still copies, and one format note; none blocks. Two facts are left for the human reviewers.

## C01 — The Ornstein–Uhlenbeck kernel, the semigroup and its `L²` contraction are now in the pinned Tau Ceti, and the Lean file still copies them

`Suggested.lean` defines `noiseKernel`, `ouKernel` and `ouSemigroup` locally (lines 143–157), and its module docstring gives as the reason that a roadmap's file cannot import another roadmap's module. At the pin these three are library declarations: `TauCeti.Probability.noiseKernel` (`TauCeti/Probability/DenoisingDiffusion/NoiseKernel.lean`) and `TauCeti.Probability.ouKernel`, `TauCeti.Probability.ouSemigroup` (`TauCeti/Probability/OrnsteinUhlenbeck/Basic.lean`), with the same bodies on `EuclideanSpace ℝ ι` for any finite `ι`. So `hasSum_groundStateTransform_ouSemigroup` is stated about a private copy of a library object, and an implementer has to bridge the two. Only `mehlerKernel` is not in the library.

The same file has `TauCeti.Probability.eLpNorm_ouSemigroup_le_eLpNorm` and `TauCeti.Probability.memLp_ouSemigroup` (for `t ≥ 0` and `1 ≤ p ≤ ∞`), which are exactly what step (iv) of the route of 3.1 needs; that step and the *Needs:* line of 3.1 reach the `L²` contraction through Nelson's hypercontractivity (OrnsteinUhlenbeckSemigroup 3.3 at `p = q = 2`), a far heavier theorem than the route requires.

The smallest change: import `TauCeti.Probability.OrnsteinUhlenbeck.Basic`, state 3.1 with `TauCeti.Probability.ouSemigroup` (at `ι = Fin 1`) and define `mehlerKernel` alone locally; in 3.1 name the two library lemmas in step (iv) and in the *Needs:* line, and list the declarations under "From Tau Ceti". No statement changes.

## C02 — The route of 4.0 does not use the polynomial growth of the seminorms that the layer says it rests on

The introduction of Layer 4 says the convergence of Hermite expansions in Schwartz space "rests on the polynomial growth of the Schwartz seminorms of the Hermite functions proved in Tau Ceti" (line 435), the *Needs:* line of 4.0 lists `TauCeti.exists_seminorm_hermiteSchwartzMap_le` and `TauCeti.exists_hermiteSchwartzMap_le_of_continuous`, and the Dependencies of the layer repeat it (line 634). The route of 4.0 uses neither: it bounds the remainder `f − Σ_{n ∈ F} cₙ hₙ` directly from the ladder relations, Parseval's identity and the inequality `sup v² ≤ ‖v‖₂² + ‖v′‖₂²`. Only step (ii) of 4.2 uses a growth bound (the complex one), and 4.2 in turn lists 4.0 although its steps (i)–(iii) rerun the argument instead of citing 4.0.

The text would be accurate as "It begins with the convergence of Hermite expansions in Schwartz space; 4.2 uses the polynomial growth of the Schwartz seminorms of the Hermite functions proved in Tau Ceti", with the two growth theorems taken off the *Needs:* line of 4.0 (they stay cited in the section). The description's clause "which the route uses" has the same slip.

## C03 — Mehler's formula for complex `z`, the input of 4.1, has no owner but a DLMF equation

The route of 4.1 starts from DLMF 18.18.28 at `z = e^{−(ε + it)}` and the *Needs:* line says "DLMF 18.18.28 for complex `z`". DLMF states the identity for `|z| < 1` without proof, and no layer here, no supplier section and no pinned declaration proves it off the real axis, so an implementer of 4.1 meets an unproved identity with no route. The real case is at hand: OrnsteinUhlenbeckSemigroup 1.2 (`hasSum_mehlerKernel` at `d = 1`, `ρ = e^{−t} ∈ (0, 1)`) with the last clause of 3.2 gives `Σ ρⁿ hₙ(x) hₙ(y)` equal to the right side at `z = ρ`.

Two sentences in the route would close it: both sides are holomorphic in `z` on the unit disc (the series by the absolute convergence of step (a), which `TauCeti.hermiteFunction_sq_le` also gives; the right side because `Re(1 − z²) > 0`), they agree on `(0, 1)` by OrnsteinUhlenbeckSemigroup 1.2, hence on the disc by the identity theorem. Add OrnsteinUhlenbeckSemigroup 1.2 to the *Needs:* line of 4.1.

## N01 — The locator of step 4 of 2.1

Step 4 cites "Dixmier, p. 267"; the argument (the sequence in `X` approximating a vector of the domain of `T`) begins in the last lines of p. 266. "pp. 266–267" is exact.

## Previous findings

- R01 (the first two statements of 4.0 are theorems of the pinned Tau Ceti) — repaired: "The polynomial growth of the seminorms along the Hermite functions is in Tau Ceti … and is cited here, not restated" (4.0, lines 444–446); `Suggested.lean` states eight theorems, and its docstring names the two library theorems; the scope section lists the growth under "Already in the library" (line 658).
- C01 (scope clause on SegalBargmannSpaceAndCoherentStates) — repaired: "develops, with the ladder theorem here instantiated on the Fock space as an Example" (lines 677–678).
- C02 (complex transfer in 4.2) — repaired: "this is `TauCeti.exists_seminorm_complexHermiteSchwartzMap_le`" (line 584), with the four names on the *Needs:* line.
- C03 (description counted ten headlines) — repaired: the description says "its 8 headline theorems are `sorry`".
- N01 (Mathlib bullet for 4.0) — repaired: the bullet lists `WithSeminorms.tendsto_nhds` and `tendsto_tsum_compl_atTop_zero` (lines 700–701).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `exists_nat_eigenvalue_eq` | `V = 0`; `μ = 0`; ℤ-shift `a e_k = (½+k)e_(k−1)`, `b e_k = e_(k+1)` | vacuous; `‖ax‖² = 0`, `n = 0`; `(ab−ba)e_k = e_k`, `ba e₀ = ½e₀`, `⟪ae₁,e₀⟫ = 3/2 ≠ 1 = ⟪e₁,be₀⟫` | holds; adjoint relation needed | none |
| 1.2 `vacuum_tower` | `n = 0, 1`; Fock basis; `ker a = 0` | `ab = ba + 1`; empty product `1`; `bⁿaⁿe_m = m!/(m−n)! e_m`; `‖bⁿe₀‖² = n!`; both sides `0` on `C_c^∞` | holds; Lean list product = falling factorial | none |
| Layer 1, second Example | `ℓ² ⊗ F`, `c₀₀ ⊗ F` | `Σ 2^(−k)ε_k` not a finite combination; kernels `ℓ²`, `c₀₀` not isometric | as stated | none |
| 2.1 `rellich_dixmier`, statement | Schrödinger pair; `H = 0`; `H = ℂ`, `P = Q = 0`; `C_c^∞(0,1)`; `n = 0` | `(Q+iP)hₙ = √(2n)hₙ₋₁`; `κ` empty; `0 ≠ −iξ`; `‖Q̄‖ ≤ 1 < 3/2 = ‖Q̄e(k,1)‖²`; `√(0/2) = 0` kills `e(k, 0−1)` | holds; both hypotheses needed | none |
| 2.1 route | `SR`, `RS`; phases; word bound | `SR = P²+Q²−1`, `RS = P²+Q²+1`; `A((−i)ʲε_j) = √j(−i)^(j−1)ε_(j−1)`; `∏√(2(n+i+1)) = 2^(m/2)√((n+m)!/n!) ≤ 2^(n/2)2ᵐm!` | agrees with Dixmier pp. 265–267 | N01 |
| 2.1 against Dixmier, Théorème 1 | hypotheses and conclusion | Dixmier: closed Hermitian `P`, `Q`, dense stable `X`, CCR on `X`, `P²+Q²` e.s.a. on `X`; README: same on the restrictions, conclusion on their closures | supported; README not narrower | none |
| 3.1 `hasSum_groundStateTransform_ouSemigroup` | `g = Heₙ`; `t = 0`; `t = −1` | `W(Heₙ/√n!) = hₙ`; `∫|Wg|² = (2π)^(−1/2)∫e^(−u²/2)g²`; point mass; `P₋₁He₂ = e²x²−1 ≠ e²x²−e²` | holds for `t ≥ 0` | C01 |
| 3.2 `heat_eq_mehlerHeatKernel` | trace; diagonal; transport; `t = 0` | `Σe^(−t(n+½)) = 1/(2 sinh(t/2))`; `(2(cosh t−1))^(−1/2)` = same; both sides `ρ^(1/2)(π(1−ρ²))^(−1/2)exp(−((x²+y²)(1+ρ²)−4ρxy)/(2(1−ρ²)))`; `0^(−1/2) = 0` | holds for `t > 0` | none |
| 4.0 `hasSum_hermiteSchwartzMap_expansion` | `f = h₃`; `f = 0`; inputs of the route | `cₙ = δ_{n3}`; zero series; route uses ladder, Parseval, `sup v² ≤ ‖v‖₂²+‖v′‖₂²`, no growth theorem | holds; not in pinned Tau Ceti | C02 |
| 4.1 `propagator_eq_mehlerPropagatorKernel` | `t = π/2`; `ε → 0`; `f = (1+|y|)^(−1)` | kernel `e^(−iπ/4)(2π)^(−1/2)e^(−ixy)`; `1−z² → 2 sin t·e^(i(π/2−t))`, exponent `(i/2)(−u²tan(t/2)+v²cot(t/2))` both sides; `|Kf|` not integrable | holds; `L¹` needed | C03 |
| DLMF 18.18.28 against 3.2, 4.1 | times `π^(−1/2)e^(−(x²+y²)/2)` | `Σzⁿhₙ(x)hₙ(y) = (π(1−z²))^(−1/2)exp((2xyz−(x²+y²)z²)/(1−z²)−(x²+y²)/2)` | as the README reads it | none |
| 4.2 `heisenberg_rotation` | `hₘ`-coefficients; `t = π`; generator | both sides `√((m+1)/2)e^(−it(m+3/2))c_(m+1)+√(m/2)e^(−it(m−½))c_(m−1)`; `U = −i·parity`; `i[H,Q] = P` | holds for real `t` | none |
| Conventions | `hₙ`; halving; Fourier | `TauCeti.hermiteFunction`: `Heₙ(√2x)e^(−x²/2)/√(n!√π)`; `hermiteOscillatorCLM f = (−f″+x²f)/2`; `𝓕Φₙ = (−i)ⁿΦₙ`, `Φₙ = (2π)^(1/4)hₙ(√(2π)x)` | agree with the pin | none |
| Copied `ouKernel`, `ouSemigroup`, `noiseKernel` | pinned Tau Ceti | `TauCeti.Probability.ouKernel t = noiseKernel (exp (−2t))`, `ouSemigroup t f x = ∫ f ∂ouKernel t x`: same bodies | duplicates of library definitions | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | UnboundedOperators §5.3 | yes (main) | yes: `CommonInvariantDomain`, `action`, `restricted` identical; `nelson_essential_selfAdjoint` with per-vector `C, R > 0`, no commutation | copy agrees |
| 2.1 | VonNeumannAlgebras V10.ClosedOperators | yes (main) | yes: `T*T`, `TT*` self-adjoint and positive, polar partial isometry | |
| 2.1 | SelfAdjointSpectralTheory SA-E01, E03, E08, E09, E10, E13 | yes (main) | yes: each as the route uses it | |
| 2.1 (Check) | UnboundedOperators §5.6 | yes (main) | yes: Schwartz space a graph core of the oscillator | Check only |
| 3.1 | OrnsteinUhlenbeckSemigroup 1.1, 1.2, 2.4, 3.3 | yes (main) | yes: `ouKernel_eq_withDensity` (`t > 0`), `ouSemigroup_hermiteProd` (`t ≥ 0`), `eLpNorm_ouSemigroup_le` | C01 |
| 3.2 | OrnsteinUhlenbeckSemigroup 1.2 | yes (main) | yes: `mehlerKernel`, density for `t > 0` | |
| Conventions | QuantumFoundations §9.2 | yes (main) | yes: `H = 2N+1`, functional calculus on Hermite coefficients | |
| 4.2 (prose) | MetaplecticAutomorphicForms §§0.18, 1.3, 2.4c; ThetaKernelsForUnitaryDualPairs §3.45(ii) | yes (main) | yes: smooth vectors = Schwartz; pairs `(g, A)`; `exp(θJ)` acts by `e^{−i(k+N/2)θ}` | not suppliers of a route |

- Downstream use: `rellich_dixmier` (the roadmap's uniqueness theorem), 6 clauses: common invariant domain → UnboundedOperators §5.3 (copied); symmetry → Mathlib `LinearPMap.IsFormalAdjoint`; CCR → `action`; essential self-adjointness → `LinearPMap.closure`, `IsSelfAdjoint`; Hilbert basis → Mathlib `HilbertBasis`; Heisenberg matrices → stated. In `Suggested.lean`; elaborates with `[CompleteSpace H]`.
- Downstream use: `propagator_eq_mehlerPropagatorKernel` (used by FractionalFourierTransform 3.1), 5 clauses: `0 < t < π` → stated; `U` on the Hermite basis → `TauCeti.hermiteFunctionLp`; `f ∈ L² ∩ L¹` → `Integrable`; kernel → `mehlerPropagatorKernel`; class equality → `MemLp.toLp`. In `Suggested.lean`.
- Downstream use: `hasSum_hermiteSchwartzMap_expansion` (used by HermiteExpansionsOfTemperedDistributions and FractionalFourierTransform), 3 clauses: real Schwartz `f` → Mathlib `SchwartzMap`; coefficients → `TauCeti.hermiteFunction`; convergence in the Schwartz topology → `HasSum` with `TauCeti.hermiteSchwartzMap`. In `Suggested.lean`.
- Source locators checked against the text: 8 (Dixmier p. 264, Théorème 1 p. 265, proof pp. 265–267, the step on pp. 266–267; Teschl 2nd ed. §8.3 pp. 212–214 with the ladder argument on p. 213, Theorem 8.6 pp. 214–215; DLMF 18.18.28, 18.14.9).
- Library declarations opened at the pin: 38 (Tau Ceti Hermite function, ladder, oscillator, Parseval, Schwartz, Fourier and Gaussian-basis files; the nuclear gauge, approximation numbers and diagonal operators; `TauCeti.heisenberg`; `TauCeti.Probability.ouKernel` and its file; Mathlib Schwartz maps, `LinearPMap`, Gaussian measures, `WithSeminorms.tendsto_nhds`), all present.
- Cross-roadmap citations resolved: 25 sections of 8 roadmaps on main, and the three open roadmaps that cite this one (their citations of 1.1–1.2, 4.0, 4.1, 4.2 match this head).
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (8 theorems). One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) on a scratch copy: none of the 8 closes. The elaborated types of the 20 declarations compared with the README statements: equal; no section variable lost (`CommonInvariantDomain.action` and `.restricted` keep `H` and its instances). Automatic checks: all passed.
- Dependency check: `depcheck: 30 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder against the base.
- The pull request's title and description against this head: a new roadmap, 8 theorems, 11 definitions, the three imports, the suppliers: all as the head has them; one clause is in C02.

Overlap check: read FractionalFourierTransform, HermiteExpansionsOfTemperedDistributions, SegalBargmannSpaceAndCoherentStates, OrnsteinUhlenbeckSemigroup, OrthogonalL2Bases, SchrodingerOperatorsAndSpectralTypes; the Ornstein–Uhlenbeck kernels and Mehler's formula for the Gaussian measure are owned by OrnsteinUhlenbeckSemigroup (and, for the kernel and semigroup, now by Tau Ceti, C01); the ladder theorem, the Rellich–Dixmier theorem, both oscillator kernels, the rotation and the Schwartz convergence of Hermite expansions are owned here and cited by the three open roadmaps; nothing else shared.

Source independence: 9 passages compared with 3 sources (Dixmier, Teschl, DLMF), none shared beyond formulas the mathematics forces; largest share DLMF, 5 of 12 in-text locators (four of them the single equation 18.18.28), then Dixmier with 4; contents compared with Dixmier (three sections) and DLMF §18.18: independent.

Research link: Layer 2 is the uniqueness theorem of Dixmier (1958) for the canonical commutation relation, sharpening Rellich (1946); Layers 3–4 are Mehler's formula (DLMF 18.18.28) for the oscillator semigroup and unitary group, linked to the Ornstein–Uhlenbeck semigroup and, in 4.2, to the metaplectic action of rotations. Rests on the README and on Dixmier's text.

## Not verifiable

- Rellich (1946): not read; the README cites it through Dixmier, whose p. 264 supports what is said of it.
- The physlib development named in the scope section was not compared with `Suggested.lean`.
- The copies of the Ornstein–Uhlenbeck definitions were compared with the pinned Tau Ceti by reading the two bodies, not by elaboration: the library module is not among the built ones.

## Source issues

- **Misprint** in Teschl, *Mathematical Methods in Quantum Mechanics*, 2nd ed., at the proof of Theorem 8.6, p. 215: the source says the resolvent of `AA*` on its kernel contributes `+(1/z)` times the kernel projection and ends with `A R A* + 1`; it should be `−(1/z)` times the projection, ending with `A R A* − 1` as in (8.50); affects nothing.

## For the human reviewers

- Licence: the README (scope section, "Related formal work") names the physlib library's oscillator development and says nothing is taken from it; this review did not compare `Suggested.lean` with that repository.
- Scope: six targets (1.1, 1.2, 3.1, 4.0, 4.1, 4.2) are marked "Proved here" and carry no refereed locator for the statement itself; the cited sources are Dixmier (Compositio Math., 1958), Teschl (AMS, 2014) and DLMF.

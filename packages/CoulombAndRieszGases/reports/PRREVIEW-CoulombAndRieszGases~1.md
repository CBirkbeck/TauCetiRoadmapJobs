# Review of CoulombAndRieszGases (pull request #5420 at 90c5486)

**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons: the Lean statement of the Caffarelli–Silvestre extension identity is vacuous (its test functions are analytic with compact support, hence zero), the Lean Gamma law is false in dimension zero, and the planar logarithmic equilibrium measures of the segment, the circle and the disc are also owned by the open roadmap AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, which this README never names. The mathematics of the README itself held up: every Check and constant I recomputed agrees, and the sampled locators into Serfaty, Dragnev–Orive–Saff–Wielonsky and Armstrong–Serfaty state what is claimed. There are nine small corrections and one format note, none blocking; two points are left for the human reviewers.

## R01 (P1) — The extension identity `div_weight_grad_gasKernel` is stated for `ContDiff ℝ ⊤` test functions of compact support, and the only such function is zero

An implementer can close this headline without touching the kernel, so the acceptance test does not test the Caffarelli–Silvestre identity of §1.4. At the pinned Mathlib the smoothness index is a `WithTop ℕ∞` and `⊤` there is `ω`: `ContDiff ℝ ⊤ φ` says that `φ` is analytic (`contDiff_omega_iff_analyticOnNhd`). An analytic function on `EuclideanSpace ℝ (Fin d) × ℝ` with compact support vanishes near some point, hence everywhere by the identity theorem, and both sides of the statement are then `0`. I checked this by elaboration: from `hφ : ContDiff ℝ ⊤ φ` and `hφc : HasCompactSupport φ` on that space, `φ = 0` follows in a dozen lines from `AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero`.

The repair is one token, in `Suggested.lean` line 534: `ContDiff ℝ ∞ φ` with `open scoped ContDiff` (the spelling Tau Ceti's `PoincareInequality` uses), or `ContDiff ℝ (⊤ : ℕ∞) φ`. With smooth test functions the statement is the README's, and its constant is right: I recomputed the flux `∫_{S^d} |ω_{d+1}|^γ dω = 2π^{d/2}Γ((s + 2 − d)/2)/Γ(s/2 + 1)`, and the values `c_{1,0} = 2π`, `c_{2,1} = 4π`, `c_{2,3/2} = 8π/3`.

## R02 (P2) — The Gamma law `gasMeasure_map_sum_eq_gammaMeasure` is false when `E` has dimension zero

The README states the law for `n, d ≥ 1` (§2.3, line 936); the Lean statement (line 813) has no hypothesis on `finrank ℝ E`, unlike its neighbour `gasMeasure_map_sum_eq_stdGaussian`, which carries `0 < finrank ℝ E`. Take `E` a point and `N = 0`: homogeneity forces `V 0 = 0`, the Hamiltonian of the single point is `0`, the weight is `1`, so `Z` is the positive finite mass of the point, both hypotheses on `Z` hold, and the law of `β · 1 · V(x₀)` is the Dirac mass at `0`. The right side is `gammaMeasure 0 1`, which is the zero measure at the pin, since `Real.Gamma 0 = 0` makes `gammaPDFReal 0 1` vanish (I checked `gammaMeasure 0 1 = 0` by elaboration). A probability measure is not the zero measure.

Add `(hE : 0 < finrank ℝ E)` to the statement, as in the Gaussian law beside it. For `N ≥ 1` in dimension zero the hypothesis `Z ≠ 0` already fails, so nothing else is needed.

## R03 (P2) — The logarithmic equilibrium measures of the segment, the circle and the disc in the plane have a second owner, an open roadmap this README does not name

Two roadmaps would each carry these statements with their own definitions of equilibrium measure and of quasi-everywhere, and nothing says which one a consumer cites. The open roadmap AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials (pull request #3488) owns, in its §§1.2–1.4, the equilibrium measures of compact subsets of `ℂ` for the logarithmic kernel: existence, uniqueness, Frostman's theorem and the characterization by it, and in §1.4 (`TauCetiRoadmap/AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials/README.md`, lines 247–257) the arcsine law as the equilibrium measure of `[−1, 1]` and of `[a, b]`, and the normalized arc measure as that of a circle and of the closed disc, with potential `−log max(|z − c|, r)`. This README states the same objects as its own: the arcsine law of `[a, b]` and of the segment `[a, b] × {0}` for `d = 2` (§1.2, lines 286–289, and `isGasEquilibrium_arcsine`), `σ_R` as the equilibrium measure of the sphere and of the closed ball, which for `d = 2`, `s = 0` are the circle and the disc (§1.5, lines 512–516), Newton's theorem for `d = 2` (line 529), and, through the field `0` on `K` and `+∞` off it, the general problem on a compact set. Its scope section claims them ("problems on closed subsets of `ℂ` other than those of §1.2" are outside, lines 1085–1087) and names RieszPotentialTheory and RandomMatrices but not that roadmap.

The smallest change is the one already made for RandomMatrices: a bullet in the scope section saying that AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials §§1.2–1.4 owns the logarithmic equilibrium measures of compact subsets of the plane without external field, that the case `d = 2`, `s = 0`, `V = 0` on `K` of §1.2 and the planar cases of §1.5 agree with it, and which of the two a consumer cites; the planar segment, circle and disc then stand here as agreements (Checks), or cite its §1.4. If this roadmap is meant to be the owner instead, say so there and why. Neither roadmap is on main, so the order between the two is the authors' to state.

## C01 — The Lean Fourier form states only the case the supplier owns

`gasInteraction_eq_integral_fourier` is stated for `0 < s < d`, which is RieszPotentialTheory §2.1's `rieszEnergyDiff_eq_integral_fourier` with `μ₂ = 0`, multiplied by `s⁻¹` (`A(n, α)⁻¹ = sC_{d,s}` for `α = d − s`; I checked the two constants agree). The case this roadmap adds, `−2 < s ≤ 0` for differences of measures of the class `P_s`, is the one the module docstring lists as not stated. §1.1 says of positive definiteness that the case `s > 0` is the supplier's rescaled; §1.4 would say the same of the Fourier form, and the Lean file would state the case `s ≤ 0`, or mark the present statement as the comparison with the supplier.

## C02 — The finiteness of `Z_{N,β}` is stated with a threshold that the fixed-temperature regime never meets

§2.2 (line 858) and `gasPartitionFunction_lt_top` give `Z_{N,β} < ∞` under (A4) with `θ` once `βN^{−s/d} ≥ θ/(N − 1)`. At fixed temperature `βN^{−s/d} = θ/N < θ/(N − 1)`, so the item does not give the finiteness that the second principle needs with the `θ` of its own hypothesis (A5), and (A5) at `θ` does not give (A4) at a smaller value, `V + g₋` being unbounded above. The same computation gives more: `½∑_{i≠j} g(x_i − x_j) ≥ (N − 1)∑ g₋(x_i) − C`, so `H_N ≥ N∑(V + g₋)(x_i) − ∑ g₋(x_i) − C ≥ N∑(V + g₋)(x_i) − C`, and `Z_{N,β} < ∞` once `βN^{−s/d} ≥ θ/N`. Stating the item with `θ/N` covers both regimes.

## C03 — The page numbers given for [S] are not those of the arXiv version the README names

The Conventions say the locators are those of arXiv:2407.21194 "with its theorem numbers and printed pages". The theorem and equation numbers agree with the arXiv text (v1 of 30 July 2024, the one I read); the pages do not: Lemma 2.4 is on printed p. 31 (README: 27), Theorem 2.1 on p. 33 (29), Proposition 2.14 on p. 40 (36), Proposition 2.16 on p. 49 (45), Theorem 2.2 on p. 55 (51), Proposition 3.5 on p. 59 (55), Theorem 3.3 on p. 65 (61), and (1.1.2) on p. 7 (5): a shift of 4 in Chapters 2–3 and of 2 in Chapter 1. Either correct the pages or say which copy they belong to.

## C04 — Two hypotheses and conclusions of Theorem 2.2 are not transcribed as the sources print them

In §1.7 (line 706) the planar tail condition is written with the weight `|x|² log²|x|`; [S, (2.5.19)] and [AS22, (1.16)] both have `|x| log²|x|`. The README's condition is the stronger one, so the item stays true, but it is not the cited hypothesis. In the entropy item (line 727) the bound is written `∫_{Σᶜ} μ_θ log μ_θ ≤ C/√θ`; [S, (2.5.29)] and [AS22, (1.27)] bound the absolute value, and the one-sided form follows from `μ_θ ≤ C` and the mass bound alone, so the content of the estimate, the lower bound, is lost. Write `|x| log²|x|` and the absolute value.

## C05 — "Their potentials must be halved" does not repair the semicircle example

The remark opening the Checks of §1.2 (line 357) says the examples of [S, Example 2.12] are those of [SZ, Example 2.16] and become right when the potentials are halved. That holds for the circle law (`|x|²` to `|x|²/2`). For the semicircle on `[−2, 2]`, printed in both texts for `V = x²`, halving gives `x²/2`, whose equilibrium measure in the present normalization is the semicircle on `[−√2, √2]` by the README's own scaling law; the README's Check rightly uses `x²/4`. Say that the one-dimensional example needs `x²/4`.

## C06 — The Summary says the roadmap follows Serfaty's lectures, which is neither the project's practice nor accurate

"following Serfaty's *Lectures on Coulomb and Riesz gases*" (line 4) presents a source's exposition as the plan, and it undersells the text: §§1.1, 1.5, 2.3 and 2.4, the range `−2 < s < d`, weak confinement and the continuity hypothesis of the low-temperature principle are not in those lectures. Name it as the main source of §§1.2–1.4, 1.6–1.7 and 2.1–2.2 instead, or drop the clause; the locators already carry the credit.

## C07 — The description says "at all temperature regimes"; the README excludes `θ → 0`

The description's Layer 2 bullet reads "large deviations of the empirical measure at all temperature regimes". The head states two regimes, `θ → ∞` and `θ` fixed, and its scope section lists "the case `θ → 0`" as outside. The text that would be right: "for `θ → ∞` and for fixed `θ`".

## C08 — The Harnack step of the optimal-regularity route is applied to a function that is not harmonic

In the route of §1.6 (line 670), "Harnack's inequality for `u + M|x − x₀|²/(2d)`" cites PDE §3.3, whose inequalities are for nonnegative harmonic functions; that function has Laplacian `Δu + M`, between `0` and `2M`. The usual argument splits `u` on `B(x₀, 2r)` into its harmonic extension and a remainder bounded by `CMr²`, and applies Harnack to the harmonic part plus `CMr²`. Say that, so that the input the route names is one the supplier states.

## C09 — The module docstring does not separate what is not statable from what is left out

The docstring lists the targets "not stated here" without saying of any that a carrier is missing. Several of the Summary's headline items in that list are statable with what the file already defines: the law of large numbers and the propagation of chaos (`empiricalMeasure`, `gasMeasure`, `ProbabilityMeasure`), and the electric energy in the Coulomb case. Either state them, or say in the docstring which omissions are by choice and which lack a carrier, and which carrier.

## N01 — Twenty-two names in code font are declared nowhere

For example `gasEnergy_convexCombination`, `gasPotential_uniformSphere`, `IsThermalEquilibrium.density_boundary_layer` and `gasMeasure_eq_ginibreEigenvalueLaw`: a reader who searches `Suggested.lean` for them finds nothing and cannot tell a proposed name from a declared one. Write them as proposed names in prose, as the docstring already says of these targets.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 lower bounds, `kappa` | `s<0`: `p=−s`; `s=0`; `x=y`, `x=0` | `|x−y|^p ≤ max(1,2^{p−1})(|x|^p+|y|^p)`; `−log|x−y| ≥ min − log 2`; `⊤ ≤ ⊤` | true | none |
| 1.1 positive definiteness Checks | `δ₀−δ₁`, `d=1,s=−1`; `σ₁−σ₂`, `d=2,s=0` | `2 = 2∫₀¹1`; `0 − log 2 + 2 log 2 = log 2` | agree | none |
| 1.1 Laplacian identities | `d=4,s=0`; `d=3,s=2`; general `Δ|x|^{−s}/s` | `−2|x|^{−2} = −4g₂`; `|x|^{−4}`; `−(s+2)(d−2−s)g_{s+2}` | agree | none |
| 1.2 Frostman constant, circle and semicircle | `V=|x|²/2`, `d=2`; `V=x²/4`, `d=1` | density `2/(2π)=1/π`, radius 1; `E=1/8+1/4=3/8`, `c=3/4−1/4=1/2`, `h(0)=1/2` | agree | none |
| 1.2 Coulomb ball, Riesz quadratic | `d=3`; `s=d−2` in `R^{s+2}`; `d=1,s=1/2,V=x²` | `c=3/2`, boundary equality; `R^d=1`; `R^{5/2}=2.3176`, `R=1.3996`, `2R²=3.918` | agree | none |
| 1.2 minimality example, energy gap | `μ((t,∞))=t^{−7/10}`; `ν=δ₀`, `d=1,s=−1` | `P(min>t)=t^{−7/5}` integrable, `∫|x|=∞`; both sides `1/6` | agree | none |
| 1.2 weak confinement and non-existence | `V=−a|x|^{−s}` for `|x|≥1`; [DOSW] with `Q=sV` | `s|x|^s(V−V∞)=−sa`; (2.9), (2.12) match after `Q=sV` | agree with Thm 2.4 (i), (iii) | none |
| 1.2 `isGasEquilibrium_dirac` | `p=3/2`, `ν=½(δ_a+δ_{−a})` | `∬|x−y|^p=2^{1/2}a^p ≤ 2a^p`; `h+V=(γ−1)|x|^p/p ≥ 0` | true | none |
| 1.3 thermal energy, `thermalEnergy` | algebra of (2.5.3); kernel for `s=0`, `−1≤s<0`, `s>0` | `θ⁻¹KL = θ⁻¹∫μ log μ + ∫(V+g₋) + θ⁻¹log ū`; kernel `≥ −log 2`, `≥ 0`, `≥ 0` | Lean equals README | none |
| 1.4 constants | `c_{1,0}`, `c_{2,1}`, `c_{2,3/2}`, `c_{0,s}`; `κ_{1,0}`, `κ_{2,0}`, `κ_{3,1}`, `κ_{d,d−2}`; `C_{1,1/2}` | `2π`, `4π`, `8π/3`, `2`; `π`, `2π`, `4π`, `|S^{d−1}|`; `2` | agree | none |
| 1.4 `div_weight_grad_gasKernel` | `φ` analytic with compact support | `φ = 0` proved; both sides `0` | vacuous | R01 |
| 1.4 Fourier form | `A(n,α)⁻¹` against `sC_{d,s}` | `π^{s−d/2}Γ((d−s)/2)/Γ(s/2)` both | supplier's statement rescaled | C01 |
| 1.4 electric energy Check | uniform ball, `d=3` | `(4π)⁻¹(4π/5+4π)=6/5`, equals §1.5's energy | agree | none |
| 1.5 spheres | `d=3` closed form; `d=4,s=1,ρ=½`; `a_{3,−1}`, `a_{4,1}`, `b_3`, `b_2`; Gauss sum | `((1+ρ)^{2−s}−|1−ρ|^{2−s})/(2ρ(2−s))`; `0.96769`; `4/3`, `8/(3π)`, `½−log 2`, `0`; duplication identity holds | agree | none |
| 1.5 uniform balls, polyharmonic | `d=3,2,1`; `d=4,n=2` | `h(0)=3/2`, energies `6/5`, `¼−log R`, `−2R/3`; `P_{4,2}=−4` | agree | none |
| 1.5 radial Coulomb equilibria | four Checks; `(h+V)′` | `w=r³−1`, `R₀=2^{1/3}`; `c=0`; `c(0.4)=0.8412`; `c=m/2`; `r^{1−d}(w−F)` | agree; Lean vacuous-true without moment | none |
| 1.6 obstacle problem | circle law; shallow points; constants `M ≥ sup ψ` | `ζ=(r−1)²+O(·³)`; `ω=[−1,1]∪{±2}`; constants solve (2.3.4) | README right, [S] uniqueness wrong | source issue |
| 1.7 thermal approximation | [S, Thm 2.2], [AS22, Thm 1] line by line | `θ>2`, (2.5.23)–(2.5.33) match; weight `|x|` not `|x|²`; `|·|` in (2.5.29) | statement true, two transcriptions off | C04 |
| 2.1 Γ-convergence Checks | Hermite zeros; `s=−1` lattice | `∑1/(x_i−x_j)=Nx_i/2` after `x=N^{−1/2}y`; `x_k=(2k−N−1)/N` | agree | none |
| 2.2 large deviations | rate against RandomMatrices §9.3; Jensen Check; counterexample `V=0` on a segment | `β(E−3/8)=(β/2)(E_V−3/4)`; `−¾N²+N/4+N(log 2π−½)`; limits `−M−C` against `≥ −½log 2` | agree; continuity needed | source issue |
| 2.2 partition function | fixed `θ`: `βN^{−s/d}=θ/N` | `θ/N < θ/(N−1)`; bound holds with `θ/N` | item true, too weak | C02 |
| 2.2 `gasMeasure_eq_betaGasMeasure` | `betaGasWeight` at the pin | `exp(−βH_n)=∏|x_i−x_j|^β exp(−(βn/2)∑2V)`; diagonal `0=0` | equal | none |
| 2.3 exact laws | Ginibre, Hermite, `n=1`, means; `dim E=0,N=0` | shapes `N+βN(N−1)/4`, `N/2+βN(N−1)/4`; `2/β+(N−1)/2`; Dirac against zero measure | README true; Lean false at `d=0` | R02 |
| 2.4 functional inequalities | `g″`; `s=0,V=x²/4,f=∑x_i`; `n=1`; `β=1` capacity | `(s+1)u^{−s−2} ≥ 0`; `Var=2/β=C·n`; `1/(βκ)`; `∫₀t^{−β}=∞` iff `β≥1` | agree | none |
| `gasEnergy_map_smul`, `gasEnergy_zero_map_smul` | `V=⊤`, `V=⊥`, `x=y`, any mass | `c(a+b)=ca+cb` in `EReal` for `c>0`; shift by `−½log t` | true as stated | none |
| binders of all 80 declarations | `#check @name` on a copy | each carries `FiniteDimensional`, `MeasureSpace`, `BorelSpace`, `IsAddHaarMeasure` | none lost | none |
| one-tactic probe | `rfl`, `simp`, `infer_instance`, `exact?` on 58 theorems | 55 remain open; 3 time out in `rfl` | no padding found | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RieszPotentialTheory §1.1 | yes | yes | spatial means, [L, Thm 1.11, (1.3.13)] |
| 1.1 | RieszPotentialTheory §2.1 | yes | yes | energy principle, `s > 0` |
| 1.1 | RieszPotentialTheory §4.1 | yes | yes | harmonicity type, `n ≥ 2` |
| 1.1 | CapacityAndFinePotentialTheory §1.1 | yes | yes | minimum principle, unbounded sets included |
| 1.2 | RieszPotentialTheory §3.2 | yes | yes | null sets of finite-energy measures |
| 1.2 | RieszPotentialTheory §4.2 | yes | yes | domination principle, `α < 2` |
| 1.2 | CapacityAndFinePotentialTheory §5.1 | yes | yes | domination principle; `s = d − 2 > 0` forces `d ≥ 3` |
| 1.4 | RieszPotentialTheory §1.2 | yes | yes | Fourier transform of the kernel |
| 1.4 | RieszPotentialTheory §2.1 | yes | yes | Fourier form of the energy (C01) |
| 1.5 | RieszPotentialTheory §3.1 | yes | yes | balls, `α < 2` |
| 1.5 | CapacityAndFinePotentialTheory §1.1 | yes | yes | minimum principle |
| 1.5 | NewtonianPotentialAndKelvinTransform §4.1 | yes | yes | shell theorem, `n ≥ 3` |
| 1.5 | SpecialFunctionsHigherSpheres §1.2 | yes | yes | `integral_inner_sphereMeasure`, continuous `f` |
| 1.5 | SpecialFunctionsHypergeometric §§1.1, 6.1 | yes | yes | Euler's integral |
| 1.5 | SpecialFunctionsHypergeometric §4.2 | yes | yes | both names present |
| 1.5 | SpecialFunctionsHypergeometric §7.1 | yes | yes | degree-two identities |
| 1.6 | CapacityAndFinePotentialTheory §1.1 | yes | yes | as above |
| 1.6 | PDE §§3.2, 3.3 | yes | partly | Harnack for harmonic functions only (C08) |
| 1.6 | PDE §5.7 | yes | yes | interior `W^{2,p}` for `Δu = f` |
| 1.7 | PDE §§3.2, 5.3, 5.4 | yes | yes | maximum principles, Schauder, De Giorgi–Nash–Moser |
| 2.1 (Check) | ZerosOfOrthogonalPolynomials §2.2 | yes | yes | `Polynomial.hermite_equilibrium_iff` |
| 2.2 | RandomMatrices §5.4 | yes (this pull request) | yes | exchangeable Ginibre density |
| 2.2 | LargeDeviations §1.2 | yes (this pull request) | yes | three names present |
| 2.2 | LargeDeviations §§1.4–1.5 | yes | yes | weak principle from balls, exponential tightness |
| 2.2 (Checks) | RandomMatrices §§9.3, 9.4, 10.3 | yes | yes | rate and normalization recomputed |
| 2.4 | MarkovDiffusionOperators §9.2 | yes (this pull request) | yes | both names present, on `EuclideanSpace` |

- Source locators checked against the text: 72 (45 in [S], 10 in [DOSW], 14 in [AS22], 3 in [SZ], arXiv version).
- Library declarations opened at the pin: 11 (`betaGasWeight`, `betaGasPartitionFunction`, `betaGasMeasure` in `TauCeti/Probability/Distributions/BetaGas/Basic.lean`; `HasLDP`; `TendstoGamma`, `Equicoercive`; `arcsineMeasure`; `PoincareInequality`, `LogSobolevInequality`; Mathlib `gammaPDFReal`, `gammaMeasure`); 57 further cited names found by search at the pins, none missing.
- Cross-roadmap citations resolved: 26 rows, all found; the supplier sections added by this pull request read at its head.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 58 `sorry` warnings and nothing else; no `set_option`, no `lemma`, no sorried data.
- Downstream use: the large deviation principle of §2.2 at low temperature, 6 clauses: Gibbs measure → `gasMeasure`; empirical measure → `empiricalMeasure`; speed → `gasInverseSpeed`; principle → Tau Ceti `HasLDP`; rate → `gasEnergy` (§1.2); hypotheses → `IsGasAdmissible`, `ThermalIntegrable'`, continuity.
- Downstream use: existence, uniqueness and Frostman characterization of §1.2, 5 clauses: kernel → `gasKernel`; energy → `gasEnergy`; class `P_s` → `HasGasMoment`; polar sets → `IsGasPolar`; constant → `gasFrostmanConstant`.
- Downstream use: Poincaré inequality of the ordered gas, 4 clauses: ordered gas → `orderedGasMeasure`; inequality → Tau Ceti `PoincareInequality`; convexity → Mathlib `StrongConvexOn`; supplier → MarkovDiffusionOperators §9.2.

Overlap check: read RieszPotentialTheory, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, LargeDeviations, LogConcaveFunctionalInequalities, MarkovDiffusionOperators (and RandomMatrices, CapacityAndFinePotentialTheory, VariationalInequalities); Riesz kernels with `s > 0` without field: RieszPotentialTheory; one-dimensional β-ensemble energy and principle: RandomMatrices §§9.2–9.4, agreement stated; log-concave perturbations of Gaussians: MarkovDiffusionOperators §9.2; planar logarithmic equilibrium of segment, circle, disc: two owners (R03).

Source independence: 14 passages compared with 4 sources ([S], [DOSW], [AS22], [SZ]), none shared beyond formulas and hypothesis lists; largest share [S], 82 of 162 locators; contents compared with [S]: independent (Layers 1 and 2 cover its Chapters 2 and 3 in the order §2.1's needs force, but §1.3 precedes §1.4, §1.6 merges its §§2.3–2.4, and §§1.1, 1.5, 2.3, 2.4 have no counterpart). [BHS], [L] and the other printed sources could not be read.

Research link: Layer 2 states the leading-order large deviation principle of Serfaty's 2024 lectures (Theorem 3.3), after García-Zelada (2019); §1.7 is Armstrong–Serfaty (2022, Theorem 1); §1.2's weak confinement is Dragnev–Orive–Saff–Wielonsky (2023, Theorem 2.4). Rests on the README's sources, which I read.

## Not verifiable

- [BHS] (26 locators: Theorems 4.1.2, 4.2.7, 4.2.14–4.2.16, 4.2.19, 4.4.5, 4.4.7, 4.4.8, 4.4.14, 4.6.7, Lemmas 4.1.3, 4.2.13, Propositions 4.6.4, A.11.3): a Springer monograph, its DOI is a paywalled publisher's and no open copy was found.
- [L] (Theorems 1.4, 1.11, (1.3.13)): Springer Grundlehren, not readable; the statements are those RieszPotentialTheory quotes.
- [SZ]: read in its arXiv version 1403.6860v4; the numbering of the EMS book was not compared.
- [CS07], [Fre72], [Caf98], [PSU], [CSS08], [BGL], García-Zelada: cited for attribution or route; not fetched.
- [Dyd12]: fetched, cited without a theorem number; the formula was checked by computation instead (value at `x = 0` for all `d, s`, and the case `d = 3`, `s = 1`).

## Source issues

- **Error** in S at Theorem 3.3, first item, printed p. 65 (arXiv v1): the source says the low-temperature principle and the limit of the free energy hold for finite-valued lower semicontinuous potentials; it should be assumed that the potential is continuous, since changing it on a Lebesgue-null segment changes the rate but not the Gibbs measure; affects a stated result.
- **Error** in S at §2.3.2 and Proposition 2.15, printed pp. 45–46: the source says the whole-space variational inequality (2.3.4) has a unique solution; it should be unique only on each ball with its own boundary values, every constant above the obstacle being a solution; affects a stated result.
- **Error** in S at (1.1.13) with (2.2.5), printed pp. 9 and 40: the source says one constant serves the fractional Laplacian of the kernel and the extension; it should be two constants, the first line also lacking the factor `1/s`, and `π` rather than `2π` for `d = 1`, `s = 0`; affects a stated result.
- **Error** in S at Example 2.12, printed p. 35: the source says the potential `|x|²` gives the uniform law on the unit disc and `x²` the semicircle on `[−2, 2]`; it should be `|x|²/2` and `x²/4` for the energy (2.0.2); affects nothing.
- **Error** in SZ at Example 2.16 (arXiv v4, p. 22): the source says the potential `x²` gives the semicircle on `[−2, 2]`; it should be `x²/2` in that text's normalization; affects nothing.

## For the human reviewers

- Scope and sources: the README departs from its main source in four places it documents (continuity in Theorem 3.3, non-uniqueness in Proposition 2.15, the constants of (1.1.13), the range `−1 ≤ s < d − 2` for §1.3 and Layer 2); I checked the first three by computation.
- Not tested: [BHS] carries 26 of 162 locators and its text and contents could not be read; wording and arrangement were compared with [S], [DOSW], [AS22] and [SZ] only.

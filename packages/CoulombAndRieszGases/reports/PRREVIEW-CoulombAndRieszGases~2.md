# Review of CoulombAndRieszGases (pull request #5420 at 27a7651)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the three findings of the previous review (the extension identity is now tested against smooth functions, the Gamma law carries `d ≥ 1`, and the planar logarithmic equilibrium measures are handed to AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials with the agreements kept as Checks), and the full pass over the README and the Lean file found no false, vacuous or unowned statement. There are four small corrections and one format note, none blocking. Two points are left for the human reviewers: the one printed source that could not be read, and how closely the two layers track two chapters of the main source.

## C01 — The module docstring says the Ginibre bridge lacks a carrier, but the Ginibre matrix law is in the pinned Tau Ceti

The last sentence of the docstring's list (`Suggested.lean`, line 37) puts "the bridge to the Ginibre ensemble (§2.2)" among the targets that "lack a carrier at the pinned revisions", because it "needs RandomMatrices §5.4's eigenvalue density". That density is a theorem, not a carrier: the matrix law `ginibreComplex` is defined in `TauCeti/Probability/RandomMatrices/Ginibre/Basic.lean` at the pin, and RandomMatrices states the density against it for bounded measurable functions of the multiset of roots of the characteristic polynomial. With `gasMeasure` on `ℂ` the bridge can be written in the same form, so it belongs with the targets left out by choice, with §5.4 named as what its proof uses. Move it there (or state it).

## C02 — The parenthesis on the Bakry–Émery criterion in §2.4 describes only the case `s ≥ 0`

In the Poincaré and logarithmic Sobolev item (line 1024) the supplier's theorem is glossed as the criterion "for a density vanishing on the boundary of a convex domain". For `−1 ≤ s < 0` the kernel has `g(0) = 0` (Conventions), so the density `e^{−U}` of the ordered gas is positive on the walls `x_i = x_{i+1}` of the chamber and does not vanish there. The item itself is unaffected: MarkovDiffusionOperators §9.2 is stated for any log-concave `h`, the indicator of a convex set included, and the route below the item uses exactly that. Say "for a log-concave density on a convex domain, vanishing on its boundary or not".

## C03 — Hypothesis (A5) is on p. 50 of [S], not p. 51

The Conventions give the hypotheses on `V` as "([S], pp. 31, 33, 49, 51)" (line 89). In arXiv:2407.21194v1, (A1)–(A2) are on p. 31, (A3) on p. 33, (A4) on p. 49, and (A5) is displayed at the foot of p. 50; p. 51 opens with Lemma 2.18, which uses it. Write "pp. 31, 33, 49, 50". The other pages changed in this head now agree with the printed pages of that version (I reread each one).

## C04 — The description still asks to "review only the second commit", and the branch now has four

The description says: "until that PR merges this one also contains its commit, so please review only the second commit". The branch has two commits for RieszPotentialTheory (the first and the fourth) and two for this roadmap and its supplier statements (the second and the third). The text that would be right: "this one also contains its commits; the commits of this pull request proper are the second and the third". The description also does not say that the planar logarithmic equilibrium measures without field are left to AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, which the README's scope section now states; one clause would tell a reader of the description where that boundary is.

## N01 — Twenty-two proposed names are still in code font

The new "Names" paragraph of the Conventions says which names are declared, which settles the reader's question; the names themselves (for example `gasEnergy_convexCombination`, `gasPotential_uniformSphere`, `IsThermalEquilibrium.density_boundary_layer`) are still typeset like the declared ones, so a search of `Suggested.lean` for them finds nothing. Writing them in prose, or marking them where they occur, would remove the ambiguity at the place of use.

## Verified sound

Findings of the previous review, at this head:

- R01 (vacuous extension identity): repaired. `div_weight_grad_gasKernel` now reads `ContDiff ℝ ∞ φ` with `open scoped ContDiff`, and its elaborated type shows `ContDiff ℝ ∞ φ`.
- R02 (Gamma law in dimension zero): repaired. The statement carries `(hE : 0 < finrank ℝ E)`.
- R03 (second owner of the planar segment, circle and disc): repaired. Scope bullet "AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials owns, in its §§1.2–1.4, …"; the planar segment (§1.2) and the circle and disc (§1.5) are Checks; "Neither roadmap supplies the other".
- C01–C09 of that review: all repaired (the Fourier form for `−2 < s ≤ 0` is stated as `gasInteractionDiff_eq_integral_fourier`; the threshold is `βN^{1−s/d} ≥ θ`; pages follow arXiv v1; `|x|log²|x|` and the absolute value; `x²/4` for the semicircle; the Summary no longer says "following"; the description says "for `θ → ∞` and for fixed `θ`"; the Harnack step is applied to a harmonic function; the docstring separates omissions by choice from missing carriers, see C01 above for one item). N01: partly, see N01 above.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 lower bounds, `kappa` | `p = −s ≤ 1`, `p > 1`; `s = 0`, `x = y`, `x = 0` | `|x−y|^p ≤ max(1, 2^{p−1})(|x|^p + |y|^p)`; `−log|x−y| ≥ min − log 2`; `⊤ ≤ ⊤` | true | none |
| 1.1 Laplacian identity | general `s`; `s = 0`; `s = d − 2n` chain | `Δ(|x|^{−s}/s) = −(d−2−s)|x|^{−s−2} = −(s+2)(d−2−s)g_{s+2}`; `−2(d−2)g_2` | agree | none |
| 1.1 `integral_neg_abs_sub_eq_integral_cdf_sub_sq` | `δ₀`, `δ₁` | left `0 + 0 − 2(−1) = 2`; right `2∫₀¹ 1 = 2` | agree | none |
| 1.2 Frostman theorems with a non-measurable polar set | Bernstein set, `s ≥ 0` | its compact subsets are countable, so it is polar; `{h + V < C}` is `F_σ` inside it, hence countable and null | statements hold | none |
| 1.2 `not_exists_isGasEquilibrium_of_weak` without (A3) | `E ≡ ⊤` would make every measure a minimizer | `V → V₀` finite forces `V < ∞` on an open set, so a ball measure has finite energy | (A3) automatic | none |
| 1.2 weak confinement route | mass `ε` moved from `∞` to `ν_R` | change `ε∫g dν_R((1−m) − 1 + o(1) + Cε)` | negative for `m > 0` | none |
| 1.2 Checks: semicircle, Coulomb `d = 3`, `V = |x|²` | `V = x²/4`; `ΔV = 6` | `PV∫ρ/(x−y) = x/2 = V′`; density `6/(4π)`, mass `2r³ = 1`, `r = 2^{−1/3}` | agree | none |
| 1.2 Dirac equilibrium | `γ = 1`, `s = −1`, `d = 1` | `E(μ) = −½∬|x−y| + ∫|x| ≥ 0 = E(δ₀)` | true, (A2) fails | none |
| 1.2 agreement Check with the planar roadmap | `K = [a, b] × {0}`; circle of radius 2 | `E = ½I`, `c = I(ω_K) = −log d(K) = log(4/(b−a))`; that roadmap gives energy `−log 2` | agree | none |
| 1.3 `thermalEnergy` | algebra of (2.5.3) | `θ⁻¹KL = θ⁻¹∫μ log μ + ∫(V + g₋) + θ⁻¹ log ū` | Lean equals README | none |
| 1.4 `div_weight_grad_gasKernel` | `d = 0`; `d = 1`, `s = 0` | `∫ −sign(y)φ′ = 2φ(0)`, `c_{0,s} = 2`; `c_{1,0} = 2√π·√π = 2π` | true, not vacuous | none |
| 1.4 `gasInteractionDiff_eq_integral_fourier` | `d = 1`, `s = −1`, `δ₀ − δ₁`; `s = 0`; `d = 0` | left `2`; `C_{1,−1} = 1/(2π²)`, `∫4sin²(πξ)/ξ² = 4π²`, right `2`; `C_{1,0} = ½`; `0 = 0` | agree | none |
| 1.4 constant of [S, (1.1.13)] | `s = d − 2` in its first line | `4π^{d/2}/Γ(d/2 − 1) = (d−2)|S^{d−1}|`, not `|S^{d−1}|` | README's `κ_{d,s}` right | source issue |
| 1.5 spheres | `d = 3`, `s = 1`; `d = 3`, `s = −1` | `₂F₁(½, 0; 3/2; ρ²) = 1`; `−R(1 + ρ²/3)`; `a_{3,−1} = 2Γ(3/2)/Γ(5/2) = 4/3` | agree | none |
| 1.5 polyharmonic constant | `d = 4`, `n = 2`; general chain | `P_{4,2} = −(2)(2) = −4`; `Δⁿg_s = −P|S^{d−1}|δ₀` | agree | none |
| 1.5 ball density, `d − 2 < s` | `d = 1`, `s = 0` | `1/(π√(R² − x²))` | arcsine law | none |
| 1.5 radial Coulomb equilibria, Lean | `d = 1`; `r = r₀`; `r > R₀` | `μ([−r, r]) = v′(r)`; `F(r₀) = 0` by `w → 0`; clamp gives `1` | true | none |
| 1.6 Harnack step (changed) | `u = u₁ + u₂` on `B(x₀, 2r)` | `|u₂| ≤ M(4r² − |x−x₀|²)/(2d)`, `u₁(x₀) ≤ 2Mr²/d`, `sup_{B_r} u₁ ≤ Cu₁(x₀)` | route sound | none |
| 1.6 non-uniqueness, shallow points | constant `M ≥ sup ψ`; `V` of the Check at `|x| = 1` | `∫⟨∇M, ∇(v − M)⟩ = 0`; values `½ = ½`, derivatives `1 = 1` | agree | none |
| 1.7 hypotheses against [S, Theorem 2.2] | (2.5.19) at `θ = 2`; (2.5.29) | `e^{−V}`; `e^{−(V−log)} + e^{−2(V−log)}|x|log²|x|`; absolute value | transcribed as printed | none |
| 2.1 Checks | Hermite zeros; `s = −1` | `√N·y_i/2 = Nx_i/2`; `x_k = (2k − N − 1)/N` | agree | none |
| 2.2 partition function (changed) | `s = 0`; `N + 1 = 1`; fixed `θ` | `H_N ≥ N∑(V + g₋) − ∑g₋ − C`; `∫e^{−βV} ≤ C∫e^{−θ(V+g₋)}`; `βN^{1−s/d} = θ` | true, covers both regimes | none |
| 2.2 Jensen bound | `d = 1`, `s = 0`, `β = 2`, semicircle | `−2N²·3/8 + N/4 + N(log 2π − ½)` | agree | none |
| 2.2 continuity counterexample | `V = 0` on a segment, `M + |x|²` off it | free energy limit `−M − min E_{|·|²}` against `−min E_V ≥ −½ log 2` | continuity needed | source issue |
| 2.2 finite de Finetti bound | Tau Ceti statement at the pin | `2·C(m, 2)/n = m(m−1)/n` | README's bound | none |
| 2.2 `gasMeasure_eq_betaGasMeasure` | `betaGasWeight` at the pin; collisions | `exp(−(βn/2)∑2V)∏|x_i − x_j|^β`; `exp(−β·⊤) = 0 = 0^β` | equal | none |
| 2.3 exact laws | Ginibre, Hermite means; general `s` | `2/β + (N−1)/2`; `2/β + N − 1`; variance `n^{s/d}/(2βγ)` | agree | none |
| 2.3 `gasMeasure_map_sum_eq_gammaMeasure` (changed) | `dim E = 0` | excluded by `hE`; `V ≡ 0` excluded by `Z ≠ ⊤` | true | none |
| 2.4 functional inequalities | `s < 0` on the walls; `f = ∑x_i`; `L_n(f)` | `e^{−U} > 0` at collisions; `Var = λ²n/ρ = C∫|∇f|²`; exponent `βn^{2−s}κr²/(2K²)` | statement true, gloss off | C02 |
| module docstring, Ginibre | `ginibreComplex` at the pin | defined in `Ginibre/Basic.lean`; bridge statable for symmetric test functions | not a missing carrier | C01 |
| changed declarations, binders and one-tactic probe | `#check @name` on a copy; `simp`, `rfl` on five | all carry `FiniteDimensional`, `MeasureSpace`, `BorelSpace`, `IsAddHaarMeasure` or `EuclideanSpace`; none closes | no padding | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RieszPotentialTheory §1.1 | yes | yes | spatial means, `tendsto_rieszPotential_ballAverage` |
| 1.1 | RieszPotentialTheory §2.1 | yes | yes | energy principle, `rieszEnergyDiff_nonneg`, `rieszEnergyDiff_eq_zero_iff` |
| 1.1 | RieszPotentialTheory §4.1 | yes | yes | harmonicity type and first maximum principle |
| 1.1 | CapacityAndFinePotentialTheory §1.1 | yes | yes | minimum principle, `IsSuperharmonicOn` |
| 1.2 | RieszPotentialTheory §3.2 | yes | yes | null sets of finite-energy measures, inner capacity |
| 1.2 | RieszPotentialTheory §4.2 | yes | yes | domination principle for `α < 2` |
| 1.2 | CapacityAndFinePotentialTheory §5.1 | yes | yes | domination principle; `s = d − 2 > 0` forces `d ≥ 3` |
| 1.2 (Check) | AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials §§1.2–1.4 | yes (open pull request) | yes | minimal energy `−log d(K)`; not a supplier |
| 1.4 | RieszPotentialTheory §1.2 | yes | yes | Fourier transform of the kernel |
| 1.4 | RieszPotentialTheory §2.1 | yes | yes | `rieszEnergyDiff_eq_integral_fourier`, `A(n, α)⁻¹` |
| 1.5 | RieszPotentialTheory §3.1 | yes | yes | balls, `α < 2` |
| 1.5 | CapacityAndFinePotentialTheory §1.1 | yes | yes | minimum principle |
| 1.5 | NewtonianPotentialAndKelvinTransform §4.1 | yes | yes | `integral_newtonianKernel_sub_smul_sphere`, `n ≥ 3` |
| 1.5 | SpecialFunctionsHigherSpheres §1.2 | yes | yes | `integral_inner_sphereMeasure`, continuous `f` |
| 1.5 | SpecialFunctionsHypergeometric §§1.1, 4.2, 6.1, 7.1 | yes | yes | Euler's integral, unit argument, degree-two identities |
| 1.5 (Check) | AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials §1.4 | yes (open pull request) | yes | `isEquilibriumMeasure_circleMeasure`; not a supplier |
| 1.6 | CapacityAndFinePotentialTheory §1.1 | yes | yes | as above |
| 1.6 | PDE §§3.2, 3.3, 5.7 | yes | yes | Harnack for nonnegative harmonic functions, now used as such; interior `W^{2,p}` |
| 1.7 | PDE §§3.2, 5.3, 5.4 | yes | yes | maximum principles, Schauder, De Giorgi–Nash–Moser |
| 2.1 (Check) | ZerosOfOrthogonalPolynomials §2.2 | yes | yes | `Polynomial.hermite_equilibrium_iff` |
| 2.2 | RandomMatrices §5.4 | yes (this pull request) | yes | `ginibreComplex_eigenvalue_density` |
| 2.2 | LargeDeviations §1.2 | yes (this pull request) | yes | the three cited names are declared |
| 2.2 | LargeDeviations §§1.4–1.5 | yes | yes | weak principle from balls, exponential tightness |
| 2.2 (Checks) | RandomMatrices §§9.3, 9.4, 10.3 | yes | yes | `gaussianEnsemble_spectralMeasure_ldp`, `E_V = 3/4`, circular law |
| 2.4 | MarkovDiffusionOperators §9.2 | yes (this pull request) | yes | any log-concave `h`, on `EuclideanSpace` |

- Source locators checked against the text: 70 (48 in [S], arXiv v1, every page changed in this head among them; 7 in [DOSW]; 12 in [AS22]; 3 in [SZ]).
- Library declarations opened at the pin: 8 (`betaGasWeight`, `betaGasPartitionFunction`, `betaGasMeasure` in `TauCeti/Probability/Distributions/BetaGas/Basic.lean`; `arcsineMeasure`; `PoincareInequality`, `LogSobolevInequality`; `ExchangeableAt.tvDist_prefixLaw_sampleWithReplacement_le`; `ginibreComplex`); 49 further cited names found by search at the pins, none missing.
- Cross-roadmap citations resolved: 25 rows, all found, on main or at the heads named.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 59 `sorry` warnings and nothing else; no `set_option`, no `lemma`, no sorried data.
- Headline theorems stated: existence, uniqueness and Frostman characterization; thermal equilibrium and its Euler–Lagrange equation; the extension identity and the Fourier form; coincidence set, optimal regularity, identification; thermal approximation; Γ-convergence and minimizers; both large deviation principles with the free energy; exact Gamma and Gaussian laws; Poincaré and logarithmic Sobolev inequalities. Not statable and named: fractional Laplacian, `H¹_loc` obstacle problem, superharmonicity.
- Downstream use: the low-temperature large deviation principle of §2.2, 6 clauses: Gibbs measure → `gasMeasure`; empirical measure → `empiricalMeasure`; speed → `gasInverseSpeed`; principle → Tau Ceti `HasLDP`; rate → `gasEnergy` (§1.2); hypotheses → `IsGasAdmissible`, `ThermalIntegrable'`, continuity.
- Downstream use: existence, uniqueness and Frostman characterization of §1.2, 5 clauses: kernel → `gasKernel`; energy → `gasEnergy`; class `P_s` → `HasGasMoment`; polar sets → `IsGasPolar`; constant → `gasFrostmanConstant`. Poincaré inequality of the ordered gas, 4 clauses: ordered gas → `orderedGasMeasure`; inequality → Tau Ceti `PoincareInequality`; convexity → Mathlib `StrongConvexOn`; supplier → MarkovDiffusionOperators §9.2.

Overlap check: read RieszPotentialTheory, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, LargeDeviations, CapacityAndFinePotentialTheory, LogConcaveFunctionalInequalities (and MarkovDiffusionOperators, RandomMatrices, VariationalInequalities); Riesz kernels with `s > 0` without field: RieszPotentialTheory; planar logarithmic equilibrium without field, with segment, circle and disc: AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, agreements here as Checks; one-dimensional β-ensemble energy and principle: RandomMatrices §§9.2–9.4; log-concave perturbations of Gaussians: MarkovDiffusionOperators §9.2; the obstacle problem of the equilibrium potential, its regularity and coincidence set: this roadmap, no other roadmap states them.

Source independence: 10 passages compared with 3 sources ([S], [DOSW], [AS22]), none shared beyond formulas, standard names and hypothesis lists; largest share [S], 97 of 177 locators; contents compared with [S]: independent (Layer 1 and Layer 2 cover its Chapters 2 and 3, an order the needs of §2.1 force, but §1.3 precedes §1.4, §1.6 merges its §§2.3–2.4, §§1.3 and 1.7 split its §2.5, and §§1.1, 1.5, 2.3, 2.4 have no counterpart). [BHS] and its table of contents could not be read.

Research link: Layer 2 states the leading-order large deviation principle of Serfaty's 2024 lectures (Theorem 3.3), after García-Zelada (2019); §1.7 is Armstrong–Serfaty (2022, Theorem 1); §1.2's weak confinement is Dragnev–Orive–Saff–Wielonsky (2023, Theorem 2.4). Rests on the README's sources, which I read.

## Not verifiable

- [BHS] (26 locators, among them Theorems 4.1.2, 4.2.7, 4.2.14–4.2.16, 4.2.19, 4.4.5, 4.4.7, 4.4.8, 4.4.14, 4.6.7, Proposition 4.6.4): a Springer monograph behind a paywall; no legal copy read.
- [L] (Theorems 1.4, 1.11, (1.3.13)): Springer Grundlehren, not readable; the statements are those RieszPotentialTheory quotes.
- [SZ]: read in its arXiv version; the numbering of the EMS book was not compared.
- [CS07], [Fre72], [Caf98], [PSU], [CSS08], [BGL], García-Zelada: cited for attribution or route; not read.
- [Dyd12]: cited without a theorem number; the formula was checked by computation in the previous round and is unchanged.

## Source issues

- **Error** in S at Theorem 3.3, first item, printed p. 65 (arXiv v1): the source says the low-temperature principle and free-energy limit hold for finite-valued lower semicontinuous potentials; it should be assumed that the potential is continuous, since changing it on a null segment changes the rate but not the Gibbs measure; affects a stated result.
- **Error** in S at §2.3.2, printed p. 45, and Proposition 2.15, p. 46: the source says the whole-space variational inequality (2.3.4) has a unique solution; it should be unique only on each ball with its own boundary values, every constant above the obstacle being a solution; affects a stated result.
- **Error** in S at (1.1.13) with (2.2.5), printed pp. 9 and 40: the source says one constant serves the fractional Laplacian of the kernel and the extension; it should be two constants, the first line also lacking the factor `1/s`, and `π` rather than `2π` for `d = 1`, `s = 0`; affects a stated result.
- **Error** in S at Example 2.12, printed pp. 34–35: the source says the potential `|x|²` gives the uniform law on the unit disc and `x²` the semicircle on `[−2, 2]`; it should be `|x|²/2` and `x²/4` for the energy (2.0.2); affects nothing.
- **Error** in SZ at Example 2.16 (arXiv version, p. 22): the source says the potential `x²` gives the semicircle on `[−2, 2]`; it should be `x²/2` in that text's normalization; affects nothing.

## For the human reviewers

- Not tested: [BHS] carries 26 of 177 locators and neither its text nor its table of contents could be read; wording and arrangement were compared with [S], [DOSW] and [AS22] only.
- Scope and arrangement: the description presents the roadmap as "after Serfaty, *Lectures on Coulomb and Riesz gases* (Chapters 2–3)"; Layers 1 and 2 cover those two chapters in order, with four sections (§§1.1, 1.5, 2.3, 2.4) that have no counterpart there.
- Sources: the README departs from [S] in four places it documents (continuity in Theorem 3.3, non-uniqueness in Proposition 2.15, the constants of (1.1.13), the range `−1 ≤ s < d − 2`); the first three were recomputed here.

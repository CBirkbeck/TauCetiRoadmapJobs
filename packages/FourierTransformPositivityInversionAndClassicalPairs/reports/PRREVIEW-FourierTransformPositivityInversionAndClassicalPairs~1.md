# Review of FourierTransformPositivityInversionAndClassicalPairs (pull request #5743 at 73f68e2)

**Verdict:** needs changes

**Summary.** One sentence of the proof route of 2.4 asserts a false antiderivative (it evaluates to `2a`, not `a`); it is a one-character repair and is the only finding. Every stated theorem, every formula and every numerical Check of the twelve sections was recomputed and agrees, the supplier sections all exist on main and state what is used, and `Suggested.lean` elaborates with its 17 `sorry` warnings only. There are four small corrections and three format notes, none blocking. None of the four cited books could be read legally, so the source locators and the wording are unverified; that, the textbook-exercise character of several locators and one reuse note are left to the human reviewers.

## R01 (P2) — The antiderivative given for `∫ g_a` in the proof route of 2.4 evaluates to `2a`, not `a`

The route of 2.4 (line 317) offers, as the direct computation of the value at `ξ = 0`, `∫ g_a = (2/π) arctan(tan(πa/2) tanh(πx/2))|_{−∞}^{∞}`. An implementer who takes this route proves `∫ g_a = 2a` and contradicts the stated theorem.

The computation: `d/du [2 arctan(k tanh(u/2))] = sin θ/(cosh u + cos θ)` for `k = tan(θ/2)`, so with `u = πx`, `θ = πa` a primitive of `g_a(x) = sin(πa)/(2(cosh πx + cos πa))` is `(1/π) arctan(tan(πa/2) tanh(πx/2))`. Between `−∞` and `∞` this gives `(1/π)(πa/2 + πa/2) = a`; the README's expression gives `(2/π)·πa = 2a`. Numerically at `a = 0.3`: quadrature of `g_a` gives `0.3000000`, the README's expression `0.6`; at `a = −0.5`: `−0.5` against `−1.0`. The stated theorem (`a` at `ξ = 0`), the residue computation and the Check "`∫ g_a = a`" are all correct.

Replace `(2/π)` by `(1/π)` in that sentence.

## C01 — The "inversion at continuity points" bullet of 1.2 is Mathlib's inversion theorem applied to the first bullet

1.2 lists, and Scope counts as owned, that `𝓕⁻(𝓕 f)(x) = f(x)` at continuity points under the hypotheses of `integrable_fourier_of_nonneg`, with a route that repeats the Gaussian argument at `x`. Mathlib at the pin has `MeasureTheory.Integrable.fourierInv_fourier_eq` (`Mathlib/Analysis/Fourier/Inversion.lean`): for `f` integrable with `𝓕 f` integrable, `𝓕⁻(𝓕 f) v = f v` at every continuity point `v`. Once the first bullet gives integrability of `𝓕 f`, the second is that lemma; this probe statement, appended to a copy of `Suggested.lean`, elaborates:

```lean
theorem probe_inv {f : V → ℂ} (hf : Integrable f) (h0 : ContinuousAt f 0)
    (hpos : ∀ ξ, 0 ≤ 𝓕 f ξ) {x : V} (hx : ContinuousAt f x) : 𝓕⁻ (𝓕 f) x = f x :=
  hf.fourierInv_fourier_eq (integrable_fourier_of_nonneg hf h0 hpos).1 hx
```

Cite the Mathlib lemma in the bullet and in the *Needs:* line, in place of "by the Gaussian approximate identity of the route at `x`", so that nobody proves it again.

## C02 — The lemma named for the last step of 3.3 requires a second-countable target at the pin

The route of 3.3 ends "since `f` is almost everywhere separably valued, `MeasureTheory.ae_eq_zero_of_forall_dual` gives `f = 0` almost everywhere", and the *Needs:* line and the Mathlib contracts name the same lemma. At the pin that lemma assumes `[SecondCountableTopology E]`, which the statement (`E` any complete normed space) does not have; the version for a separable range is `MeasureTheory.ae_eq_zero_of_forall_dual_of_isSeparable` (same file, `Mathlib/MeasureTheory/Function/AEEqOfIntegral.lean`). Name that one. Alternatively the detour is avoidable: Tau Ceti's uniqueness theorem in `TauCeti/Analysis/Fourier/IntegrableUniqueness.lean` is already stated for `E`-valued `f`, so it suffices to get `𝓕 f = 0` from `ℓ ∘ 𝓕 f = 0` for all `ℓ`.

## C03 — The dual lattice is Tau Ceti's, not Mathlib's

Conventions (line 70) say "the dual lattice and the covolume `ZLattice.covolume L` are Mathlib's". The covolume is; the pinned Mathlib has no dual lattice. `ZLattice.dual` is defined in `TauCeti/Algebra/Module/ZLattice/Dual.lean`, and it is the object in Tau Ceti's lattice Poisson formula that 4.1 and LocallyCompactAbelianGroups §4.5 refer to. Say so in Conventions and add the module to "From Tau Ceti".

## C04 — Scope omits two pinned Tau Ceti statements that are the case `n = 1` of owned targets

Scope says Tau Ceti has "the case `n = 1` of 2.2 in measure form. New here: dimension `n` and the kernel as a function on `ℝⁿ`", and that "3.3 is the `L¹` statement in `n` dimensions". At the pin:

- `TauCeti.fourier_upperHalfPlanePoissonKernel_mul_I` (`TauCeti/Analysis/Complex/UpperHalfPlane/Poisson/Fourier.lean`) is `𝓕 P_y(ξ) = e^{−2πy|ξ|}` for the kernel as a function on `ℝ`: the case `n = 1` of `fourier_poissonKernel` in function form, not only in measure form.
- `differentiable_paleyWienerFunction` with `paleyWienerFunction_ofReal_eq_fourier` (`TauCeti/Analysis/Fourier/PaleyWiener.lean`) make no `L²` assumption: for any `φ` they give an entire function that restricts to the (rescaled) transform of `φ 1_{(−t,t]}`, which is the entire extension of 3.3 on `ℝ`.

Both targets remain new for general `n`; name the two declarations' modules in Scope so the one-dimensional cases are cited rather than reproved.

## N01 — Scope refers to "the open pull request *Add ScalarDiffractionAndFourierOptics roadmap*"; a reader later cannot resolve that. Cite the roadmap by name (ScalarDiffractionAndFourierOptics) and the section that computes the disc transform.

## N02 — Docstrings of `Suggested.lean` carry provenance and status remarks ("Copied from `SFIT/Fourier/Basic/L1.lean`", "Proved.", "are to be moved as they stand"). The mathematics would read the same without them; provenance already stands in the README's *Prior formalization*.

## N03 — Stein–Shakarchi numbers its results by chapter, and all but one of the README's citations of it ("Theorem 4.1", "Lemma 2.4", "Exercise 2", "Exercise 21", "Problem 3(c)") give no chapter; only the page disambiguates. Adding the chapter, as "Chapter 6, Exercise 6" already does, would help.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 norm of `L¹ → C₀` is 1 | `E = 0`; `V = 0`; `f = e^{−πx²}` | `E = 0`: norm 0. `V = 0`: `𝓕 f = f(0)`, norm 1. Gaussian: `‖f‖₁ = 1 = 𝓕 f(0)` | true with `Nontrivial E` | none |
| 1.1 Check `𝓕 1_{[0,1]}(1/2)` | kernel `e^{−2πixξ}` vs `e^{−ixξ}` | `−2i/π = −0.63662i`; other kernel `2 sin ½ − 2i(1 − cos ½) = 0.95885 − 0.24483i` | agrees | none |
| 1.2 `integrable_fourier_of_nonneg` | triangle; `|x|^{−1/2}e^{−πx²}`; `1_{[−1,1]}` at `ξ = 3/4`; `f ∈ L¹` unbounded away from 0 | `∫ sinc² = 1`; `𝓕 = |ξ|^{−1/2} ⋆ Gaussian ∼ |ξ|^{−1/2}`; `−4/(3π) = −0.42441`; tail `≤ sup_{|x|>δ} G_c · ‖f‖₁ → 0` | true without boundedness | none |
| 1.2 inversion at continuity points | probe statement from the Mathlib lemma | elaborates, no error | follows in one line | C01 |
| 1.3 (consumed) | `c = 0` in AnalyticNumberTheoryPartIII §7.3; `1_{[−1,1]}` at 1; `e^{−|x|}` at 0 | `G(iy) = 𝓕 f(y/2π)`; limit `1/2`; `∫ 2/(1+4π²ξ²) = 1` | agrees | none |
| 2.1 `fourier_bochnerRiesz` | `(n,a,‖ξ‖) = (3, ½, 0.7)`, `(2, 0.3+0.4i, 0.45)`, `(1, ½, 0.3)`, `(1, −½, 0.3)` | formula `0.2557613350`, `0.8735860829 − 0.0614905842i`, `0.9691213279`, `0.9128344004`; radial quadrature `0.2557613350`, `0.87358608 − 0.06149058i` | agrees | none |
| 2.1 `fourier_bochnerRiesz_zero` | `n = 0`; `(2,0)`; `(3,0)`; `(2,½)`; limit `ξ → 0` | `1 = 1`; `π`; `4π/3`; `2π/3`; `Γ(a+1)π^{−a}·π^{n/2+a}/Γ(n/2+a+1)` | agrees | none |
| 2.1 wrong order `n/2+a−1` | `(3, ½, 0.7)` | `−0.20638` vs `0.25576` | control separates | none |
| 2.1 `J₀`, Basset (consumed) | `ξ = ½, 3/2`; `ν = 0.7, −0.2, ½` at `ξ = 0.4` | `2/(π√3) = 0.36755`; damped `≈ 0.6ε/(√5π²)·2 = 5.4e−8`; `0.3021496516` (quadrature `0.30214965`), `0.0699535517`; `πe^{−2π|ξ|}` | agrees | none |
| 2.2 `fourier_exp_neg_two_pi_norm` | `n = 0`; `(1, ½)`, `(3, ½)`, `(2, 1.1)` | `1 = 1`; `0.2546479`, `0.0648455575`, `0.0484430770` | agrees | none |
| 2.2 subordination | `t = 0.7`, `t = 0`; DLMF 10.32.10 at `ν = −½` | quadrature `0.2465969639` = `e^{−1.4}`; `√π e^{−2|t|}` | agrees | none |
| 2.2 `fourier_poissonKernel`, `convolution_poissonKernel` | `n = 0`; `(1, 0.5, 0.8)`, `(3, 1.3, 0.25)`; `P_{1.5}(0.3)`, `n = 2`, `‖x‖ = 0.4` | `1 = 1`; `0.0810026`, `0.1297643`; `0.2040448`, `0.0638096`; Newtonian constant ratio `√π/Γ(3/2) = 2` | agrees | none |
| 2.3 `fourier_triangle` | `ξ = 0, ½, 1.3, 2`; `[−1,1]` control | `1`, `4/π² = 0.4052847`, `0.0392399856`, `0`; control `4 sinc(2πξ)² = 0` at ½ | agrees | none |
| 2.4 secant powers (consumed) | `ν = 1, 2, 2.5, 1+0.5i` | `1/cosh(0.3π) = 0.6765914668` both sides; `2ξ/sinh πξ = 0.3143903`; `0.5004835648`; `0.24527041 + 0.08785247i` formula and quadrature | agrees | none |
| 2.4 `fourier_sin_div_cosh_add_cos` | `(a,ξ) = (0.3,0.4)`, `(−0.5,0.25)`, `(0.9,1.2)`; `a = 0`; residues at `i(1 ∓ a)` | quadrature `0.1349412946`, `−0.3774698544`, `0.4704887502` = formula; `±e^{2π(1∓a)ξ}/(2πi)` | agrees | none |
| 2.4 route, `∫ g_a` by primitive | `a = 0.3`, `−0.5` | README expression `0.6`, `−1.0`; quadrature `0.3`, `−0.5`; `(1/π) arctan(…)` gives `0.3`, `−0.5` | false sentence | R01 |
| 3.1 ball truncation, Abel damping | `(1+|x|)^{−1}`, `N = 1, 10`; `ε = 0.1, 0.01`; `1_{[−1,1]}`; `ε < 0` | `1`, `0.42640`; `0.45664`, `0.16199`; `0.07867`, `0.00813`; junk `0`, error `√2` | agrees | none |
| 3.2 `sq_integral_norm_sq_le` | isotropic Gaussian `n = 1,2,3`; `e^{−π(x₁²+4x₂²)}`; `xe^{−πx²}`; `dim V = 0` | `2^{−n/2}` both sides; `0.25 < 0.3125`; ratio `3`, `∫|f|² = 0.05627`; `1 ≤ 0` fails | true with `Nontrivial V` | none |
| 3.2 `sq_integral_norm_sq_eq_iff` | `f = 0`; Cauchy–Schwarz equality `∇f = λxf`; anisotropic Gaussian | `0 = 0`, `A = 0`; `λ` real negative forces `Ae^{−B‖x‖²}`, `B > 0`; strict (above) | iff holds both ways | none |
| 3.3 entire extension, not both compact | `1_{[−1,1]}`; `1/x` on `[−1,1]`; `V = 0` | `sin(2πζ)/(πζ)` zeros `k/2`; non-integrable, `𝓕 = 0`; `𝓕 f = f`, `f = 1` | true with hypotheses stated | C02 |
| 4.1 `summable_and_continuous_periodization` | `1/(1+x²)`, `v = 0.3`; `δ = 0`; Peetre | `π sinh 2π/(cosh 2π − cos 0.6π) = 3.1379491`; partial sums `13.77915`, `22.98652`; `1+‖ℓ‖ ≤ (1+‖v‖)(1+‖v+ℓ‖)` | agrees | none |
| 4.1 Poisson (consumed) | hypotheses of LocallyCompactAbelianGroups §4.5 | `L¹`, `Σ|𝓕 f|` on `L*`, absolute convergence, continuity: all four present; character `e^{−2πi⟨x,w⟩}`, conjugate gives `e^{2πi⟨v,m⟩}` | agrees | C03 |
| 4.2 (consumed) | `1_{[0,1]}`; `e^{−|x|}` | value `2` at `0`; `cosh(x − ½)/sinh ½`, integral `2 = ∫ f` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | AnalyticNumberTheoryPartIII §7.3 | yes | yes | Laplace form at `c = 0` and the Dini form for `𝓕` |
| 2.1 | SpecialFunctionsBessel §5.1 | yes | yes | DLMF 10.32.1–10.32.11 with their conditions |
| 2.1 | SpecialFunctionsBessel §11.1 | yes | yes | 10.22.13–10.22.26 include Sonine's 10.22.19 |
| 2.1 | SpecialFunctionsBessel §11.2 | yes | yes | 10.22.59–10.22.65, each case separately |
| 2.2 | SpecialFunctionsBessel §1.3 | yes | yes | 10.27.1–10.27.7 (`K_{−ν} = K_ν`) |
| 2.2 | SpecialFunctionsBessel §2.3 | yes | yes | 10.39.1–10.39.2 |
| 2.2 | SpecialFunctionsBessel §5.1 | yes | yes | 10.32.10 |
| 2.2 | RealVariableHarmonicAnalysis Conventions | yes | yes | definition identical to its `poissonKernel`; mass one identified there with Tau Ceti's theorem |
| 2.4 | SpecialFunctionsGamma §2.1 | yes | yes | DLMF 5.12.7 for `Re a > |Re b|` |
| 2.4 | AnalyticNumberTheoryPartIII §8.1 | yes | yes | rectangle with finitely many interior poles |
| 4.1 | LocallyCompactAbelianGroups §4.5 | yes | yes | lattice form and the Euclidean comparison |
| 4.2 | LocallyCompactAbelianGroups §4.1 | yes | yes | extended Weil formula |
| 4.2 | LocallyCompactAbelianGroups §4.3 | yes | yes | transform of the fibre integral |
| 4.2 | LocallyCompactAbelianGroups §4.5 | yes | yes | `QuotientMeasureEqMeasurePreimage` for countable `H` |

- Source locators checked against the text: 0 of 27 (no cited book is legally readable; see below).
- Library declarations opened at the pin: 25 pinned by `#check` elaborate; Mathlib sources read for `MeasureTheory.Integrable.fourierInv_fourier_eq`, `Real.tendsto_integral_gaussian_smul` and its primed form (`Mathlib/Analysis/Fourier/Inversion.lean`), `ae_eq_zero_of_forall_dual` and `…_of_isSeparable` (`Mathlib/MeasureTheory/Function/AEEqOfIntegral.lean`), `ZLattice.summable_norm_sub_rpow`, the two `Real.tsum_eq_tsum_fourier_of_rpow_decay…`, `cauchyPDFReal`, `Complex.besselJ`; 15 Tau Ceti modules read, including all seven cited and `Bochner/Fourier/Nonneg.lean` (`integrable_fourier_of_posSemidef` assumes positive definiteness and continuity everywhere: not 1.2).
- Cross-roadmap citations resolved on main: 12 supplier sections (table), 7 scope-only (QuantumFoundations §4.2, SpecialFunctionsMotionGroupsBessel §5.3, ThetaSeries §1.1, BanachAlgebras §7.5, VonNeumannAlgebras Layer 11, DiracScatteringAndNonlinearFourierTransform §2.7, HardyAndRellichInequalitiesInSeveralVariables), 2 consumers (RealVariableHarmonicAnalysis §3.1, ScatteredDataKernelInterpolation §1.2).
- Elaboration: `Suggested.lean` gives 17 `sorry` warnings and no other warning or error. The elaborated types of all 23 declarations were compared with the README: the only binders not carried are `[CompleteSpace E]` on `fourierL1ToC0` and its two `rfl` identities (deliberately omitted) and the unused instances on `bochnerRiesz`; nothing changed. One-tactic probe: `simp` closes none of the 17; the two proved identities are `rfl` and are marked as proved.
- Dependency check output: `depcheck: 29 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line. All five suppliers are on main.
- Automatic checks: all passed at this head.
- Headline theorems (README Summary): norm one; nonnegative transform; Bochner–Riesz pair and value at 0; exponential; Poisson kernel and semigroup; triangle; ratio pair; ball truncation; Abel damping; Heisenberg and equality; entire extension; not both compact; periodization. All 17 are stated in `Suggested.lean`; the five prose items are one-line consequences named in its docstring.
- Downstream use: `𝓕 P_s(ξ) = e^{−2πs|ξ|}` on `ℝⁿ` for RealVariableHarmonicAnalysis §3.1, 4 clauses: kernel → `poissonKernel` (text identical to that roadmap's); `t > 0` → hypothesis; integrability → `fourier_poissonKernel`; formula → `fourier_poissonKernel`.
- Downstream use: a bounded continuous integrable `Φ` with `𝓕 Φ ≥ 0` has `𝓕 Φ ∈ L¹` for ScatteredDataKernelInterpolation §1.2, 4 clauses: integrable → hypothesis; continuity → `ContinuousAt f 0`; `𝓕 Φ ≥ 0` → `ComplexOrder` hypothesis; conclusion → `integrable_fourier_of_nonneg`.
- Downstream use: entire extension and compact-support theorem for the open roadmap TemperedDistributionsHomogeneousAndPrincipalValue (its §4.1), 3 clauses: `f` integrable with compact support on `ℝⁿ` → hypotheses; entire `U` on `ℂⁿ` restricting to `𝓕 f` → `exists_differentiable_fourier_of_hasCompactSupport`; `f = 0` a.e. → `ae_eq_zero_of_hasCompactSupport_fourier`.

Overlap check: read TemperedDistributionsHomogeneousAndPrincipalValue, HilbertTransformOnTheLine, MellinTransformOnWeightedSpaces (open), SamplingAndDiscreteFourierAnalysis, HardyAndRellichInequalitiesInSeveralVariables, DiracScatteringAndNonlinearFourierTransform (main), and ScalarDiffractionAndFourierOptics (open); nothing shared. The first two consume this roadmap's §3.3 and §2.2; ScalarDiffractionAndFourierOptics derives the disc transform inside one of its own routes and the README names it; SamplingAndDiscreteFourierAnalysis uses the triangle pair only in Checks.

Source independence: 0 passages compared with 0 sources (none of the four cited books is legally readable); largest share Grafakos, 15 of 27 locators; contents not compared with Grafakos: its table of contents was not opened.

Research link: 2.2 supplies the Poisson-kernel transform used in the Fefferman–Stein maximal-function equivalences of RealVariableHarmonicAnalysis §3.1, and 1.2 the integrability step in Wendland's characterisation of integrable positive definite functions in ScatteredDataKernelInterpolation §1.2; rests on the README's Downstream consumers and those two roadmaps on main.

## Not verifiable

- Grafakos, *Classical Fourier Analysis*, 3rd ed. (15 locators): Springer, paywalled; the sources service returns no legal copy.
- Serov, *Fourier Series, Fourier Transform and Their Applications to Mathematical Physics* (4 locators): Springer, paywalled.
- Oberhettinger, *Tables of Fourier Transforms* (2 locators, entries 7.5 and 7.7): Springer, paywalled.
- Stein–Shakarchi, *Fourier Analysis: An Introduction* (6 locators): no legal copy found.
- The conditions of DLMF 10.22.59, 10.32.10, 10.32.11, 10.22.19 and 5.12.7 were taken as the supplier roadmaps record them ("with the conditions stated there"); DLMF itself was not opened.

## Source issues

- none

## For the human reviewers

- Not tested: Grafakos has the largest share of the locators (15 of 27); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it or with the other three books.
- Scope: about half of the Grafakos and Stein–Shakarchi locators are exercises or problems (for example Grafakos Exercises 2.2.6, 2.2.7, 2.2.11, 2.2.13, 2.4.4, 2.4.6; README sections 1.1–3.3). All four sources are published books; two roadmaps on main consume 1.2 and 2.2.
- Licence: the docstring of `fourierL1ToC0` in `Suggested.lean` says the definition is copied from `SFIT/Fourier/Basic/L1.lean` of lean-SFIT (Apache 2.0 according to the README; the repository is under the pull request author's account).
- Licence: the README's *Prior formalization* names atlas-lean, whose licence it describes as Apache-2.0 with a notice restricting use for model training; nothing in the folder is stated to be taken from it.

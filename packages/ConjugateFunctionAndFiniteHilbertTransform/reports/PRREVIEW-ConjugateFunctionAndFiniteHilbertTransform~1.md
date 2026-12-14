# Review of ConjugateFunctionAndFiniteHilbertTransform (pull request #6095 at 5bb1496)

**Verdict:** accepted

**Summary.** Accepted: every stated identity, Check and Lean signature was recomputed or re-derived and none is false; the suppliers cited (HilbertTransformOnTheLine at its open head, three roadmaps on main, the pinned libraries) state what is used. There are three small corrections and one format note, none blocking. None of the three cited sources (King, Grafakos, Pichorides) could be read legally, so no locator was checked against its text; that, and the comparison with King's wording and table of contents, is left to the human reviewers.

## C01 — The routes of 1.3 use two supplier sections that its *Needs:* line does not list

An implementer who reads the *Needs:* line of 1.3 (line 200) to see what must exist first misses two inputs. The sharpness bullet (lines 188–193) passes to real-valued `f` through HilbertTransformAndLittlewoodPaleyTheory §1.1 (conjugate-symmetric scalar symbols have the same norm on real and complex inputs), but §1.1 appears neither in the *Needs:* line, nor under "From HilbertTransformAndLittlewoodPaleyTheory" in the supplier contracts (lines 567–573), nor in the consumed list of the scope section (lines 507–510). The M. Riesz bullet (lines 176–182) compares the circle truncations with "the periodized line truncations"; for convergence in `Lᵖ` this needs the `Lᵖ` convergence (or uniform boundedness) of the line truncations, which is the consumed bullet of HilbertTransformOnTheLine §1.3, while the line lists only §3.1 of that roadmap.

Both sections exist and state what is used, so adding "[HTLP] §1.1" and "HilbertTransformOnTheLine §1.3" to the *Needs:* line of 1.3, and §1.1 to the contracts and the scope list, is enough.

## C02 — The module docstring calls fifteen statable corollaries "headlines" and the file "not an exhaustive acceptance test"

`Suggested.lean` is meant to state every headline that is statable at the pins, so a docstring that names fifteen further "prose headlines … of the same standing" (lines 10–13 and 43–60) reads as fifteen omitted headlines. They are in fact consequences with one- or two-line routes from the stated theorems and the suppliers, and each is statable with the file's own definitions: for instance the sharpness of `A_p` on the circle and the inversion `(f̃)~ = −f + c₀(f)` elaborate against the file as

    theorem probe_sharp {p : ℝ≥0∞} (hp : 1 < p) (hp' : p ≠ ∞) {C : ℝ}
        (hC : C < pichoridesConstant p.toReal) :
        ∃ f : AddCircle (1 : ℝ) → ℝ, MemLp f p AddCircle.haarAddCircle ∧
          ENNReal.ofReal C * eLpNorm f p AddCircle.haarAddCircle <
            eLpNorm (circleConjugate f) p AddCircle.haarAddCircle
    theorem probe_inversion {p : ℝ≥0∞} (hp : 1 < p) (hp' : p ≠ ∞)
        {f : AddCircle (1 : ℝ) → ℂ} (hf : MemLp f p AddCircle.haarAddCircle) :
        circleConjugate (circleConjugate f) =ᵐ[AddCircle.haarAddCircle]
          fun x => -f x + AddCircle.fourierCoeff f 0

Either would do: call the fifteen "corollaries" (or "further targets") in the docstring and drop the sentence about the acceptance test not being exhaustive; or, if some are meant as headlines in their own right (the sharpness of Pichorides' constant on the circle and the `Lᵖ` convergence of Fourier partial sums are the natural candidates), state those in the file.

## C03 — The description counts 40 headlines, but lists 26 + 15 = 41

The description's sentence "40 headlines: 26 Lean-named theorems, each with a `sorry` proof, and 15 prose headlines" does not add up. The head has 26 theorems in `Suggested.lean` and 15 "Target in prose" bullets in the README (1.1: 1; 1.2: 1; 1.3: 3; 2.1: 2; 2.2: 1; 3.1: 3; 3.2: 1; 4.1: 1; 4.2: 2), which the module docstring also counts as fifteen. The right text is "41 targets: 26 Lean-named theorems … and 15 prose targets". The same description lists HilbertTransformAndLittlewoodPaleyTheory §§1.2, 2.1, 2.2 as consumed and omits §1.1 (see C01).

## N01 — The last section comment of `Suggested.lean` heads only `#check` lines

`/-! ## Supplier names cited in the README -/` (line 408) is formatted like a layer header but has no declaration under it; a plain comment, or no header, would avoid a reader looking for a layer of that name.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 characters, `(e_m)~ = −i sign m · e_m` | `m = 1`, `ε = 0.1`, `x = 0`; limit; `x = 0.17` | truncation `−2i(0.4 − sin(0.2π)/2π) = −0.612902i`; limit `−2i·½ = −i`; `0.87631 − 0.48175i` | agrees | none |
| 1.1 Hölder points, odd-difference integral | fold `t ↦ −t`; square wave at jump `x = 0` | truncation `= ∫_ε^{1/2} cot(πt)(f(x−t) − f(x+t))`; jump: `(2/π) log sin(πε) = −2.2031` at `10⁻²` | agrees; control diverges | none |
| 1.1 square wave Check | `x = 0.1` | series `−(4/π)Σ cos(2πkx)/k` (odd `k`) `= (2/π) log tan(0.1π) = −0.71567` | agrees | none |
| 1.1 kernel control | `1/(πt)` on `e_1` at `0` | `−(2/π) Si(π) i = −1.17898i ≠ −i` | control separates | none |
| 1.2 `Q_r`, Abel means | `r = ½`: `t = 0.1`, `t = ¼`; `r → 1`; `e_2` at `0.17` | `1.33290`; `0.8`; `cot(πt)`; `−i r² e_2 = 0.211082 + 0.133957i` | agrees | none |
| 1.2 holomorphy bullet, kernel orientation | Mathlib `herglotzRieszKernel c w z = ((z−c)+(w−c))/((z−c)−(w−c))` at `(0, re^{2πit}, 1)` | `(1 + re^{2πit})/(1 − re^{2πit})`, real part `P_r`, imaginary part `Q_r` | agrees | none |
| 1.3 multiplier | `f = cos 2πt + 3 sin 4πt`; operator `−i(2P₊ − I − P₀)` | `c_{±1}(f̃) = ∓i/2`, `c_{±2}(f̃) = −3/2`; symbol `−i, 0, +i` for `m > 0, = 0, < 0` | agrees | none |
| 1.3 Pichorides bound | `p = 2, 4, 4/3`; `f = 1` | `A_2 = 1`, `A_4 = cot(π/8) = A_{4/3} = tan(3π/8) = 2.41421`; `(1̃)~ = 0 = −1 + c₀` | agrees | none |
| 2.1 indicator | `[0,1]`, `x = 0.3`, `2`; opposite kernel | `π⁻¹ log(0.3/0.7) = −0.26970`; `π⁻¹ log 2 = 0.22064`; `−0.22064` | agrees | none |
| 2.1 sinc | `x = 0.7`, `x = 0` | `(1 + 0.587785)/(0.7π) = 0.72201`; odd integrand gives `0` | agrees | none |
| 2.1 trigonometric pairs | addition formula, `a = 2`, `x = 0.3` | `cos`: `sin(ax)·(2/π)∫ sin(at)/t → 0.56464`; `sin`: `−0.82534`; `e^{ia·}`: `−i e^{iax}` | agrees | none |
| 2.1 rational pairs | `(t + iα)⁻¹`, `α > 0` | `H = −α/(x²+α²) − ix/(x²+α²) = −i/(x + iα)` | agrees | none |
| 2.2 Gaussian | ODE; `a = 2`, `x = 0.7` | `y' = 2√(a/π) − 2axy` holds for `(2/√π)F(√a x)`; series value `0.6079683` | agrees | none |
| 2.2 Bessel to Struve | Poisson integrals of `J_ν`, `𝐇_ν`; `x = 1.3`, `ν = 0, 0.3, −0.25` | same weight `(1−s²)^{ν−1/2}`, `cos ↦ sin`; `0.6823503`, `0.5453951`, `0.7611470` | agrees | none |
| 2.2 Struve to Bessel | `H² = −I`; `x = 1.3`; tail | `−J₀(1.3) = −0.6200860`; `𝐇₀ − Y₀ ~ 2/(πt)`, integrand `O(t^{−3/2})` | agrees | none |
| 2.2 `Y_ν` pairs | boundary values of `z^ν H_ν^{(1)}(z)`; `ν = 0.25`, `x = 1.3`, `−0.6` | `sign t·|t|^ν J_ν + i|t|^ν Y_ν`, `H = −i·`; `−0.7323956`, `0.0444223`; `0.6679012`, `−0.5440220` | agrees | none |
| 2.2 one-sided exponential | `a = 1.5`, `x = ±0.8` | `e^{−1.2} Ei(1.2)/π = 0.23413`; `−e^{1.2} E₁(1.2)/π = −0.16741` | agrees | none |
| 2.2 one-sided reciprocal | `x = 2`, `½`, `−2`, `−1` | `0.07355`; `−0.14709`; `−0.22064`; `−1/π` against formula junk `0` | agrees; `x > 0` needed | none |
| 3.1 cosine substitution | kernel identity; `f = 1`, `y²` at `θ = 0.13` | `cot A − cot B = 2 sin α/(cos α − cos β)`; `0.38872`; `−0.13553` both sides | agrees | none |
| 3.1 moment rule, `𝒯[1]` | `x = 0.4` | `𝒯[y f] = x𝒯f − π⁻¹∫f`; `π⁻¹ log(1.4/0.6) = 0.26970` | agrees | none |
| 3.2 Chebyshev relations | Glauert integrals; `x = 0.4`, `n = 0..5` | `−U_{n−1}`: `0, −1, −0.8, 0.36, 0.5104`; `T_n`: `0.4, −0.68, −0.944, 0.88384` | agrees | none |
| 3.2 Neumann on the cut | `k = 0..3` at `0.3`; `(k,p) = (2,y), (3, 1+y+y³)`; `shiftedLegendre n ((1−y)/2)` | `0.30952, −0.90714, −0.56297, 0.32328`; `−0.107520`, `0.273101`; Mathlib's polynomial is `P_n(1 − 2x)` | agrees | none |
| 4.1 formula and solution | `g = 1`; Tricomi's identity with `φ₁ = (1−y²)^{−1/2}`, `φ₂ = √(1−y²) g` | `(C − x)/√(1−x²)`, `0.32733` at `0.4`, transform `1`; `H[φ₁Hφ₂] = −φ₁φ₂` on `(−1,1)` | agrees | none |
| 4.1 integrability | `k(x)` bound near `x → ±1` | `|k| ≲ ‖g‖_q (1−x²)^{1/q'−1/2}`, so `k/√(1−x²) ~ (1−x²)^{−1/q} ∈ Lᵖ` for `p < q` | agrees | none |
| 4.1 all solutions; `p > 2` | Tricomi with `φ₂ = √(1−y²)` and `(1−y²)^{−1/2}`; `f = √(1−x²)`; `f = (1−x²)^{−1/2}` | `f√(1−x²) = C − 𝒯[√ g]`; `−√·𝒯[y/√] = √`; control: `f ≠ 0` for `p < 2` | agrees | none |
| 4.2 same family | kernel identity; `g = 1`; `g = e^y` | `w(y)(1+y)/(x−y)` both sides; `c₄ = 1`, `1.7/√0.84 − √(1.4/0.6) = 0.327327`; `c₄ = I₀(1) − I₁(1) = 0.7009068` | agrees | none |
| 4.2 Kutta condition | `g = 1`; Hölder `g`, scale `δ = 1 + x` | `−√((1+x)/(1−x)) → 0`; remainder transform `O(δ^{r−1/2})` or `O(log)`, times `√δ` → `0` | agrees | none |
| Conventions: junk value of `H 1`, `H cos` | single truncations | integrand non-integrable on `ε < |x−y|`, Bochner integral `0`, predicate holds with `0` | agrees | none |
| C01 | 1.3 *Needs:* line against its routes | routes cite [HTLP] §1.1 and need line truncations in `Lᵖ`; line lists [HTLP] §§2.1–2.2, line roadmap §3.1 | two omissions | C01 |
| C02 | two probe statements | both elaborate against the file's definitions, `sorry` the only warning | statable | C02 |

Supplier citations of the sections (all are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | HilbertTransformOnTheLine §1.3 | yes (open head) | yes | a.e. existence on `L¹` |
| 1.2 | HilbertTransformOnTheLine §2.1 | yes (open head) | yes | a.e. limit of `f ∗ Q_y`, `f ∈ Lᵖ`, `1 ≤ p < ∞` |
| 1.3 | HilbertTransformAndLittlewoodPaleyTheory §2.1 | yes (main) | yes | equality of Euclidean, torus and mean-zero torus norms for degree-zero symbols |
| 1.3 | HilbertTransformAndLittlewoodPaleyTheory §2.2 | yes (main) | yes | square `−I + P₀`; boundedness ⇔ convergence of partial sums |
| 1.3 | HilbertTransformAndLittlewoodPaleyTheory §1.1 | yes (main) | yes | cited in the route only; see C01 |
| 1.3 | HilbertTransformOnTheLine §3.1 | yes (open head) | yes | Pichorides' bound and sharpness, complex and real `f` |
| 2.1 | HilbertTransformAndLittlewoodPaleyTheory §1.2 | yes (main) | yes | `truncatedH`, `truncationLimit`; bodies identical |
| 2.1 | HilbertTransformOnTheLine §§1.1, 1.2, 2.1, 4.2 | yes (open head) | yes | definitions identical; affine rule; `H P_y = Q_y`; `φ₀` |
| 2.2 | HilbertTransformOnTheLine §1.1 | yes (open head) | yes | Hölder points |
| 2.2 | SpecialFunctionsEiLiErfIncompleteGamma §§8.1–8.2 | yes (main) | yes | `expIntegralEin`, `expIntegralEi`; bodies identical |
| 3.1 | HilbertTransformOnTheLine §§1.3, 3.1, 5.2 | yes (open head) | yes | moment formula needs `f` integrable only |
| 3.2 | SpecialFunctionsLegendre §§5.3, 7.2, 8.3 | yes (main) | yes | `W_{n−1}` form; `𝖰_2(0.3) = −0.5629746555` there |
| 4.1 | HilbertTransformOnTheLine §§3.2, 5.3 | yes (open head) | yes | skew-symmetry; Tricomi for `1/p₁ + 1/p₂ < 1` |
| Scope | OrthogonalPolynomialsOnTheUnitCircle §4.1; RealVariableHarmonicAnalysis §§5.1, 6.2; TemperedDistributionsHomogeneousAndPrincipalValue §3.1 | yes | yes | boundaries only |

Dependency check output: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`.

Downstream use: M. Riesz and Pichorides on the circle (Summary; 1.3), 5 clauses: circle and Haar measure → Mathlib `AddCircle.haarAddCircle`; `f̃` → 1.1 `circleConjugate`; `f ∈ Lᵖ`, `1 < p < ∞` → `MemLp`, binders `hp`, `hp'`; `A_p` → `pichoridesConstant` (copy of HilbertTransformOnTheLine §3.1); bound → `eLpNorm_circleConjugate_le`.

Downstream use: Tricomi's inversion of the airfoil equation (Summary; 4.1), 5 clauses: `𝒯` → 3.1 `finiteHilbertTransform`; `g ∈ L^q(−1,1)`, `q > 4/3` → `MemLp` on `volume.restrict (Ioo (−1) 1)`; formula → `airfoilSolution`; `𝒯 f = g` a.e. → `finiteHilbertTransform_airfoilSolution`; uniqueness up to `C` → `eq_airfoilSolution_of_finiteHilbertTransform_eq`.

Overlap check: read HilbertTransformOnTheLine, StieltjesTransform, TemperedDistributionsHomogeneousAndPrincipalValue, RadonTransform, FourierTransformPositivityInversionAndClassicalPairs, SpecialFunctionsBessel, SpecialFunctionsEiLiErfIncompleteGamma, OrthogonalPolynomialsOnTheUnitCircle; nothing shared (HilbertTransformOnTheLine's scope hands the circle, the interval, the airfoil equation and the tables of pairs to this roadmap; the others copy or cite the line definitions only).

Source independence: 0 passages compared with 0 sources (King, Grafakos and Pichorides could not be read); largest share King, 49 of 68 source mentions in the README; contents not compared with King's table of contents (not read). From the README's own locators: Layer 3.2 (King (11.265)–(11.288)) precedes Layer 4 (King (11.58)–(11.94)), and Layers 1–2 mix King Chs. 3–6 and 9 with Grafakos §§4.1, 5.1.

Research link: Layer 1 is M. Riesz's theorem with the sharp constant of Pichorides (1972) for the conjugate function; Layer 4 is Tricomi's inversion of the airfoil equation as presented in King (2009), Ch. 11, used in thin-airfoil theory and Cauchy-kernel integral equations. Rests on the README's references and its downstream-consumers section.

- Source locators checked against the text: 0 (no source readable).
- Library declarations opened at the pins: 12 (`herglotzRieszKernel` in `Mathlib/Analysis/Complex/Poisson.lean`; `Complex.besselJ` in `Mathlib/Analysis/SpecialFunctions/Bessel.lean`; `Polynomial.shiftedLegendre`; Tau Ceti `hardySubmodule`, `fourierCoeff_hardySubmodule_starProjection`, `Measure.differentiableOn_herglotzTransform`, `herglotzTransform_def`, `ae_rieszTransform_indicatorConstLp_eq_log_smul`, `HasStandardKernel.exists_mul_volume_lt_enorm_le`, `dawson`, `Complex.besselY`, `Complex.struveH`, `Complex.expIntegralE`).
- Cross-roadmap citations resolved: 27 section citations in 4 suppliers and 3 boundary roadmaps; 8 copied definitions compared body by body, all identical.
- Duplication: no conjugate function, finite Hilbert transform, airfoil statement or `Ei` in the pinned Mathlib or Tau Ceti; no other roadmap, open or on main, states them.
- Elaboration: `Suggested.lean` elaborates with 26 `sorry` warnings and no other message; no `set_option`, no sorry'd data.
- One-tactic probe: none of the 26 theorems closes with `simp`, `rfl` or `norm_num`.
- Elaborated types of all 41 declarations compared with the README; the eight definitions flagged for a dropped `[CompleteSpace E]` do not need it (their bodies are Bochner integrals and limits); the one theorem over general `E` keeps it.
- Automatic checks: one form check failed (N01); dependency check clean; nothing outside the folder changed.

## Not verifiable

- King, *Hilbert Transforms*, vols. 1–2 (all locators, including (11.63), (11.94), (11.357), (9.106)–(9.112), Table 1.13C): the publisher's page is the only copy found and is not open.
- Grafakos, *Classical Fourier Analysis*, 3rd ed. (Definition 4.1.5, Exercises 4.1.2, 4.1.4, 4.1.5, Theorem 4.1.7, Example 5.1.3, notes to Chapter 5): paywalled publisher.
- Pichorides 1972, *Studia Math.* 44: the journal's page could not be classified as an open copy.
- The description's statements about lean-SFIT, lean-DLMF and Tau Ceti after the pin: those repositories were not available.

## Source issues

- none

## For the human reviewers

- Not tested: King's *Hilbert Transforms* carries 49 of the 68 source mentions in the README and could not be read; neither the wording nor the arrangement was compared with it, and no locator was checked.
- Licence: the README's "Prior formalization" section credits lean-SFIT (commit `33d8c89`), and the copied line definitions follow its form according to HilbertTransformOnTheLine's `Suggested.lean`; the repository and its licence were not read.

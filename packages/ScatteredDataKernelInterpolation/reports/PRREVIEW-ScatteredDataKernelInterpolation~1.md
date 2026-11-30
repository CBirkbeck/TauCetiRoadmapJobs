# Review of ScatteredDataKernelInterpolation (pull request #3241 at 7c6ac35)

**Verdict:** needs changes

**Summary.** Needs changes: the stated theorems survived every instance I computed and `Suggested.lean` elaborates with `sorry` as its only warning, but four sentences beside the results assert false mathematics (the opening "exactly when", two Checks of 1.4, one step of the proof route of 3.2), and Schoenberg's theorem and Askey's truncated powers are also planned by the open roadmap SecondOrderRandomFields with no owner named. There are three small corrections and two format notes. None of the three cited texts could be read legally, so no source locator was checked against its text; that and the single-source share are left to the human reviewers.

## R01 (P2) — Unique solvability of the interpolation system for all distinct centres does not characterise strictly positive definite functions

The opening paragraph (README lines 4–6) says the system "is uniquely solvable for every choice of distinct centres in every dimension exactly when `Φ` is strictly positive definite". Only one direction holds, and a reader takes from it that the conditionally positive definite functions of Layer 3 give singular systems, which is the opposite of why they are used.

`Φ = −e^{−‖x‖²}` gives the negative of the Gaussian Gram matrix, invertible at all distinct centres in every dimension by 1.2, and is not positive definite (the form at one centre is `−c²`). Less trivially, `√(1 + ‖x‖²)` at two centres at distance `1` has Gram matrix `[[1, √2], [√2, 1]]`, determinant `−1`, and by 3.3 its negative is conditionally positive definite of order `1` with negative diagonal, so its matrices have `N − 1` positive eigenvalues and negative trace and are invertible.

Smallest change: "is uniquely solvable for every choice of distinct centres whenever `Φ` is strictly positive definite".

## R02 (P2) — The Check "continuity cannot be dropped" in 1.4 gives a function that satisfies both sides of the theorem

The Check (README lines 256–258) takes `ψ = 1` at `0` and `0` elsewhere and says it is strictly positive definite in every dimension "but it is not completely monotone". With the README's own convention (complete monotonicity is `TauCeti.IsCompletelyMonotoneOnIoi`, a condition on `(0, ∞)` only: `TauCeti/Analysis/CompletelyMonotone/Basic.lean` line 328), the zero function on `(0, ∞)` is completely monotone, and `ψ(1) ≠ ψ(0)`, so the right-hand side of `posDef_sq_norm_iff` holds as well as the left. I confirmed this by proving `TauCeti.IsCompletelyMonotoneOnIoi (fun t ↦ if t = 0 then 1 else 0)` at the pins. The example therefore does not show that the hypothesis is needed.

An example that does: `ψ(0) = 0` and `ψ(t) = e^{−t}` for `t > 0`. It is completely monotone on `(0, ∞)` and `ψ(1) ≠ ψ(0)`, but at two centres at distance `1` the Gram matrix is `[[0, e^{−1}], [e^{−1}, 0]]`, with eigenvalues `±e^{−1}`.

## R03 (P2) — The multiquadric `(c² + r²)^{|β|}` is not conditionally positive definite; only its multiple by `(−1)^{⌈|β|⌉}` is, and only for non-integer `|β|`

The last Check of 1.4 (README lines 259–261) says that for `β < 0` the function "is the multiquadric `(c² + r²)^{|β|}`, which is conditionally positive definite of order `⌈|β|⌉`". For `c = 1`, `|β| = 1/2`, two centres at distance `1` and the coefficient vector `(1, −1)`, which annihilates constants, the form is `2 − 2√2 = −0.828…`. For integer `|β|` the function is a polynomial in `‖x − y‖²` and 3.3 excludes it.

Smallest change: "whose multiple by `(−1)^{⌈|β|⌉}` is conditionally positive definite of order `⌈|β|⌉` when `|β| ∉ ℕ` (3.3), and which is not positive definite".

## R04 (P2) — In the route for Micchelli's theorem the polynomial part has degree at most `m − 1`; a term of degree `m` is not killed by the side conditions

The route of 3.2 (README lines 392–394) writes `φ` as "a polynomial of degree `≤ m` plus" an integral and says "the polynomial part and the Taylor terms are killed by the side conditions". An implementer following it would try to prove that `∑ c(x) c(y) ‖x − y‖^{2m}` vanishes, which is false: the first Check of 3.1 computes it for `m = 1` as `−2‖∑ c(x) x‖²`, nonzero at centres `0, 1` with `c = (1, −1)`.

What is true: the integration constants give a polynomial of degree `≤ m − 1` in `t`, whose terms `‖x − y‖^{2j}`, `j ≤ m − 1`, are killed (each monomial has degree `< m` in `x` or in `y`). An atom of `μ` at `0` contributes `(−1)^m μ({0}) t^m / m!`, and its form is nonnegative, not zero: expanding `‖x − y‖^{2m}`, only the terms of degree `m` in each variable survive, and they sum to `(−1)^m` times a sum of squares `‖∑ c(x) |x|^{2a} x^{⊗(m−2a)}‖²` with positive weights.

Smallest change: "a polynomial of degree `≤ m − 1` plus …; the polynomial part and the Taylor terms are killed by the side conditions, the atom of `μ` at `0` contributes a nonnegative multiple of `(−1)^m ‖x − y‖^{2m}`, …".

## R05 (P2) — Schoenberg's theorem in every dimension and Askey's truncated powers are planned twice, here and in the open roadmap SecondOrderRandomFields, and neither names the other

1.4 proves that `ψ(‖x‖²)` is positive definite in every dimension iff `ψ` is completely monotone, including the converse "by Bochner in each dimension and the limit `d → ∞` of the spherical means"; 1.3 proves that `(1 − ‖x‖)₊^ℓ` is positive definite on `ℝᵈ` for `ℓ ≥ ⌊d/2⌋ + 1`. The open pull request #3226 (SecondOrderRandomFields, a new roadmap) states the same two objects: in its 3.3 the completely monotone criterion for `Φ_∞` with the same Gaussian limit of spherical means (its README lines 516–518 and 522–526), in its 3.4 the truncated powers with real exponent, `(1 − t/a)₊^ν ∈ Φ_n` iff `ν ≥ (n + 1)/2` (lines 554–562), and in its 3.1 strict positive definiteness of every non-constant member of `Φ_d`, `d ≥ 2` (lines 461–462). Together these give `posDef_truncatedPower` for `d ≥ 2` and the semidefinite half of `posDef_sq_norm_iff`. Neither README nor either description mentions the other roadmap, so two implementers would build the same theorems.

Smallest change: choose one owner for each of the two objects and cite from the other. For instance, keep the strict statements here, say in "Scope and ownership" in one clause how each differs from its neighbour (integer exponent and strictness for `d = 1` in 1.3; strictness and the unnormalised `ψ` in 1.4), and cite SecondOrderRandomFields 3.3 for the converse direction of 1.4 instead of re-proving it; or have SecondOrderRandomFields cite 1.3 and 1.4. Whichever is chosen, name the order of the two pull requests in the description.

## C01 — SpecialFunctionsMotionGroupsBessel is on main, not an open pull request

The README calls the supplier of the radial Fourier transform "open PR #2933" in six places (lines 38, 194, 702, 784 and the two citations they introduce), and the docstrings of `Suggested.lean` do so twice (the module docstring and `radialFourier`). The roadmap is on main, and its §5.3 states `fourier_radial` with the formula and hypotheses quoted in the supplier contract. Cite it as the other suppliers are cited, by name and section with a link, and drop the pull-request number.

## C02 — The description still lists SpecialFunctionsMotionGroupsBessel as an open supplier that must merge first

"Suppliers, open PRs: #2933 SpecialFunctionsMotionGroupsBessel §5.3" and the dependency list that follows describe an earlier state: that roadmap is on main, so it belongs under "Suppliers, on main" and nothing has to merge first. Once R05 is settled the description should also say how this pull request is ordered against #3226.

## C03 — The opening paragraph states the two-sided Fourier decay of `φ_{d,k}` without its hypothesis

Line 16 says the transforms decay "exactly like `‖ξ‖^{−d−2k−1}`" for all `φ_{d,k}`; 2.4 assumes `k ≥ 1`, or `k = 0` and `d ≥ 3`, and its own Check shows that the lower bound fails for `(d, k) = (1, 0)`, where the transform `(sin πξ/πξ)²` has zeros. Add "for `k ≥ 1`, or `k = 0` and `d ≥ 3`".

## N01 — Pull-request numbers and a commit hash remain in the README

Apart from C01: "KernelSupportVectorMachines (PR #3008)" in "Scope and ownership", and the Mathlib pull-request numbers and the commit hash under "Prior formalization". Name the roadmap or the Mathlib file instead.

## N02 — Two formulas with TeX-style subscripts stand outside code spans

The formula for Wendland's `F_d φ(r)` in 1.3 (line 199) and `F_d φ = F_{d−2}(Iφ)` in 2.1 (line 272) would read as the other formulas do inside code spans.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Summary, "exactly when" | `−e^{−‖x‖²}`; `√(1+r²)` at distance 1 | Gram of first invertible, form `−c²`; second det `1 − 2 = −1` | false | R01 |
| 1.1 `posDef_ofReal_iff` | `z = a + ib`, `A` real symmetric; `sin` | `z*Az = aᵀAa + bᵀAb`; odd `Φ` fails Hermitian both sides | true | none |
| 1.1 strict Bochner | `dim V = 0`; Dirac at 0, `d ≥ 1` | support `{0}` open in `ℝ⁰`, constant `μ(V) > 0`; `(1,−1)` gives 0 | true | none |
| 1.2 `posDef_iff_of_integrable` | triangle; indicator of `[−1,1]`; `dim V = 0` | `𝓕 = (sin πξ/πξ)² ≥ 0`; `sin(2πξ)/(πξ)` changes sign; constant `c`: both sides `c > 0` | true | none |
| 1.2 Gaussian | two centres at distance `σ`; `d = 0` | det `1 − e^{−1} = 0.632`; one point, value 1 | true | none |
| 1.3 `radialFourier` | Gaussian `a=1.3`, `r=0.7`, `d=3`; `d = 1`, `d = 3` | `3.7567 · 0.02423 = 0.09103`; `2∫φ cos`, `(2/r)∫φ t sin` | agrees with README | none |
| 1.3 Askey | `d'=2ℓ−1`; `ℓ=1` on `ℝ³` at `ρ=1.164`; `d = 0` | `⌊d'/2⌋+1 = ℓ`, `d' ≥ d`; transform `−0.02328`; value 1 | true, bound sharp | none |
| 1.4 `posDef_sq_norm_iff` | `d = 0`; `ψ = 1_{0}`; `ψ(0)=0, e^{−t}` | `ψ(0) > 0` follows; first satisfies both sides (Lean proof); second: eigenvalues `±e^{−1}` | theorem true; Check false | R02 |
| 1.4 Check on `β < 0` | `c=1`, `|β|=1/2`, `(1,−1)` at distance 1 | `2 − 2√2 = −0.828` | false as written | R03 |
| 2.1 dimension walk | Gaussian profile, `d=3`, `r=0.3` | `I e^{−at²} = e^{−ar²}/(2a)`; both sides `(π/a)^{d/2} e^{−π²r²/a} = 1.8970`; factor `2π` from `(2π)^{d/2}` rescaling | true | none |
| 2.1 Check on `I(1−r)₊^ℓ` | `ℓ=1`, `r=0` | `1/6` both sides; general identity by `u = 1 − t` | true | none |
| 2.2 degree, vanishing | `k=0`; one step of `I` | degree `ℓ`; `n ↦ n+2` with leading coefficient `−aₙ/(n+2)` | true | none |
| 2.2 `contDiff_wendland` | `φ_{1,1} ∝ 1 − 6r² + 8r³ − 3r⁴`; `φ_{1,0}` | `|r|³` is `C²` not `C³`; zero of order 3 at 1; `k=0` only continuous | true | none |
| 2.2 `wendland_one`, table | `d=3` | `(1−r)⁴(4r+1)/20`; `φ_{3,2}(0) = 3/1680` | true | none |
| 2.3 minimality | `d=3,k=0`, `(1−r)(1+br)`; `d=1,k=1` | minima `−9.5e−4, −2.5e−6, +3.6e−7 (b=−1), −3.3e−6, −4.3e−3, −0.023, −0.045`; `(1−r)³(3r+1)`, degree 4 | consistent | none |
| 2.4 decay | `d=0`, `k ≥ 1`; `(1,0)` | single point, bounds trivial; zeros at nonzero integers | hypothesis needed | C03 (summary) |
| 3.1 definitions | `−‖x−y‖²`, `c=(1,−2,1)` at `0,1,2`; `−‖x−y‖`, `(1,1)`, `(1,−1)` | form `2‖∑cx‖² = 0`; `−2`, `+2` | Checks true | none |
| 3.2 `micchelli` | `φ=−t`, `m=0,1`; `φ=t`, `m=1,2`; `φ=−t²`, `m=1` | `−2` at `(1,1)`; `−2‖∑cx‖² < 0` resp. `= 0`; `−24` at `(1,−2,1)` | iff holds on each | none |
| 3.2 route | `φ=−t`, `m=1` | polynomial part of degree 1 gives `2‖∑cx‖² ≠ 0` | sentence false | R04 |
| 3.2 strictness | `φ=−√t`, `m=1`; `φ=−t+e^{−t}`, `m=2`; `d=0` | `−φ' = 1/(2√t)`; `φ''=e^{−t}`, quadratic part killed; vacuous for `m ≥ 1` | true | none |
| 3.3 three families | derivatives of order `m` | `∏(β−j) > 0` times `(c²+t)^{β−m}`; `t^{β/2−m}`; `k!/(2t)` | completely monotone | none |
| 3.4 augmentation | null vector; `N=0`; `m=0` | `αᵀAα = −(Pᵀα)ᵀβ = 0`; forces `m=0`, unique `((), 0)`; `m−1 = 0` in ℕ handled by `p = 0` | true | none |
| 4.1 `kernelInterpolant_spec` | index bookkeeping | `s(xᵢ) = (AA⁻¹y)ᵢ`; `u_j(x_k) = (A⁻¹A)_{jk}`; third conjunct needs symmetry | true | none |
| 4.2 `powerFunction_sq_le` | one centre, Gaussian `σ=1`, distance 1 | `1 − e^{−1} = 0.632`; `Q_z(0) = K(z,z)` | true | none |
| 4.3 error bound | projection onto finite span | `Π f = ∑ αⱼ k_{xⱼ}`, `Aα = f(x)`; `f(z)−s(z) = ⟪f, k_z − Πk_z⟫` | true | none |
| 5.1 closed ball | `‖x‖=a ≤ δ`, `λ ∈ [0,δ]`; open ball | `a² − λa + λ² ≤ δ²` at `λ=0,δ`; with `δ/2`: at most `3δ²/4` | true | none |
| 5.2 reproduction | `h = 0`; `Ω = ∅`; `N = 0` | forces `Ω` finite, excluded by cones; vacuous; fill `= ∞` | no junk power | none |
| 5.3 native-space smoothness | `k=0`; `(1−|x−y|)₊` | continuous kernel gives continuous functions; `k_0` not differentiable at 0, `2k = 0` | true | none |
| 5.4 estimate | `k=0`; `Ω` nonempty | exponent `1/2`; Gram invertible by 2.2 and injectivity | well posed | none |
| 6.1 distances | centres `0,1,3`; `N=1`; Gaussian `a=1,d=1,R=1` | `q = 1/2`; `sInf ∅ / 2 = 0`; `√π e^{−π²} = 9.167·10⁻⁵` | Checks true | none |
| 6.2 bound and threshold | `d = 1…4`; `d=0` | `M_d = 6.283, 8.449, 10.635, 12.83`; `4π/3 > 0`; `‖ξ‖ ≤ 2M/2π = M/π` | true as translated | none |
| 6.3 Gaussian | general `d`; `d=1`, `a=0.5`, `q=2.76` | `(2π)^{−d/2}(π/a)^{d/2} = (2a)^{−d/2}`; bound `1.43·10⁻⁵` (README `1.38·10⁻⁵`, within rounding of `q`) | agrees | none |
| 6.3 Wendland | `q ≤ Q` | `(πq/(πQ+M_d))^{d+2k+1} · q^{−d} ∝ q^{2k+1}` | true | none |

- Source locators checked against the text: 0 of about 84 (78 in Wendland's book, 4 in Fornberg–Flyer, 2 in Plonka–Potts–Steidl–Tasche); none of the three texts is legally readable.
- Library declarations opened at the pins: `Matrix.PosDef`, `Matrix.PosSemidef` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean` lines 62, 176, finitely supported vectors); `TauCeti.IsCompletelyMonotoneOnIoi` (`TauCeti/Analysis/CompletelyMonotone/Basic.lean` line 328); `Matrix.PosSemidef.KolmogorovSpace`, `kolmogorovFeature`, `inner_kolmogorovFeature`, `kolmogorovFeature_dense` (`TauCeti/Analysis/PositiveDefinite/Kernel/Kolmogorov.lean` lines 127–192). No strict positive definiteness, Wendland function, conditional positive definiteness, fill or separation distance in the pinned Tau Ceti.
- Cross-roadmap citations resolved on main: KernelsAndSpectralMethods §8.1, §8.2 (both definitions agree character for character with its `Suggested.lean`), §11.3 and its kernel convention; SpecialFunctionsBessel §§1.5, 2.2, 2.3, 6.2, 6.5; SpecialFunctionsMotionGroupsBessel §5.3 `fourier_radial`; MathematicalStatisticsNonparametric §5.8; StatisticalLearningTheory §4.3.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no change outside the roadmap folder.
- Elaboration of `Suggested.lean` at the pins: 32 `sorry` warnings, nothing else. Elaborated types compared with the README statements: no lost binder; `Real.Gamma (↑d / 2 + 1)` is real division.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on the 32 sorried theorems: none closes. The two proved declarations are marked as checks.
- Not recomputed: the `27³` wave-packet value in 1.3, the random-centre experiments of 3.3, 4.2 and 6.2–6.3, the numerical table of 2.4.

Overlap check: read SecondOrderRandomFields, QuasiMonteCarloSparseGridsAndTractability, KernelSupportVectorMachines, FastAndNonequispacedFourierTransforms, PowerSpectraAndWienerKhinchin, KernelsAndSpectralMethods, PositiveDefiniteSequencesAndToeplitzForms, HankelFormsAndRealMomentProblems; Schoenberg's theorem in every dimension and the truncated powers are shared with SecondOrderRandomFields with no owner named (R05); the Gaussian and inverse multiquadric kernels are owned by KernelsAndSpectralMethods §8.2 and cited; nothing else shared.

Source independence: 0 passages compared with 0 sources, since none of the three texts could be read; largest share Wendland 2004, about 78 of 84 locators; contents compared only through the chapter numbers of the README's own locators (Layer 1 ↔ Ch. 5–7, Layer 2 ↔ Ch. 9–10, Layer 3 ↔ Ch. 8, Layer 4 ↔ Ch. 6, 11, Layer 5 ↔ Ch. 1, 3, 10, 11, Layer 6 ↔ Ch. 4, 10, 12): not one to one, table of contents itself not read.

Research link: the README's sources: Wendland (2004) for positive definite and compactly supported radial functions, native-space error and stability bounds; Fornberg–Flyer (2015) for radial basis function methods for PDEs. Its "Downstream consumers" names kernel quadrature, meshless collocation and Gaussian process regression. Rests on the README; no source text read.

## Not verifiable

- Every locator into Wendland, *Scattered Data Approximation* (2004), including the whole seeded sample (1.2, 1.3, 2.1, 2.2, 2.3, 3.1, 3.3, 3.4, 4.1, 4.3, 5.1, 5.2, 5.3, 6.1, 6.2): the DOI resolves to the publisher's page only, and the sources cache holds no copy.
- Fornberg–Flyer, *Acta Numerica* 24 (2015), §2.2.1, §2.2.2, (2.3)–(2.4): publisher's page only.
- Plonka–Potts–Steidl–Tasche, Corollary 4.30, Remark 4.32 and (4.27): paywalled; the misprint the README attributes to Remark 4.32 could not be confirmed.
- Indirect support only, from cached arXiv texts that cite the book: Theorem 6.11 for strict positive definiteness of a band-limited kernel (arXiv:0907.5309, its text line 1229), Theorem 9.13 for the compactly supported kernels (arXiv:1703.01717, its text line 316), and the page numbers of Theorems 6.10, 7.13 and 7.15 as KernelsAndSpectralMethods §8.2 gives them.

Automatic checks set aside as false positives: the section comment in `Suggested.lean` with no declaration under it heads the list of `#check` lines that pin library declarations, which is its purpose.

## Source issues

- none

## For the human reviewers

- **Not tested.** Wendland's 2004 monograph carries about 78 of the README's 84 page locators and could not be read: wording and arrangement were not compared with it, and no locator was checked.
- **Licence.** The README names the author's own public formalisation lean-NASC (Apache-2.0, `NASC/SplinesAndKernels.lean` at 8efdbf7). Its declarations differ in name and statement from `Suggested.lean`; only the name `radialIntegral` recurs, with another body.
- **Source errata.** The README (1.3) reports a misprint in Plonka–Potts–Steidl–Tasche, Remark 4.32 (`t^{d/2−1}` for `t^{d/2}`); the formula with `t^{d/2}` is the correct one (value `0.09103` recomputed), but the printed text was not seen.

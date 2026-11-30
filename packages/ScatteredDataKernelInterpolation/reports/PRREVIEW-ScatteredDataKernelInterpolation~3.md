# Review of ScatteredDataKernelInterpolation (pull request #3241 at 1de6b09)

**Verdict:** needs changes

**Summary.** Needs changes, for two sentences in proof routes that assert false mathematics: the integral representation in the route of Micchelli's theorem (3.2) has the wrong sign for odd `m` and a divergent integral in general, and the route of 2.2 states the dimension walk with the factor `(2π)^k` where 2.1 gives `(2π)^{−k}`. Every stated theorem held on the instances computed, the five earlier findings are repaired except for the 3.2 route (partly), and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction and one format note. None of the three cited texts could be read legally, so no source locator was checked against its text; that is left to the human reviewers.

## R01 (P2) — The representation of `φ` in the route of Micchelli's theorem has the wrong sign for odd `m`, and its integral diverges for `φ(t) = −√t`, `m = 2`

The route of 3.2 (README lines 405–413) writes `φ` as a polynomial of degree `≤ m − 1` plus `(−1)^m μ({0}) t^m/m!` plus "`∫_{(0,∞)} (e^{−st} − T_{m−1}(e^{−st}))(−s)^{−m} dμ(s)`". An implementer who follows it gets a nonpositive form for odd `m`, and for some admissible `φ` no such decomposition exists. This is the passage of the earlier finding on the degree of the polynomial part: the degree and the atom at `0` are now right, the integral term is not.

Sign. From `(−1)^m φ^{(m)}(t) = ∫ e^{−st} dμ(s)` the integral term must have `m`-th derivative `(−1)^m e^{−st}`, so its weight is `s^{−m}`, not `(−s)^{−m}`. For `m = 1`, `φ(t) = −t + e^{−t}` (so `−φ' = 1 + e^{−t}`, `μ = δ₀ + δ₁`): `φ(0.7) − φ(0) = −1.2034`, the printed formula gives `−0.7 + (1 − e^{−0.7}) = −0.1966`, the weight `s^{−m}` gives `−1.2034`.

Divergence. `φ(t) = −√t` with `m = 2` satisfies the hypotheses (`φ'' = t^{−3/2}/4`, `μ` has density `s^{1/2}/(2√π)`), but `(e^{−st} − 1 + st) s^{−2}` behaves like `t/s` at infinity, so the integral against `μ` grows like `√S` (computed for `t = 1`: `16.4`, `196`, `1996` at `S = 10², 10⁴, 10⁶`). Indeed `φ'(0) = −∞`, so `φ` has no Taylor polynomial of degree `1` at `0`.

Smallest change: subtract the Taylor polynomial only for small `s`, with the weight `s^{−m}`: "… plus `∫_{(0,1]} (e^{−st} − T_{m−1}(e^{−st})) s^{−m} dμ(s) + ∫_{(1,∞)} e^{−st} s^{−m} dμ(s)`", the second integral being finite at `t = 0` by the continuity of `φ` at `0` and monotone convergence. The rest of the route then holds as written: the form is `∫_{(0,∞)} s^{−m} ∑ c(x) c(y) e^{−s‖x − y‖²} dμ(s)` plus the atom's term, both nonnegative.

## R02 (P2) — In the route for the positive definiteness of `φ_{d,k}` the radial transform is `(2π)^{−k}`, not `(2π)^k`, times that of the truncated power

The route of 2.2 (README lines 317–319) says the radial transform of `φ_{d,k}` in dimension `d` "is `(2π)^k` times that of `(1 − r)₊^{⌊d/2⌋+k+1}` in dimension `d + 2k`". This contradicts 2.1 of the same README: `radialFourier d φ r = 2π · radialFourier (d − 2) (Iφ) r` gives `radialFourier (d − 2) (Iφ) = (2π)^{−1} radialFourier d φ`, hence `(2π)^{−k}` after `k` steps. With the Gaussian profile `e^{−1.3t²}`, `d = 3`, `r = 0.3`: the transform of `Iφ` in dimension `1` is `1.89699/(2π) = 0.3019`, that of `φ` in dimension `3` is `1.89699`. The sign conclusion is unaffected, but an implementer who states the identity as printed proves a false lemma, and the constants of 2.4 and 6.3 inherit it.

Smallest change: "is `(2π)^{−k}` times that of …".

## C01 — The opening paragraph states Schoenberg's and Micchelli's equivalences without the continuity of the profile at `0`

Lines 11–13 and 18–20 give the two "iff" statements for an arbitrary `ψ`, respectively `φ`; 1.4 and 3.2 assume continuity on `[0, ∞)` (and smoothness on `(0, ∞)` for 3.2), and the README's own Check in 1.4 (`ψ(0) = 0`, `ψ(t) = e^{−t}` for `t > 0`, Gram eigenvalues `±e^{−1}`) shows the first fails without it. For the second, `φ(0) = −1`, `φ = 0` on `(0, ∞)`, `m = 0` gives the form `−‖c‖²` while `φ` restricted to `(0, ∞)` is completely monotone. Add "for `ψ` continuous on `[0, ∞)`" and "for `φ` continuous on `[0, ∞)` and smooth on `(0, ∞)`".

## N01 — Mathlib pull-request numbers, a commit hash and the word "open" for two roadmaps remain in the text

Under "Prior formalization" the README names three Mathlib pull requests by number and a commit of lean-NASC; SecondOrderRandomFields and KernelSupportVectorMachines are called "the open roadmap" in five places (README lines 40, 724, 741, 817 and the module docstring of `Suggested.lean`), which goes stale when they merge. Name the Mathlib file or topic, and cite the two roadmaps by name and section only.

## Questions for the author

- 5.2 cites Wendland's Theorem 3.14 for a bounded `Ω`. Is that theorem stated for a compact `Ω`, with boundedness coming only from Theorem 11.8? The text could not be read; the statement here is plausible for bounded sets because the fill distance is a supremum over `Ω` itself.

## Verified sound

Earlier findings at this head: the opening "exactly when" now reads "whenever" (repaired); the Check "continuity cannot be dropped" in 1.4 now uses `ψ(0) = 0`, `e^{−t}` (repaired); the Check on `β < 0` now says the multiquadric "is not positive definite" and gives the form `2 − 2√2` (repaired); the 3.2 route has degree `≤ m − 1` and the atom at `0` (partly: R01); Schoenberg and Askey are now consumed from SecondOrderRandomFields §§3.1, 3.3, 3.4, which lists this roadmap as a consumer (repaired). The three small corrections and the TeX note are applied; the pull-request numbers of Mathlib remain (N01).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Summary, solvability | strictly positive definite ⇒ invertible Gram | one direction only is now claimed | true | none |
| Summary, Schoenberg and Micchelli | `ψ(0)=0, e^{−t}`; `φ(0)=−1, 0` | eigenvalues `±e^{−1}`; form `−‖c‖²` with right side true | hypothesis missing in summary | C01 |
| 1.1 `posDef_ofReal_iff` | `a + ib`, `A` real symmetric; `sin` | form `aᵀAa + bᵀAb`; odd `Φ` fails Hermitian on both sides | true | none |
| 1.1 independence, strict Bochner | `dim V = 0`; Dirac at `0` | support interior nonempty iff `μ ≠ 0`, value `μ(V) > 0`; `(1,−1)` gives `0` | true | none |
| 1.2 `posDef_iff_of_integrable` | triangle; indicator of `[−1,1]`; `dim V = 0` | `(sin πξ/πξ)² ≥ 0`; `sin(2πξ)/(πξ)` changes sign; constant `c`: both sides `c > 0` | true | none |
| 1.2 Gaussian | two centres at distance `σ` | determinant `1 − e^{−1} = 0.6321` | true | none |
| 1.3 `radialFourier` | Gaussian `a=1.3`, `r=0.7`, `d=3`; `d=1`, `d=3` closed forms | `0.0910329976` both sides; `2∫φ cos`, `(2/r)∫φ t sin` | agrees | none |
| 1.3 misprint Check | exponent `t^{1/2}` against `t^{3/2}`, `‖ω‖=1.1` | `4.14883` against `2.97682 = (π/a)^{3/2} e^{−ω²/4a}` | README values right | none |
| 1.3 Askey, strict, new route | `ℓ ≥ ⌊d/2⌋+1` against `(d+1)/2`; `ℓ=1`, `d=3`; `d=0,1` | even `d`: `d/2+1`; odd: equality; transform `−0.0232807` at `ρ=1.164`; value `1`; `d=1` via 1.2 | true, bound sharp | none |
| 1.4 `posDef_sq_norm_iff` | `d=0`; `1−t` at distance 2; converse via `ψ(t²)/ψ(0)` | `ψ(0)>0`; Gram `[[1,−3],[−3,1]]`; `φ(√t)=ψ(t)/ψ(0)` | true | none |
| 1.4 Checks | `ψ(0)=0, e^{−t}`; `c=1`, `β=−1/2`, `(1,−1)` | eigenvalues `±0.3679`; form `2−2√2 = −0.8284` | Checks true | none |
| 2.1 dimension walk | Gaussian, `d=3,4,5`, `r=0.3` | `1.89699`, `2.94896`, `4.58428` on both sides (`d=3` right side to quadrature accuracy) | true | none |
| 2.1 Check on `I(1−r)₊^ℓ` | exact polynomials, `d = 0…7` | `I(1−r)^ℓ = (1−r)^{ℓ+1}((ℓ+1)r+1)/((ℓ+1)(ℓ+2))` | true | none |
| 2.2 definition, degree, `wendland_one` | `d = 0…5`, `k = 0…3`, exact | degree `⌊d/2⌋+3k+1`; `φ_{3,1}=(1−r)⁴(4r+1)/20`; `φ_{3,2}=(1−r)⁶(35r²+18r+3)/1680` | true | none |
| 2.2 `contDiff_wendland` | same range, exact | odd coefficients below `2k` vanish, coefficient of `r^{2k+1}` nonzero, zero of order `⌊d/2⌋+2k+1` at `1` | `C^{2k}`, not better | none |
| 2.2 route, factor | Gaussian, one step | `0.3019` against `1.89699`: factor `(2π)^{−1}` | sentence false | R02 |
| 2.3 minimality | `(1−r)(1+br)` on `ℝ³`; `d=1,k=1`; `d=0` | minima `−9.4e−4, −2.5e−6, +1.1e−7 (b=−1), −3.3e−6, −4.3e−3, −0.0233, −0.0454`; `φ_{1,1}=(1−r)³(3r+1)/12` | consistent | none |
| 2.4 decay | `(1,1), (3,0), (3,1), (1,0)`, `r ∈ [0.5, 40]` | scaled transform in `[0.0028, 0.215]`, `[0.0178, 1.353]`, `[0.0043, 0.235]`; `(1,0)` minimum `≈ 0` | hypothesis needed and sufficient here | none |
| 3.1 definitions | `−‖x−y‖²`, `(1,−2,1)` at `0,1,2`; `−‖x−y‖` | form `2‖∑cx‖² = 0`; `−2` at `(1,1)`, `+2` at `(1,−1)` | Checks true | none |
| 3.2 `micchelli` | `φ=−t`, `m=0,1`; `φ=t`, `m=1,2`; `φ=−t²`, `m=1` | `−2`; `−2‖∑cx‖²` resp. `0`; `−24` at `(1,−2,1)` | iff holds on each | none |
| 3.2 route | `−t+e^{−t}`, `m=1`; `−√t`, `m=2`; atom limit | `−1.2034` against `−0.1966`; integral `≈ 2√S`; `s^{−m}∑cc e^{−sr²} → (−1)^m∑cc r^{2m}/m!` | integral term false, atom term true | R01 |
| 3.2 strictness | `d=0`; `φ=−√t`, `m=1` | vacuous for `m ≥ 1`; `−φ' = 1/(2√t)` | true | none |
| 3.3 three families | `m`-th derivatives | `∏(β−j) > 0` times `(c²+t)^{β−m}`; `t^{β/2−m}`; `k!/(2t)` | completely monotone | none |
| 3.4 augmentation | null vector; `N=0`; `m=0` | `αᵀAα = −(Pᵀα)ᵀβ = 0`; unisolvence forces `m=0`; `p=0` clause | true | none |
| 4.1 `kernelInterpolant_spec` | index bookkeeping | `s(xᵢ)=(AA⁻¹y)ᵢ`; `u_j(x_k)=(A⁻¹A)_{jk}`; third conjunct uses symmetry | true | none |
| 4.2 `powerFunction_sq_le` | one centre, Gaussian `σ=1`, distance 1; `z = xⱼ` | `1 − e^{−1} = 0.6321`; `Q = 0` | true | none |
| 4.3 error bound | projection onto finite span | `f(z)−s(z) = ⟪f, k_z − Πk_z⟫`, norm `√Q_z(u*)` | true | none |
| 5.1 closed and open ball | axis `−x/‖x‖`, `λ ∈ {0, δ}`; open ball, `δ/2` | `‖x‖²−λ‖x‖+λ² ≤ δ²` at both ends; `‖x‖²−δ‖x‖/2−3δ²/4 < 0` | true | none |
| 5.2 reproduction | `h=0`; `Ω=∅`; `d=0`; two centres | excluded by infinite cones; vacuous; no unit axis; weights `±1/h` | no junk power | none |
| 5.3 smoothness | `k=0`, `(1−|x−y|)₊` | `k₀` continuous, not differentiable at `0` | true | none |
| 5.4 estimate | `k=0`, `d=1`; `d=0` | exponent `1/2`; `Ω=∅`, vacuous | well posed | none |
| 6.1 distances | `0,1,3`; `N=1`; Gaussian `a=1,d=1,R=1` | `q=1/2`; `sInf ∅/2 = 0`; `√π e^{−π²} = 9.1677·10⁻⁵` | Checks true | none |
| 6.2 bound and threshold | `d = 0…5`, `d ≤ 2·10⁴` | `M_d = 4.189, 6.2832, 8.4492, 10.6347, 12.8285, 15.0265`; `M_d/d` decreasing, max `2π`, `2.2077` at `10⁴` | true as translated | none |
| 6.3 Gaussian | general `d`; `d=1`, `a=0.5` | `(2π)^{−d/2}(π/a)^{d/2} = (2a)^{−d/2}`; `1.431·10⁻⁵` at `q=2.76`, `1.381·10⁻⁵` at `q=2.755` | agrees to rounding of `q` | none |
| 6.3 Wendland | `q ≤ Q`; two far centres | `(πq/(πQ+M_d))^{d+2k+1} q^{−d} ∝ q^{2k+1}`; form `φ(0)‖α‖²` | true | none |

- Source locators checked against the text: 0 of about 82 page locators (77 in Wendland's book, 3 in Fornberg–Flyer, 2 in Plonka–Potts–Steidl–Tasche).
- Library declarations opened at the pins: `Matrix.PosSemidef`, `Matrix.PosDef` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean` lines 62, 176, finitely supported vectors); `Complex.besselJ` (`Mathlib/Analysis/SpecialFunctions/Bessel.lean` line 55, regularized `₀F₁`, so order `−1/2` is right); `Function.IsRadial` (`Mathlib/Analysis/Normed/Group/RadialFunction.lean` line 36); `TauCeti.IsCompletelyMonotoneOnIoi` (`TauCeti/Analysis/CompletelyMonotone/Basic.lean` line 328); `TauCeti.hausdorff_bernstein_widder` and `_onIoi` (`…/Bernstein/HausdorffBernsteinWidder.lean` line 66, `…/OpenHalfLine.lean` line 254, the latter with a possibly infinite measure); `TauCeti.bochner`, `TauCeti.fourier_re_nonneg_of_posSemidef`, `TauCeti.posSemidef_cexp_neg_mul_sq_norm`. No strict positive definiteness of a translation kernel, Wendland function, conditional positive definiteness, fill or separation distance in the pinned Tau Ceti or Mathlib.
- Cross-roadmap citations resolved: on main, KernelsAndSpectralMethods §§8.1, 8.2 (both kernel definitions agree with its `Suggested.lean`), §11.3 and its kernel convention; SpecialFunctionsBessel §§1.5, 2.2, 2.3, 6.2, 6.5; SpecialFunctionsMotionGroupsBessel §§5.2, 5.3 (`fourier_radial`, same formula); MathematicalStatisticsNonparametric §5.8; StatisticalLearningTheory §4.3. At the head of #3226, SecondOrderRandomFields §3.1 (strictness for `d ≥ 2`, README line 463), §3.3 (completely monotone criterion, line 518), §3.4 (truncated powers, line 557), with the hypotheses the supplier contract quotes.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no change outside the roadmap folder.
- Elaboration of `Suggested.lean` at the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d): 32 `sorry` warnings, nothing else. Elaborated types compared with the README statements: no lost binder, nothing changed.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on the 32 sorried theorems: none closes. The two proved declarations are marked as checks.
- Headlines: all 32 named theorems and 17 definitions of the README are in `Suggested.lean`; the three prose targets (polynomial reproduction, minimal norm, derivative reproduction) are declared as prose.
- Not recomputed: the `27³` wave-packet value in 1.3 and the random-centre experiments of 3.3, 4.2, 6.2 and 6.3.

Overlap check: read SecondOrderRandomFields, QuasiMonteCarloSparseGridsAndTractability, KernelSupportVectorMachines, FastAndNonequispacedFourierTransforms, PowerSpectraAndWienerKhinchin, KernelsAndSpectralMethods, PositiveDefiniteSequencesAndToeplitzForms, HankelFormsAndRealMomentProblems; the semidefinite Schoenberg and truncated-power theorems are owned by SecondOrderRandomFields §§3.1, 3.3, 3.4 and cited; the Gaussian and inverse multiquadric kernels are owned by KernelsAndSpectralMethods §8.2 and cited; nothing else shared.

Source independence: 0 passages compared with 0 sources, since none of the three texts could be read; largest share Wendland 2004, about 77 of 82 locators; contents compared only through the chapter numbers of the README's own locators (Layer 1 ↔ Ch. 5–7, Layer 2 ↔ Ch. 9–10, Layer 3 ↔ Ch. 8, Layer 4 ↔ Ch. 6, 11, Layer 5 ↔ Ch. 1, 3, 10, 11, Layer 6 ↔ Ch. 4, 10, 12): not one to one, table of contents itself not read.

Research link: the README's sources: Wendland (2004) for positive definite and compactly supported radial functions with native-space error and stability bounds; Fornberg–Flyer (2015) for radial basis function methods for PDEs. "Downstream consumers" names kernel quadrature, meshless collocation and Gaussian process regression. Rests on the README; no source text read.

## Not verifiable

- Every locator into Wendland, *Scattered Data Approximation* (2004), including the whole seeded sample (1.2, 1.3, 2.1–2.4, 3.2, 3.4, 4.1–4.3, 5.1–5.3, 6.3): the DOI leads to the publisher's page only, and no copy is held.
- Fornberg–Flyer, *Acta Numerica* 24 (2015), §2.2.1, §2.2.2, (2.3)–(2.4): publisher's page only.
- Plonka–Potts–Steidl–Tasche, Corollary 4.30, Remark 4.32 and (4.27): paywalled; the misprint the README attributes to Remark 4.32 could not be confirmed in print.

Automatic checks set aside as false positives: the section comment in `Suggested.lean` with no declaration under it heads the list of `#check` lines that pin library declarations, which is its purpose.

## Source issues

- none

## For the human reviewers

- **Not tested.** Wendland's 2004 monograph carries about 77 of the README's 82 page locators and could not be read: wording and arrangement were not compared with it, and no locator was checked.
- **Licence.** The README names the author's own public formalisation lean-NASC (`NASC/SplinesAndKernels.lean`). Its error bound is an abstract feature-map statement; whether `Suggested.lean` reuses any of it under a compatible licence is yours to read.
- **Source errata.** The README (1.3) reports a misprint in Plonka–Potts–Steidl–Tasche, Remark 4.32 (`t^{d/2−1}` for `t^{d/2}`). The values it gives for the two exponents were recomputed (`4.1488`, `2.9768`), but the printed text was not seen.

# Review of AnalyticCombinatoricsSingularityAnalysis (pull request #3472 at aa8af75)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or supplier citation was found false, and the folder is ready for a human's final approval. Every stated theorem was instantiated and recomputed (table in the board report), every numerical Check was recomputed independently and agrees to the digits printed, and all Flajolet–Sedgewick and DLMF locators were read at the text. There are three small corrections and two format notes, none blocking. Two cited books (Pemantle–Wilson–Melczer and Wong) could not be read legally, and one licence fact is left for the human reviewers.

## C01 — Two sentences of *Scope and ownership* say the libraries contain things that the pinned libraries do not, or omit what they do contain

A reader who looks for Darboux's comparison theorem in the pinned Tau Ceti finds nothing. In "Not owned here" (README lines 684–689) the text says Darboux's method "is formalized in Tau Ceti (Darboux's comparison theorem for circle Laurent coefficients …)" and "so is" the single-pole coefficient asymptotics. At the pin (Tau Ceti `2fd255d`) the only file about circle Laurent coefficients is `TauCeti/Analysis/Complex/Laurent/Basic.lean`, which has the coefficient, its additivity, its Cauchy estimate (line 100) and its independence of the radius (line 123), and no comparison or asymptotic theorem. The pull request's description says "formalized in Tau Ceti after the pin", which is the accurate form; the README should say the same, or simply that AsymptoticExpansions §13.6 owns both.

In the next bullet (line 693), "Mathlib has `FormalMultilinearSeries.radius` with its liminf form" undersells the pin: `FormalMultilinearSeries.radius_inv_eq_limsup` (`Mathlib/Analysis/Analytic/RadiusLiminf.lean`, line 66) is the Cauchy–Hadamard formula itself. Naming it would be the complete statement.

## C02 — The footnote of Theorem VI.1 does not omit `k ≥ 1`

In §2.1 (README line 173) the divisibility of `eₖ` by `α (α − 1) ⋯ (α − k)` is cited to Flajolet–Sedgewick's footnote 2, p. 381, "which omits `k ≥ 1`". The source writes its expansion as `1 + ∑_{k ≥ 1} eₖ/nᵏ` (FlajoletSedgewick2009 lines 19403–19407), so its `eₖ` exist only for `k ≥ 1` and the footnote needs no restriction. The restriction is this roadmap's own, because `standardScaleCoeff` is also defined at `k = 0`. Replace "which omits `k ≥ 1`" by, for instance, "where `eₖ` is defined for `k ≥ 1` only; here `e₀ = 1`".

## C03 — The path described in the proof route of §4.2 is not connected

For `A < −1` the route (README lines 420–421) integrates "along the segment from `0` to `|z|` and the arc of the circle `|w − 1| = |1 − z|`". That circle meets the real axis to the left of `1` at `1 − |1 − z|`, not at `|z|`: for `z = 0.9 + 0.3 i`, `|z| = 0.949` and `1 − |1 − z| = 0.684`; and for `|z| > 1` the segment `[0, |z|]` passes through the singular point `1`. The argument itself is sound with the correct endpoint (the segment contributes `∫₀^{1−|1−z|} (1 − x)^A dx = O(|1 − z|^(A+1))`, the arc has length at most `2π |1 − z|` and stays in `Δ(φ, R)` because `|arg(w − 1)| ≥ |arg(z − 1)|` along it). Write "from `0` to `1 − |1 − z|`".

## N01 — The last section comment of `Suggested.lean` heads no declaration

`/-! ## Supplier contracts -/` (line 412) is followed only by `#check` lines. A plain comment line, or moving the `#check`s under the layers that use them, would keep the `##` headers for the layers.

## N02 — Two phrases date the text to the present pin

"is formalized in Tau Ceti after the pin" (§2.1 proof route, line 183) and "can be restated through the predicate once the pin has it" (Conventions, line 96) describe the state of the library at the time of writing. A reader later cannot tell what "the pin" was. Naming the supplier section instead (AsymptoticExpansions §13.1 and its Conventions) says the same without a date.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `deltaDomain`, `deltaDomainAt`, `deltaDomain_basic` | `0`, `−1`, `1.01`, `1 + 0.01i`, `0.97 + 0.2i` at `φ = 3π/4`; `φ = −0.1`; `ζ = 0`; `R = 1, φ = π/2` | `arg(−0.03+0.2i) = 1.7197 < 2.3562`, `|z| = 0.99045`; `Δ(−0.1,2)` = disc minus `{1}`; `z/0 = 0`, `arg(−1) = π` | all Checks true; `0 ≤ φ ≤ π/2`, `R ≥ 1` each needed | none |
| 2.1 `gammaRatioLogCoeff`, `standardScaleCoeff` | `d₁`, `d₂` from Bernoulli polynomials; `e₂`, `e₃` at `α = 37/100, −5/3, 3, 7/2`; `α = 2` | `d₁ = α(α−1)/2`, `d₂ = −α(α−1)(2α−1)/12`; `e₂`, `e₃` equal printed closed forms exactly; `e(2) = (1,1,0,0,0)` | agree; DLMF `G₁(α,1)`, `G₂(α,1)` equal `e₁`, `e₂` | none |
| 2.1 `ringChoose_expansion` | `α = 1/2`, `n = 10`; `α = −2`; `N = 0` | exact `0.17619705`; partial sums `0.17841241, 0.17618226, 0.17619619, 0.17619707`; `α = −2`: both sides `0` for `n ≥ 3` | agree; equivalence to `0` holds at poles because coefficients vanish eventually | none |
| 2.1 `standardScaleCoeff_polynomial` | `k = 0, 1, 2, 3` | degrees `0, 2, 4, 6`; `e₁ = α(α−1)/2` divisible by `α(α−1)`; `e₀ = 1` not divisible | `k ≥ 1` needed and present | C02 (citation only) |
| 2.2 `logFactor_basic`, `standardCoeff_expansion` | `(α,β) = (0,1), (−1,1), (1,1), (0,2), (0,0), (1/2,−1)` | `1/(n+1)` vs `1/n`; `−1/(n(n+1))` vs `−1/n²`; `H_{n+1}` vs `log n + γ`; `2H_{n+1}/(n+2)` vs `(2 log n + 2γ)/n`; first correction `−1.96351 = ψ(1/2)` | agree within stated error; no extra sign in `(1/Γ)^(k)` | none |
| 2.3 `hasSum_one_sub_cpow_mul_log` | `α = 1/2`, `n = 5`; `α = 0`; `n = 0` | `0.24609375 × 3.5746032 = 0.8796875`; direct convolution `0.8796875`; `α = 0`: `1/n` vs `0` | agree; hypothesis needed | none |
| 3.1 `coeff_isBigO_of_isBigO`, `coeff_isLittleO_of_isLittleO` | lacunary series on `Δ(φ,1)`; `exp(−1/(1−z))` at `φ = π/2`; `φ < 0` | `2²⁰/400 = 2621.44`; `n aₙ = 0.4017, −0.3972, 0.6931, 3.2930` at `10, 10², 10³, 10⁴` | both controls separate; `φ < 0` only strengthens the hypothesis | none |
| 3.2 `coeff_isEquivalent_of_isEquivalent` | Catalan (`α = −1/2`); `α = −1` control; `C = 0` | `C₁₀ = 16796` vs `18707.90`, ratio `0.89780`; `n = 1000`: `0.998876`; control coefficients `∼ n^(−5/2)/Γ(−3/2) ≠ 0` | agree; `C = 0` forces `f = 0` by identity theorem | none |
| 3.3 `coeff_sub_isBigO_of_singularExpansions` | `(1−z)^(−1/2) + (1+z)^(−1/2)`; `r = 0` | `n = 1000`: `0.0356780` vs `0.0356825`; odd `n`: `0`; `r = 0`: entire `f`, bound holds | agree; source statement and little-o remark read at VI.5 | none |
| 3.4 `coeff_isBigO_of_norm_le_on_ball` | `α = 0` via lacunary series | `a_{2^k} = 1/k²` not `O(2^(−k))` | `α > 1` needed, as in Note VI.10 | none |
| 4.1 `deriv_isBigO_of_isBigO` | `g = (1−z)^(3/2)`; `φ < 0` | `g′ = −(3/2)(1−z)^(1/2)`, exponent `A − 1 = 1/2` | agree | none |
| 4.2 `integral_isBigO_of_isBigO` | `(1−z)^(−1/2)`, `(1−z)^(−2)`, `(1−z)^(−1)`; `φ = 0` slit disc; route endpoint at `z = 0.9+0.3i` | `2 − 2(1−z)^(1/2)`; `(1−z)^(−1) − 1`; `log` unbounded; `|z| = 0.949` vs `1 − |1−z| = 0.684` | statement true (also at `φ = 0`, by the arc path); route misnames endpoint | C03 |
| 5.1 `not_analyticAt_radius`, `norm_tsum_lt_of_aperiodic` | `1/(1−z)`, `1/(1+z)`, `e^z` at `ir`, `1/(1−z²)` at `−r`; one-point support; irrational angle | `|e^(ir)| = 1 < e^r`; `|f(−r)| = f(r)`; hypothesis at `d = 2` forces two indices | agree; aperiodicity form equals gcd of differences `= 1` | none |
| 5.2 `treeFunction_exists`, `_singularExpansion`, `_coeff_isEquivalent` | `(1+u)²`, `1+u+u²`, `e^u`, `1+u²`, `c = (0,1,0,…)`; `H″(τ)` | ratios `0.998876` (`n = 1000`), `2188` vs `2372.47`, `0.999531` (`n = 2000`), `275.573` vs `277.878`, periodic `1.999850`; `H″ = τφ″/φ²` gives `d₁ = √(2φ/φ″)` | agree; nonlinearity follows from `c₀ ≠ 0` and the characteristic equation | none |
| 6.1 `leftNhdsRadius`, `haymanA`, `haymanB`, `haymanA_strictMonoOn` | `ρ = ⊤, 1, 0`; `e^z`; `1/(1−z)` | `atTop`, `𝓝[<] 1`, `⊥`; `a = b = r`; `a = r/(1−r)`, `b = r/(1−r)²` | agree with (47)–(48) | none |
| 6.2–6.3 `IsHaymanAdmissible`, `boltzmann_gaussian`, `tendsto_haymanA`, `coeff_isEquivalent` | `e^z` at `n = 10`; Poisson at `r = 400`; `1/(1−z)`; `n = −1` | `2.7788e−7` vs `2.7557e−7`; max deviation `0.011646`; `e/√(2π) = 1.0844 ≠ 1`; `θ₀² b ≥ log b → ∞` | agree; capture argument valid for finite `ρ` | none |
| 6.4 `IsHaymanAdmissible.mul` | `e^z · e^z`; gap region with `b_H > b_G` | `a = b = 2r`, `ζ = n/2`, formula `(2e)ⁿ/(nⁿ√(2πn))`; `√y e^(−xy/2) ≤ e^(−x/2)` for `x, y ≥ 1` | route proves the statement under this definition | none |
| 6.5 `isHaymanAdmissible_exp_polynomial`, `coeff_exp_polynomial_isEquivalent` | `z + z²/2`; `z²`; `P = 1`; `θ₀ = r^(−5d/12)` | `I₁₀ = 9496` vs `9630.07`; ratio `0.999834` at `n = 1000`; `θ₀³r^d = r^(−d/4)`, `θ₀²r^d = r^(d/6)`; `d ∣ 0` excludes constants | agree; Bell ratios `0.995955`, `0.998754` | none |
| Scope: library claims | Darboux and pole asymptotics in Tau Ceti; Cauchy–Hadamard | pin has `circleLaurentCoeff` API only; `PowerSeries` radius limsup at `TauCeti/RingTheory/PowerSeries/Radius.lean:189`; Mathlib limsup at `RadiusLiminf.lean:66` | Darboux sentence not true at the pin | C01 |

- Source locators checked against the text: 34 in FlajoletSedgewick2009 (all those the README cites, including pages; printed page = extraction page − 16) and 3 in DLMF §5.11; 0 wrong.
- Library declarations opened at the pin: 12 (Mathlib `Binomial.lean:154`, `Gamma/Basic.lean:344`, `Gamma/Beta.lean:335` and `:543`, `Stirling.lean:218`, `RadiusLiminf.lean:66`; Tau Ceti `Laurent/Basic.lean:49`, `:100`, `:123`, `Contour/StarConvex.lean:137`, `PowerSeries/Radius.lean:189`); the 24 `#check` lines all elaborate.
- Cross-roadmap citations resolved on main: AsymptoticExpansions §13.1, §13.6, Layer 5 and Conventions; SpecialFunctionsGamma §8.1; ZerosOfLFunctions §1.2; PopulationDynamics. All present with the cited content.
- Dependency check output: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is last in the merge order; its roadmap suppliers are on main.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (25 `sorry`, 12 definitions without `sorry`, no `set_option`). Elaborated signatures of all 37 declarations compared with the README statements: same hypotheses and generality, no lost binder.
- One-tactic probe on a copy: none of the 25 theorems closes with `simp`, `rfl` or `exact?`.
- Numerical Checks: 31 printed values recomputed with exact rational and floating arithmetic; all agree to the digits printed.
- Ownership: searched roadmaps on main and all open heads for Pringsheim, Hayman, singularity analysis, Δ-domain, Daffodil, Moser–Wyman, tree functions, saddle points. No second owner. KestenAmenabilityAndSpectralRadius (open) proves Pringsheim's theorem inside a proof route without a named target.

Overlap check: read AsymptoticExpansions (main and both open revisions), SpecialFunctionsGamma, SpecialFunctionsStruve, TurningPointsAndUniformAiryExpansions, SpecialFunctionsBessel, PositivityOfDirichletSeriesWithKernels; nothing shared (Darboux's method and saddle points of integrals: AsymptoticExpansions; Hankel's integral: SpecialFunctionsGamma; both cited, not restated).

Source independence: 14 passages compared with 2 sources (FlajoletSedgewick2009, DLMF), none shared beyond five consecutive words; largest share FlajoletSedgewick2009, 56 of 85 locators; contents compared with FlajoletSedgewick2009: independent (Layer 1 ↔ part of VI.3, Layer 2 ↔ VI.2, Layer 3 ↔ VI.3–VI.5, Layer 4 ↔ VI.10, Layer 5 ↔ IV.3, IV.6, IV.7 and VI.7, Layer 6 ↔ VIII.5; not one to one and not in source order). Pemantle–Wilson–Melczer and Wong could not be read.

Research link: The headline targets are the transfer theorems of Flajolet and Odlyzko (1990) and Hayman's coefficient theorem (1956), as presented by Flajolet and Sedgewick (2009); the README names asymptotic enumeration of trees, random mappings and limit laws through generating functions as consumers. Rests on the README's references and FlajoletSedgewick2009 Chapters VI and VIII.

## Not verifiable

- Pemantle–Wilson–Melczer, *Analytic Combinatorics in Several Variables* (Lemma 3.10, Proposition 3.14, §3.4, Theorem 3.15, Example 3.16, Proposition 6.38): no legal copy reachable (an author's university page refused the request; the project site is not classed as an author's page). Every statement it is cited for is also cited to, and was verified in, Flajolet–Sedgewick.
- Wong, *Asymptotic Approximations of Integrals*, Chapter II §7 (pp. 122–127): paywalled, no legal copy. The statements of §§6.1–6.3 were verified in Flajolet–Sedgewick; the capture argument attributed to Wong, p. 125, was checked as mathematics, not against the page.
- Hayman (1956): not read; the README cites it by title only and says so.
- DLMF page numbers (p. 141 of the print edition): the online text was read; equation numbers verified, the printed page not.

## Source issues

- **Misprint** in FlajoletSedgewick2009 at Theorem VI.4, proof, p. 393: the source says the normalized function is `g(z) = f(z/ζ)`; it should be `g(z) = f(ζ z)`, which is singular at `1`; affects nothing.
- **Error** in FlajoletSedgewick2009 at Theorem VIII.5 (ii), p. 568: the source says `G P` is admissible for admissible `G` and any real polynomial `P` with positive leading coefficient; it should require positivity near `ρ`, since `e^(z/(1−z)) (z − 2)` is negative on `(0, 1)`; affects nothing.

## For the human reviewers

- **Licence.** The README's *Prior formalization* section links the author's own repository lean-CKMA (stated Apache 2.0, commit f2c08ab) and says it has no Lean formalization of these results; the repository was not opened in this review.
- **Not tested.** Pemantle–Wilson–Melczer (10 of 85 locators) and Wong (9 of 85) could not be read; wording and locators were not compared with them. The source with the largest share, Flajolet–Sedgewick, was read from an author's page.

# Review of RieszDistributionsAndFractionalIntegralsOnMatrixCones (pull request #5620 at 3fdc0a0)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed (the symbol and Bernstein identities at `m = 2, 3` in both fields, the Riesz, Riemann–Liouville and Kober constants, the Gram-measure transform, the moments and Gindikin's set, each also at `m = 0` and `m = 1`), and the two Gindikin papers were read at their locators; `Suggested.lean` elaborates with its 24 `sorry` and none of them closes with one tactic. There are three small corrections (a section number in StandardDistributions, pointers to script files that are not in the folder, two Checks of 4.1 that fail at `m = 0`) and one format note, none blocking. For a human: Faraut–Korányi, the source cited most, could not be read, so its locators and the comparison with its table of contents were not tested.

## C01 — The determinant moments of the real Wishart law are StandardDistributions §6.5, not §6.4, and §6.4 does not state the rank equality or the support of the Gram law

A reader who follows the citation to §6.4 finds the mean of the Wishart law but not the determinant moment. In StandardDistributions on main, §6.4 (Wishart laws) states the mean `n S`; the formula `E[(det W)^q] = 2^(p q) (det S)^q Γ_p(n/2 + q)/Γ_p(n/2)` is in §6.5 (Bartlett decomposition), with `TauCeti.Probability.integral_rpow_det_nonsingularWishartMeasure`. The citation "§6.4" for "the mean and determinant moments" occurs in the Check of 5.2 (line 554), in *Not owned here* (lines 597–598) and in the supplier contracts (lines 674–675), and in the pull request description ("StandardDistributions §6.4 (… the mean and determinant moments of the real Wishart law …)"). Writing "§§6.4–6.5" (mean in §6.4, determinant moments in §6.5) in those four places makes them right.

In the same entries, the remark of 5.1 (lines 488–490) and *Not owned here* (lines 595–596) give "the real Gaussian Gram law, its rank and its support" to §6.4. §6.4 states only that the Gram law has rank at most `min ν (rank S)` almost surely; the equality and the support are the two Tau Ceti declarations the remark already names (`TauCeti.Probability.ae_rank_eq_wishartGramMeasure`, `TauCeti.Probability.support_wishartGramMeasure_of_posDef`, both at the pin). "the Gaussian Gram law of StandardDistributions §6.4, whose exact rank and support are Tau Ceti's …" would say what is where.

## C02 — Four Checks point to script files that are not in the folder

The Checks of 1.1 (line 141), 2.1 (line 221), 4.2 (line 452) and 5.1 (line 500) give `notes/checks_cayley.py`, `notes/checks_integrals.py`, `notes/checks_rlop.py` and `notes/checks_gram.py` as the origin of their values. The folder holds `README.md`, `Suggested.lean` and `metadata.toml` only, so a reader cannot open them. The values themselves are right (recomputed here: `−2.886227629`, `1.71301219`, `0.1484955`, `3.126001527`). Dropping the four file names, or saying how each value was computed in words (as line 141 already does with "symbolic differentiation"), removes the dangling pointers.

## C03 — Two Checks of 4.1 fail at `m = 0`, which the roadmap otherwise treats as in scope

The Check "`X = X₀`: `I^a f(X₀) = 0`" (line 413) and the negative control "`∫_Ω R_a(Y) dY` diverges for every `a` with `Re a > r`" (lines 414–415) are stated for all `m`, and the theorems of Layer 4 carry no `m ≥ 1` hypothesis. At `m = 0` the carrier is a point, the open cone is that point, the density is `1` and `I^a f = f` (the README says so in the Checks of 3.2), so `I^a f(X₀) = f(X₀)` can be any number and `∫_Ω R_a = 1`. For `m ≥ 1` both Checks are true: `Y = 0` is then not in the open cone, and `f(X₀) = 0` by continuity. Adding "for `m ≥ 1`" to the two bullets is enough; the stated results are not affected.

## N01 — The routes of 1.2 and 2.2 use the congruence of the companion's §2.2 without listing it

"`Damped (rieszDensity a) S` holds by §3.1 of that roadmap" (line 245), and the same step for `Δ^(a − h)` in 1.2: §3.1 gives absolute convergence at `S = I` only; a general `S` in the cone needs the substitution of §2.2 (or the real-point statement of §4.3 with its integrability). Add §2.2 to the two `*Needs:*` lines, or cite §4.3 for the step.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 symbol `cayley_exp_pairing` | `m = 0`; `m = 2` ℝ and ℂ; `m = 3` ℂ at the README's `Y, X` | `m=0`: `f = f`. ℝ: `−1.01 e^1.05 = −2.88623`. ℂ: `−1.17 e^1.13 = −3.62192`. `m=3`: `2.5952394` | holds | none |
| 1.1 directions `symDir`, `skewDir`, `partialD` | `⟨Y, symDir i j⟩`, `⟨Y, skewDir i j⟩`; wrong direction `E_ij + E_ji` | `Re Y_ij`, `Im Y_ij`, so `partialD` multiplies by `Y_ij`; wrong direction gives `y₁₁y₂₂ − 4y₁₂²` and `s((s+2)x₁₁x₂₂ + (1−4s)x₁₂²)Δ^(s−2)` | Check true | none |
| 1.2 Bernstein `cayley_detPow` | `m = 0, 1`; `m = 2` ℝ symbolic; `m = 3` ℝ, ℂ at `s = 0.7 + 0.3i` | `m=2` ℝ: `(3s/2 + s(s−1))Δ^(s−1) = s(s+½)Δ^(s−1)`. `m=3`: `0.2757007+0.9769804i` and `0.9183845+2.0573256i`, both sides | holds | none |
| 1.2 `cayley_laplace` | sign; `m = 0`; domination | `partialD` of `e^(−⟨S,X⟩)` in `S` is `−X_ij`; `det(−X) = (−1)^m Δ(X)`; `Δ(X) ≤ (tr X/m)^m` gives the `Damped` conjunct | holds | none |
| 1.2 remark, Capelli route | IntegralWeylModules §3.1 at `K = 2` and general | shifts `K−1−k` give `s(s+1)⋯(s+m−1)`; `K=2`, `s=1`: `2`, equal to the README's `Δ(∂)Δ = 2` over ℂ | consistent | none |
| 2.1 `coneConv_rieszDensity` | `X` off the cone; `m = 0`; `m = 1` at `(1.4, 0.7, 1.7)` | interval empty, both sides `0`; `m=0`: `1 = 1`; `m=1`: `1.7^1.1/Γ(2.1) = 1.71301` | holds | none |
| 2.1 normalisation | Faraut–Korányi gamma against `dX`, `m = 2` ℝ | ratio `2^((n−m)/2) = √2`, transform `1/√2` | Check true | none |
| 2.2 `rlInt_add`, `laplace_rlInt`, `I^a 1` | `m = 2` ℝ, `a = 2.6`; `a = r = ½` | `Γ₂(3/2)/Γ₂(4.1) = 0.0349974`; scalar formula `0.26903`; at `a = ½`, `Γ₂(½)` has the pole `Γ(0)` | holds | N01 |
| 2.2 Check against `TauCeti.fractionalIntegral` | definition at the pin; `x ≤ 0` | `Γ(μ)⁻¹ ∫₀^x (x−t)^(μ−1) g`; for `x < 0` and `g = 0` on `(−∞, 0)` both are `0` | agrees | none |
| 2.3 `koberLeft_detPow`, `koberRight_detPow` | exponent bookkeeping; `m = 1`; `m = 2` ℝ, ℂ | `K⁺`: `0.49277`, `0.0041463`, `3.92362e−4`. `K⁻`: `1.01848`, `0.00100277`, `4.34954e−5`. Wrong `v = u+s`: `1.2593`, `0.1566`, `3.082e−4` | holds | none |
| 3.1 `cayleyDist_ofFun` | `m = 0`; `m = 1` on `1_(x>0)`; Mathlib's sign | identity; `−∫₀^∞ φ′ = φ(0)`; `lineDerivCLM v T f = −T(∂_v f)` at the pin | holds | none |
| 3.2 `rieszShift`, `rieszDist_eq_pow` | `(m, 𝕜, a)`: `(1, ℝ, 0)`, `(2, ℝ, 0/1/2)`; `k` below the shift; `m = 0` | shifts `1`, `2/1/0`; `k = shift − 1` admissible iff `Re(a+k) > r`, then `Re(a+k+1) > r+1`; Bernstein factor `∏(b−1−θ(j−1)) = Γ_m(b)/Γ_m(b−1)` | holds | none |
| 3.2 `rieszDist_zero`, shift, Fourier–Laplace formula | `m = 0, 1`; measures on each side | `m=1`: `(d/dx)1_(x>0) = δ`, `R_(−1)(φ) = −φ′(0)`, `R_(1.3)(0.8) = 1.04209`; inversion in `volume`, transform in `coordVolume`, consistent | holds | none |
| 4.1 `rlOp_eq_iterate`, Checks | `m = 0`; `X = X₀`; `f = 1` | `m=0`: `I^a f = f`, so the two Checks fail there; `m ≥ 1`: `0` and divergence | theorem holds | C03 |
| 4.2 `rlOp_zero`, `rlOp_add`, `cayley_rlOp` | `m = 1`, `f = e^(−1/x)`; support of `I^b f`; wrong direction | `∫₀¹ e^(−1/t) dt = e⁻¹ − E₁(1) = 0.148496`; `Ω̄ + Ω ⊂ Ω`; `(d/dx)I¹f = f ≠ I²f` | holds | none |
| 5.1 `rieszDist_theta_mul`, rank, support | `j = 0`; `m = 0`; `m = 2`, `j = 1`, ℝ and ℂ; `j ≥ m` | `δ`; `δ`; `π/√1.01 = 3.12600`, `π²/0.97 = 10.1749`; polar constant `π^(θlm)/Γ_m(lθ)` cancels to `R_(θl)` | holds | none |
| 5.2 moments | `m = 0`; ℝ `m=3`, `a=2`; ℂ `m=3`, `a=4`; gap `a = 0.7`, `1.4`; Wishart `n=4` | `1`; `(2, 3, 3)`; `(4, 12, 24)`; `−0.042`, `−0.336`; mean `2`, determinant `3` | holds | C01 |
| 5.2 `lintegral_exp_pairing_of_rieszDist_eq` | Gram measure `j < m`; `m = 0` | `Δ(S)^(−θj)` on both sides; `1 = 1` | holds | none |
| 5.2 Gindikin `rieszDist_eq_measure_iff` | `m = 0` without `NeZero`; `a = θ(m−1)`; gaps `(θ(j−1), θj)`; `a < 0` | `m=0`: left true, right false for `a ≤ −θ`; endpoint is discrete; `k = j+1` moment negative; `k = 1` moment is `a < 0` | holds | none |
| copied definitions | 21 definitions against the companion's Lean file at its head | all 21 identical | as stated | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions* | yes (open head) | yes | definitions identical |
| 1.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 | yes | yes | recurrence, `a` off `θ(j−1)` |
| 1.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3 | yes | yes | `Re a > θ(m−1)`, `S > 0`; see N01 |
| 1.2 (remark) | IntegralWeylModulesOfGeneralLinearGroups §3.1 | yes (main) | yes | Capelli identity over a commutative ring |
| 2.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 | yes | yes | congruence |
| 2.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2 | yes | yes | scaled vector beta, constant exponents |
| 2.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3 | yes | yes | transform on the tube |
| 2.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 | yes | at `S = I` only | N01 |
| 2.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.4 | yes | yes | convolution theorem with `Damped` |
| 2.2 (Check) | FractionalCalculusAndMittagLeffler §1.1 | yes (open head) | yes | not consumed; named in the description |
| 2.3 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 | yes | yes | Jacobian `Δ(X)^h` |
| 2.3 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2 | yes | yes | |
| 2.3 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.3 | yes | yes | `Re a, Re b > θ(m−1)` |
| 5.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.5 | yes | yes | `l ≥ m` |
| 5.1 (remark) | StandardDistributions §6.4 | yes (main) | Gram law and rank bound only | C01 |
| 5.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 | yes | yes | vector gamma integral |
| 5.2 (Check) | StandardDistributions §6.4 | yes (main) | mean yes; determinant moment is §6.5 | C01 |
| Beyond this roadmap | JackIntegralTransforms §1.2a | yes (main) | yes | not consumed |

- Source locators checked against the text: 8 (Gindikin 1964: Definition 3.1, Theorem 3.1, Proposition 3.1, (3.23), (3.24), Proposition 3.3, at Gindikin64 lines 1362, 1368, 1467, 1537–1538, 1580–1585; Gindikin 1975: Theorem 1 and the example, Gindikin75 lines 41–45, journal pages 50–52 from the Math-Net record).
- Library declarations opened at the pin: 14 (`Distribution.ofFun`, `ofFun_apply`, `ofFun_eq_zero`, `lineDerivCLM`, `lineDerivCLM_apply`, `mapCLM`, `delta`, `dsupport_delta`, `dsupport_lineDerivOp_subset` in `Mathlib/Analysis/Distribution/`; `MeasureTheory.Measure.ae_rank_eq_min`, `support_map_eq_closure_range`, `TauCeti.fractionalIntegral`, `TauCeti.weylFractionalIntegral`, the Wishart Gram rank and support theorems in `TauCeti/`).
- Cross-roadmap citations resolved: 18 (table above); none missing.
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. The one supplier not on main is the new roadmap GammaBetaAndLaplaceIntegralsOnMatrixCones, which the description declares.
- Elaboration: `Suggested.lean` elaborates, 24 `sorry` warnings, no error. One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) on a copy of the file: none of the 24 closes. Elaborated types compared with the README statements for all 61 declarations; the four definitions reported as having lost `[MeasurableSpace 𝕜] [BorelSpace 𝕜]` do not use them (`rieszDensity`, `rieszShift`, `IsConeSupported`, `gramH`).
- Headlines: the Bernstein identity, the convolution law, the semigroup law and multiplier, the Kober integrals on powers, the continuation with shift, `R_0 = δ` and support, the group law, the Gram measures and Gindikin's theorem are all stated in Lean; the prose targets (leading-block operators, Fourier–Laplace formula, corollaries) are route steps and one-line consequences.
- Downstream use: Gindikin's theorem (`rieszDist_eq_measure_iff`), 5 clauses: `R_a` → 3.2 `rieszDist`; "represented by a locally finite measure" → Mathlib `IsLocallyFiniteMeasure`, test functions `𝓓(⊤, ℝ)`; `m ≥ 1` → `[NeZero m]`; discrete points → 5.1; half-line → 2.1 with 3.2.
- Downstream use: the group law (`rlOp_add`), 4 clauses: the class → `IsConeSupported` (4.1); `I^a` → `rlOp` (4.1); stability of the class → first conjunct; all complex `a, b` → 3.2 holomorphy and 2.1.

Overlap check: read GammaBetaAndLaplaceIntegralsOnMatrixCones, ZonalPolynomialsOfMatrixArgument, HypergeometricFunctionsOfMatrixArgument, FractionalCalculusAndMittagLeffler, EuclideanJordanAlgebras; nothing shared (the first hands Riesz distributions, the determinant operator and the Riemann–Liouville and Kober integrals to this roadmap by name; the scalar case `m = 1` stays with FractionalCalculusAndMittagLeffler and Tau Ceti, and is used here only in Checks).

Source independence: 7 passages compared with 2 sources (Gindikin 1964 and 1975, both in Russian), none shared; largest share Faraut–Korányi, about 22 of 39 locators; contents compared with Faraut–Korányi: not possible, its text and table of contents could not be read. Layers 2 and 4 rest on other sources (Herz, Mathai, Gindikin 1964 §3), and the necessity proof of 5.2 is the roadmap's own route through moments.

Research link: The Riesz distributions and their positivity set (the Wallach set) are Faraut–Korányi 1994, Chapter VII, and Gindikin 1964 and 1975; README sources, with Gindikin read here. The README names Rösler 2020 (Riesz distributions in the Dunkl setting) as the continuing line and singular Wishart laws as a use.

## Not verifiable

- Faraut–Korányi 1994 (all locators in 1.1, 1.2, 2.1, 2.2, 3.2, 4.1, 4.2, 5.1, 5.2): no legal copy; the publisher's page refuses the request.
- Herz 1955, p. 487 (2.2, 4.2): JSTOR only.
- Mathai–Provost–Haubold 2022 (2.2, 2.3) and Mathai–Haubold 2008 (2.3): the publisher's DOI is treated as paywalled.
- Mathai 2014 (2.3): paywalled publisher.
- Mathai 2024 (2.3): the journal's host is in no licence class of the sources service.
- Gindikin 1964, the page numbers of the English translation (31, 33, 35, 36–37): the items were verified in the Russian original, where they stand on printed pages 34, 36, 38 and 40; the translation was not read.

## Source issues

- none

## For the human reviewers

- **Not tested.** Faraut–Korányi 1994 carries about 22 of the README's 39 source locators; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
- **Licence.** The README's *Prior formalization* names lean-SFMAT and lean-DLMF (Apache 2.0, the pull request author's repositories) as stating some of these theorems; their declarations were not compared with `Suggested.lean`.
- **Licence.** Mathai 2024 is on the journal host rsmams.org, which the sources service could not classify.

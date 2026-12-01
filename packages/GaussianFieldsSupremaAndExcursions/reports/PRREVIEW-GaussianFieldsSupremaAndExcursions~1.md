# Review of GaussianFieldsSupremaAndExcursions (pull request #3385 at d7045e7)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. The statement on covering numbers and the entropy integral (1.2, `canonicalCoveringNumber_properties`) is false as written, because it is stated for an arbitrary field while its third conclusion needs the triangle inequality, which holds only for second-order fields; and a Check of 2.2 miscomputes the canonical distance of a deterministic field and concludes, wrongly, that centring is needed there. There are also two small corrections and two format notes, none blocking. None of the three cited books could be read legally, so no source locator was verified against the text; that, and the reuse of the author's own lean-MSSS definitions, are left to the human reviewers.

## R01 (P1) — The covering-number statement of 1.2 is false for a field that is not second-order

An implementer cannot prove `canonicalCoveringNumber_properties`: it takes an arbitrary `f : T → Ω → ℝ` and an arbitrary measure, and its third conclusion (a finite entropy integral up to `diam T / 2` forces a finite diameter) fails. The route in the README ("if `diam T = ∞` then `N(ε) ≥ 2` for every `ε`", lines 148–149) uses the triangle inequality, which 1.1 proves only for second-order fields; `canonicalDist` is the square root of a Bochner integral, which is `0` when the integrand is not integrable, so without square integrability `d` need not be a pseudometric.

A counterexample: `Ω = (0, 1)` with Lebesgue measure, `T = Option ℝ`, `f none ω = ω^{−1/2}` (not square integrable) and `f (some x) ω = x`. Then `(f none − f (some x))²` is not integrable, so `d(none, some x) = 0` for every `x`, while `d(some x, some y) = |x − y|`. The single centre `none` covers `T` at every radius `ε ≥ 0`, so `N(ε) = 1`, `sqrtEntropy = 0` and the entropy integral is `0 < ⊤`; but `canonicalDiam = ⊤`. The other three conclusions (antitone, `N = 1` beyond the diameter, no growth beyond the diameter) do hold for every `f`.

The smallest change: add the hypothesis `IsSecondOrderField f P` to the theorem in `Suggested.lean` (line 174), or to its third conjunct only, and say "for a second-order field" in the bullet of 1.2 (line 144). The next bullet of 1.2, which identifies `canonicalCoveringNumber` with Mathlib's `Metric.coveringNumber` "for the pseudometric `d`" (line 150), needs the same words. The example above would serve as a negative-control Check.

## R02 (P2) — The third Check of 2.2 is false: `f t = t` on `ℕ` has `d(s, t) = |s − t|`, not `0`, and centring is not needed in 2.2

The Check (lines 220–221) reads "the deterministic field `f t = t` on `ℕ` has `d = 0` and entropy integral `0`", and concludes that centring is needed. By the definition of 1.1, `d(s, t) = (E(s − t)²)^{1/2} = |s − t|`, as the negative control of 1.1 itself says of the same field on `ℝ` (line 134). So on `ℕ` a closed ball of radius `ε < 1` is a single point, `N(ε) = ⊤` for `ε < 1`, and the entropy integral is `⊤`: the hypothesis of 2.2 fails and the example shows nothing about centring.

The conclusion it was meant to support is also untrue. Write `f = m + g` with `m` the mean and `g` centred Gaussian. Then `d_f² = d_g² + (m s − m t)²`, so `d_g ≤ d_f` and `|m s − m t| ≤ d_f(s, t)`. A finite entropy integral for `d_f` gives one for `d_g` and a finite `d_f`-diameter; 2.2 for `g` gives a bounded modification that is uniformly continuous for `d_g`, hence for `d_f`, and `m` is bounded and `d_f`-Lipschitz. So 2.2 holds without centring, and the hypothesis `hc` of `exists_continuous_modification_of_entropyIntegral` is not needed for its truth (the route uses it only through 2.1).

The smallest change: delete the bullet, or replace it by the true statement that for `f t = t` on `ℕ` the entropy integral is infinite and the theorem does not apply. Whether to keep `hc` in the statement is the author's choice; the Check should not say it is needed.

## C01 — The Summary states Fernique's theorem without mean-square continuity, which 4.3 assumes and which cannot be dropped

The fourth bullet of the Summary (lines 14–15) says that a stationary Gaussian field on a compact abelian group "is continuous exactly when it is bounded and exactly when its entropy integral is finite". Target 4.3 and `fernique_stationary_tfae` assume mean-square continuity as well. Without it the equivalence fails: for a discontinuous character `χ : G → {±1}` and a standard normal `ξ`, the field `f t = ξ χ(t)` is centred, stationary and bounded with `N(ε) ≤ 2`, and has no continuous modification (along `t_n → 0` with `χ(t_n) = −1` a continuous modification would give `ξ = −ξ`). Adding "mean-square continuous" to the bullet makes it agree with 4.3.

## C02 — 6.4 cites SecondOrderRandomFields §2.3 for a bound on `ℝⁿ`, and §2.3 is stated for processes on `ℝ`

In the route of the interior term (lines 718–719), `E(f s − f t)² = 2(C(0) − C(s − t)) = O(‖s − t‖²)` is attributed to SecondOrderRandomFields §2.3. The identity is that roadmap's §1.5; §2.3 treats mean-square differentiability and second spectral moments of a process on `ℝ` only, as the supplier contract here also says ("for a process on `ℝ`"). The bound on `ℝⁿ` is one line from what is at hand: `1 − cos x ≤ x²/2` in the spectral form of 2.3 gives `E(f s − f t)² ≤ ‖s − t‖² ∫ ‖ω‖² dF`, or apply §2.3 along the line through `s` and `t` and bound the directional variance by the largest eigenvalue of `Λ`. Cite §1.5 for the identity and say where the `O(‖s − t‖²)` comes from.

## N01 — A section comment of `Suggested.lean` has no declaration under it

The comment "Supplied by Mathlib and Tau Ceti (consumed, not targets)" (line 99) heads 28 `#check` lines and no declaration. Several of them (`Real.log`, `Real.rpow`, `Set.encard`, `Finset.sup'`) pin nothing a reader could doubt. Would drop the heading, or keep the `#check`s of the lemmas the routes consume under the layer that uses them.

## N02 — Kac's formula in 5.3 writes `δ_ε(F t − u)` with `δ_ε` the indicator of `B(u, ε)`

Line 495–496: with the argument `F t − u` the ball is `B(0, ε)`, as the docstring of `integral_bump_eq_ncard_levelSet` has it.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `canonicalDist_properties` | two independent N(0,1); `f t = t`; Brownian motion | `d = √2`; `d = |s−t|`, covariances 0; `d = |s−t|^{1/2}` | sound; Checks true |
| 1.2 `canonicalCoveringNumber_properties` | two-point; `ℕ`-indexed iid; `T = ∅`; non-`L²` field on `Option ℝ` | `N = 2, 1`; `N = ⊤`; `N = 0`; entropy integral 0 with `diam = ⊤` | third conjunct false: R01 |
| 1.2 entropy integrals | two-point; Brownian motion (numerical, 2·10⁶ nodes) | `(√2/2)(ln 2)^{1/2} = 0.58871`; `0.79398` | Checks true |
| 2.1 `dudley_entropy_bound` | two-point; Brownian motion; `f ≡ 1`; one point | `K ≥ 0.56419/0.58871 = 0.9584`; `K ≥ 0.79788/0.79398 = 1.0049`; `1 > 0`; `0 ≤ 0` | sound; route gives `2K₀∫_0^{diam/2}` |
| 2.2 continuity from entropy | iid on `ℕ`; `f t = t` on `ℕ`; `f = m + g` | integral `⊤`; `d = |s−t|`, `N(ε) = ⊤` for `ε < 1`; holds uncentred | theorem sound; Check false: R02 |
| 2.3 Hölder, log, spectral | `α > 1`; `s = t`; `ε = 3`, `x = 0.1`; OU | `d ≡ 0` by subdivision; `0 ≤ 0`; `0.0049958 > 0.002`; moments finite iff `ε < 1` | sound |
| 3.1 `borell_tis_finite` | two iid at `u = 0.5, 1, 2`; `S = 0`; 100 iid uncentred | `0.2666, 0.1143, 0.0103` vs `0.8825, 0.6065, 0.1353`; `0 ≤ 1`; `1 − 3.1·10⁻⁸` | sound |
| 3.2 `borell_tis` | two iid; one variable; `σ_T = 0`; unbounded family | median `0.54495`, tails `0.1186, 0.0109` vs `0.1587, 0.0228`; equality at `m = 0`; `0 ≤ 0`; `⨆ = 0` | sound |
| 4.1 Sudakov, covering form | `T = ∅`; `N = 1`; `N = ⊤` | `0 ≤ 0`; `0 ≤ sup`; right side `⊤` via `n → ∞` separated points | sound |
| 4.2 growth lemma | `M = 1`; `M ≥ 2` constants; all `H_i = {s}` | equality; `√(2 ln 2M) ≤ 2√(ln M)` iff `M ≥ 2`, `c = c₀/2`, `C = 4/c₀`; radius condition violated | sound |
| 4.3 Fernique | finite group; `∑ k⁻¹` series; bump field; `ξχ(t)` | all hold; `C(0) − C(h) = π²h(1−h)`; `limsup = √2 ≠ 0`; bounded, `N ≤ 2`, not continuous | sound with mean-square continuity; Summary: C01 |
| 5.1 upcrossings, Bulinskaya | linear, cubic, tangent `g`; `ξ + t`; `ξt²`; `a > b` | 1, 1, 0 upcrossings; empty event; probability 1 with law `δ_0`; empty | sound |
| 5.2 `rice_formula` | random cosine at `u = −1, 0.5, 1.5`; `λ₂ = 0`; `T ≤ 0` | `e^{−u²/2} = 0.6065, 0.8825, 0.3247`; both sides 0; both sides 0 | sound |
| 5.3 Kac, upper bound, metatheorem | `t² − 1` on `[−2,2]`, `[−1,2]`; `t + ξ`; `n = 0` | 2; 3/2; `∫q = 1/2 = P`; `1_B(g)` both sides | sound |
| 5.4 Gaussian Kac–Rice | `n = 1` level and upcrossing forms; `n = 0`; `∂B` null | `Tλ₂^{1/2}e^{−u²/2}/π` and half of it; `P((Y,g) ∈ B)` both sides | consistent with 5.2; source unread |
| 6.1 expected determinant | `n = 0, 1, 2`; `x = 1.3`, `n = 1, 2, 3` | `1`; `−x`; `x² − 1`; `−1.300, 0.690, 1.703` | sound |
| 6.2 components | `u = 0, 1`, `L = 10`; `L = 0`; `g = t` | `2.0915, 1.1240`; `1_{g0>u}`; 1 component | sound |
| 6.3 Morse count | `n = 1` increasing, max, min; `n = 0`; `ρ₁(0)`, `ρ₂(1)` | `1, 1, 1+1−1`; `1_{g ≥ u}`; `0.15915, 0.03851` | sound; sign `(−1)^{|S|−k}` checked on three cases |
| 6.4 mean Morse count | cube `n = 2`, `L = 5`, `u = −1, 0, 1, 2`; anisotropic `a = 1/2`; `n = 1`; `n = 0`; box `1,2,3` | `0.8439, 2.0915, 2.0868, 0.6678`; `0.9729, 2.0915, 1.9578, 0.6102`; equals 6.2; `Ψ`; `1, 6, 11, 6` | sound; C02 on a citation |

- Source locators checked against the text: 0 of the 15 sampled targets (no text readable; see Not verifiable).
- Library declarations opened at the pins: `ProbabilityTheory.IsGaussianProcess` (Mathlib `Probability/Distributions/Gaussian/IsGaussianProcess/Def.lean:30`), `multivariateGaussian` (`Probability/Distributions/Gaussian/Multivariate.lean:166`), `Metric.coveringNumber`, `packingNumber`, `externalCoveringNumber` (`Topology/MetricSpace/CoveringNumbers.lean:68–80`, with lines 327 and 351), `IsGaussian.exists_integrable_exp_sq` (`Probability/Distributions/Gaussian/Fernique.lean:163`), and Tau Ceti's `LipschitzWith.lintegral_normDet_fderiv_mul_eq_lintegral_tsum` and `…_eq_lintegral_encard` (`MeasureTheory/Function/AreaFormula/Multiplicity.lean:203, 227`).
- Cross-roadmap citations resolved: 8 suppliers, 18 sections. On main: MathematicalStatisticsAsymptotic §§2.3, 3.3; StochasticCalculus §1.1; RandomMatrices §2.2; StandardDistributions §5.3; GaussianIsoperimetryAndClusters §§8.1, 8.4, 8.5; GaussianComparisonInequalities §4.1; SecondOrderRandomFields §§1.1, 1.3, 1.5, 2.1, 2.3 (the same headings at the head of its open revision). At the head of its open pull request: IntegralGeometryOfConvexBodies, Conventions and §§1.1–1.4. The eight local copies of definitions agree with their owners' text.
- Duplication by object: the pinned Mathlib and Tau Ceti have no Dudley bound, Borell–TIS inequality, Sudakov minoration in covering form, Rice or Kac–Rice formula; the only hits for "upcrossings" are the martingale ones. No other roadmap, open or on main, states them.
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: exit 0, 28 `sorry` warnings and nothing else. `#check @name` for all 51 declarations: every binder is in the declaration's own signature; the types agree with the README except as in R01.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) on all 28 theorems: none closes.
- Pull-request text against the head: 28 `sorry`, the pins `1b1ccf4` and `2fd255d`, the supplier list and the dependency on the open IntegralGeometryOfConvexBodies roadmap all agree.

Overlap check: read GaussianComparisonInequalities, SecondOrderRandomFields, MathematicalStatisticsAsymptotic (main) and the open SecondOrderRandomFields revision; nothing shared. GaussianComparisonInequalities puts the covering-number form of Sudakov's minoration and infinite index sets outside its scope; SecondOrderRandomFields leaves sample paths, suprema and excursion sets out.

Source independence: 0 passages compared with 0 sources, since none of the three could be read; largest share Adler–Taylor 2007, 36 of 38 locators in the layers; contents not compared with Adler–Taylor (text and table of contents unread). By the README's own locators the layer order is not the chapter order: Layer 4 (§1.5) comes after Layer 3 (§2.1).

Research link: the headline targets are the entropy, Borell–TIS and Kac–Rice results of Adler and Taylor (2007), which that book uses for the mean Euler characteristic of excursion sets and the Gaussian kinematic formula (its Theorems 12.4.1 and 15.9.4–15.9.5, in the README's boundary list). Rests on the README; no source was read.

## Not verifiable

- Adler–Taylor, *Random Fields and Geometry* (2007): every locator of the sample (1.1, 1.2, 2.1, 2.2, 2.3, 3.1, 3.2, 4.3, 5.1, 5.2, 5.4, 6.3, 6.4). The publisher's pages are behind a paywall, the sources service found no open copy, and the operator holds none locally.
- Gaetan–Guyon, *Spatial Statistics and Modeling* (2010), §1.4, p. 16 (2.3): resolves only to a paywalled page.
- van Lieshout, *Theory of Spatial Statistics* (2019), p. 19 (2.3): no open copy found.
- 4.1 and 4.2 carry no source locator of their own (routes through supplier sections); their routes were checked by computation instead.

## Source issues

- none

## For the human reviewers

- **Not tested.** Adler–Taylor (2007) carries 36 of the 38 source locators in the layers, and neither its text nor its table of contents could be read; wording and arrangement were not compared with it.
- **Licence.** The README (Prior formalization, lines 964–971) says the definitions follow lean-MSSS, commit `6826ba2`, Apache-2.0, by the roadmap's author; that repository was not opened.

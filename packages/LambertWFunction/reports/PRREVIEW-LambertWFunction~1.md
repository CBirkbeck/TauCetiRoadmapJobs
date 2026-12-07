# Review of LambertWFunction (pull request #4657 at 318e611)

**Verdict:** accepted

**Summary.** Accepted: every statement of the README and of `Suggested.lean` was recomputed (definitions with their junk values, all fourteen theorems, every Check and example) and none is false, vacuous or unowned; the file elaborates with `sorry` as the only warning and no target closes in one tactic. There are two small corrections (a Mathlib continuity lemma whose hypothesis the route of 1.1 and 1.2 does not meet; a negative control in 4.1 that tests an intermediate bound and not the theorem) and one format note, none blocking. Two of the three sources (Corless et al., Hoorfar–Hassani) could not be read from a place the project accepts, so ten locators are unverified against the text; that, and the relation to an outside formalisation, are left to the human reviewers.

## C01 — The left-continuity lemma cited in 1.1 and 1.2 has a surjectivity hypothesis that the branches do not satisfy

An implementer who follows the route of 1.1 ("It maps `[−1/e, ∞)` onto `[−1, ∞)`, so the two one-sided continuity lemmas apply at each point", line 69) gets stuck on the left-hand one. At the pin, `StrictMonoOn.continuousWithinAt_left_of_surjOn` (`Mathlib/Topology/Order/MonotoneContinuity.lean`) asks for `SurjOn f s (Iio (f a))`: every value below `f a` must be attained on `s`. The image of `W₀` is `[−1, ∞)`, so at any `a > −1/e` the value `−2 < W₀(a)` is not attained, and no choice of `s` helps. The same holds for `−W₋₁` in 1.2, whose image is `[1, ∞)` (the value `0` is below every `−W₋₁(a)` and is not attained). The right-hand lemma is fine in both cases (the image does contain `Ioi (f a)`).

The smallest change: in the `*Needs:*` lines of 1.1 and 1.2, in the two routes and in the Mathlib contract, replace the left-hand lemma by `StrictMonoOn.continuousWithinAt_left_of_image_mem_nhdsWithin` from the same file (the image is a left neighbourhood of `f a`; here `[−1, ∞)` is a neighbourhood of `W₀(a) > −1`), or by `StrictMonoOn.continuousWithinAt_left_of_exists_between`.

## C02 — The negative control of 4.1 shows that a step of the route fails below `e`, not that the theorem does

The third Check of 4.1 (line 274) is labelled "Negative control for the hypothesis `x ≥ e`" and exhibits `L₁ − L₂ ≈ 1.00371 > W₀(2.5) ≈ 0.95859`. That inequality is step (c) of the route; it is not one of the three stated bounds, and a reader takes away that the stated lower bound fails at `2.5`. It does not: at `x = 2.5` the stated lower bound is `L₁ − L₂ + L₂/(2L₁) ≈ 0.95601 ≤ 0.95859`, and the half-power upper bound is `L₁ − L₂/2 ≈ 0.96000 ≥ 0.95859`; both hold. What fails is the third bound: `L₁ − L₂ + (e/(e − 1)) L₂/L₁ ≈ 0.85278 < 0.95859`.

The smallest change: keep the Check and add the value that separates the theorem itself, for instance "at `x = 2.5` the upper bound with `e/(e − 1)` is `≈ 0.85278 < W₀(2.5) ≈ 0.95859`, so the theorem needs `x ≥ e`; the other two stated bounds still hold there".

## N01 — Three dependency lines list more, or less, than the routes use

The `### Dependencies` of Layer 5 (line 472) names Layer 4, but no target of Layer 5 uses it (5.1 needs 1.1–1.3, 5.2 needs 1.1 and 1.3, 5.3 needs 1.1), so an implementer would wait for Layer 4 for nothing. The route of 5.3 takes `h = aʰ` from "5.2, fixed point" while its `*Needs:*` lists 1.1 only (the identity does follow from 1.1 alone; say so, or list 5.2). The `*Needs:*` of 4.4 lists 1.3 and `Real.add_one_le_exp`, which its route does not use.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Def. `lambertW` (1.1) | `x = −1` (off domain); `x = −1/e, 0, e` | set empty at `−1` (`h ≥ −1/e`), `sSup ∅ = 0`, proved as a Lean `example` in a probe copy; sup of `[−1, w₀]` gives `−1, 0, 1` | determined; wrong model "inf" excluded by `W₀(e) = 1` | none |
| Def. `lambertWNegOne` (1.2) | `x = 1` (set `(−∞, −1]`), `x = −1` (empty), `x = −2e⁻²` | `sInf` of unbounded-below and of empty set is `0`; bisection gives `−2.000000` at `−2e⁻²` | determined | none |
| 1.1 `lambertW_invOn` | `InvOn` unfolded both sides; `w = −1, 0, 1`; route's IVT bracket `b = |x|` | `h(|x|) ≥ |x| ≥ x`; `W₀(h(w)) = w` at the three points; `Ω = 0.5671432904` | true | C01 (route lemma) |
| 1.2 `lambertWNegOne_invOn` | bound `|h(w)| ≤ 2/|w|`; `b = 2/x`; limit at `0⁻` | `|b| ≥ 2/|x|` so `h(b) ≥ x`; `W₋₁(x) ≤ c` once `x ≥ h(c)`, `c ≤ −1` | true | C01 |
| 1.3 `mul_exp_eq_iff_lambertW` | `x < −1/e`; `x ≥ 0` with junk `W₋₁(x) = 0`; `x = −(log 2)/2` | both sides false; junk excluded by `x < 0`; solutions `−0.693147`, `−1.386294` | true, both directions | none |
| 2.1 derivative | `x = 0`, `x = e`; `x = −1/e` excluded | `1` and central difference `0.1839397206` vs `1/(2e) = 0.1839397206`; denominator `0` only at `W = −1` | true | none |
| 2.2 convexity | sign of `−(W + 2)/(1 + W)³` on the three ranges; second differences of `W₋₁` | `+811` at `−0.36`, `+16.2` at `−0.30`, `−23.9` at `−0.20`, `−472` at `−0.05`; `−2e⁻² = −0.27067 > −1/e` | true | none |
| 2.3 primitive | `F′ = (w² + w)eʷ`; `∫₀ᵉ W₀`, `∫_{−1/e}^0 W₀`, `∫_{−0.3}^{−0.05} W₋₁`, `∫_{−1/e}^{−0.05} W₋₁` | quadrature `1.7182818285`, `−0.1036383`, `−0.7167144520`, `−0.81753884` vs formula `1.7182818285`, `−0.1036383`, `−0.7167144520`, `−0.81753884` | true | none |
| 3.1 series | first five coefficients; `x = 0.3, −0.36, ±0.2`; ratio `t_{n+1}/tₙ`; (∗) at `n = 2` | `1, −1, 3/2, −8/3, 125/24`; sums `0.2367553108`, `−0.8060843160` equal `W₀`; `(1 + 1/n)ⁿ⁻¹ → e`; `2 = 1 + 1` | true; Lean index shift matches | none |
| 4.1 Hoorfar–Hassani | `x = e`, `100`, 4000 points in `[e, 5·10⁵·e]`; `x = 2.5`; `f′` recomputed | `1 = 1 = 1`; `3.24380 ≤ 3.38563 ≤ 3.60261, 3.84158`; no violation; at `2.5` only the third bound fails (`0.85278`) | true | C02 (Check) |
| 4.2 one-parameter bound | 5000 random `(x, y)`; `x = −1/e, y = 0.4`; `x = y = 100`; `y = x/e` | no violation; `−1 ≤ −0.95785`; `3.57463`; equality at `x = e^(e+1)` | true, including `x = −1/e` | none |
| 4.3 bounds for `x > 1` | `x = 1.0001, 1.5, 2.5, e, 100, 10⁶` | `0.95809 ≤ 0.95859 ≤ 0.95906`; `1 = 1 = 1` at `e`; `3.35045 ≤ 3.38563 ≤ 3.50686` | true | none |
| 4.4 Chatzigeorgiou | `u = 1/2`; 3000 values of `u` in `(10⁻⁴, 270)`; `k′(s)` recomputed | `−2.5 < −2.35768 < −2.33333`; no violation; `k′ = −s³(s + 9)/((s + 1)(s + 3)³)` | true; agrees with source Theorem 1 | none |
| 5.1 `a x + b log x = c` | 2000 random `(a, b, c)`, 373 with two solutions; `a = b = c = 1`; `a = −1, b = 1, c = −1` | every listed `x` positive with residual `< 10⁻⁸`; existence matches `z ≥ −1/e` in all cases; `x = 1` twice | true for every sign pattern | none |
| Def. `powerTower`, 5.2 | `a = 1, √2, e^(1/e), e^(−e), 0.5, 0.07, 1/16, 1.45` | `1`; `2.000000`; `2.71825…` rising to `e`; `0.3699/0.3659` around `1/e`; `0.6411857` = formula; `0.07`: `0.3719283` = formula; `1/16`: `0.5, 0.25`; `1.45`: `3.06` at step 30, rising | true; `ψ′ = 1/s − s/sinh² s` rechecked | none |
| 5.3 tower bounds | 401 values of `log a` in `[−e, 1/e]`; `a = 1, √2, e^(1/e), e^(−e)` | no violation; `1.87215 ≤ 2 ≤ 2.44883`; `λ = 1.176957`; right side `= e` at `e^(1/e)`; `0.3594 ≤ 0.3679 ≤ 0.3869` | true | none |

- Source locators checked against the text: 3 (Chatzigeorgiou2013 Lemma 1 at line 109, Lemma 2 at line 136, Theorem 1 at line 211); 10 locators into Corless et al. and Hoorfar–Hassani not checked (see Not verifiable).
- Library declarations opened at the pin: all 28 Mathlib names of the supplier contracts exist under the cited names and files (among them `IsOpen.is_const_of_deriv_eq_zero` in `Mathlib/Analysis/Calculus/MeanValue.lean`, `Monotone.tendsto_atTop_atTop` in `Mathlib/Order/Filter/AtTopBot/Tendsto.lean`, `hasDerivAt_tsum_of_isPreconnected` in `Mathlib/Analysis/Calculus/SmoothSeries.lean`); the hypothesis of `StrictMonoOn.continuousWithinAt_left_of_surjOn` does not fit (C01). No Lambert W function, tree function or power tower in pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 2. FormalLagrangeInversion 7.2 at the head of its open pull request (a new roadmap by another author): `treeFunction` and `treeFunction_eq : treeFunction A = X * (exp A).subst (treeFunction A)` over a commutative `ℚ`-algebra, as quoted. AnalyticCombinatoricsSingularityAnalysis 5.2 on main: tree functions for general kernels, with the Cayley case `aₙ = n^(n−1)/n!`.
- Dependency check output: `depcheck: 53 roadmaps, 233 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning; `#check` of the 17 declarations against the README done through the elaborated signatures, no section variables in the file, nothing lost. One-tactic probe (`simp`, `simp_all`, `norm_num`, `constructor <;> simp`): none of the 14 theorems closes.
- Headlines (README summary): Maclaurin series, Hoorfar–Hassani bounds, Chatzigeorgiou's bounds, power tower; all four stated in `Suggested.lean`, none through a stand-in; nothing declared not statable.
- Downstream use: Maclaurin series of `W₀`, 4 clauses: `W₀` → 1.1 `lambertW`; `|x| < 1/e` → Mathlib `Real.exp`; sum → Mathlib `HasSum`; divergence → Mathlib `Summable`. Downstream use: power tower, 4 clauses: tower → 5.2 `powerTower` on `Real.rpow`; range → Mathlib `Real.exp`; limit → 1.1 `lambertW`; divergence → Mathlib `atTop`. The README has no "Downstream consumers" section; it relates 3.1 to AnalyticCombinatoricsSingularityAnalysis 5.2.
- Pull request text: title and description agree with the head (new roadmap, 14 theorems and 3 definitions, one open supplier named); no change outside the folder.

Overlap check: read AnalyticCombinatoricsSingularityAnalysis (main), EulerAndNorlundPolynomials, GaussianTailsAndOrthantProbabilities, SelfGravitatingSphericalEquilibria (open); nothing shared. The analytic tree function for general kernels is owned by AnalyticCombinatoricsSingularityAnalysis 5.2 and the formal tree function by FormalLagrangeInversion 7.2; this roadmap cites both and restates neither. A search of all open roadmap heads and main for the Lambert W function and the power tower found no other owner.

Source independence: 3 passages compared with 1 source (Chatzigeorgiou2013: Lemma 1, the proof of Lemma 2, the proof of Theorem 1, against the route of 4.4), none shared; largest share CorlessEtAl1996, 6 of 12 locator lines; contents not compared: neither the text of CorlessEtAl1996 nor that of HoorfarHassani2007 could be read, so wording and arrangement were not checked against them.

Research link: The headline bounds are Hoorfar–Hassani (2008) and Chatzigeorgiou (2013, used there for outage analysis in cooperative communications); the series, calculus and power tower follow Corless–Gonnet–Hare–Jeffrey–Knuth (1996). For `φ = exp` the tree function of AnalyticCombinatoricsSingularityAnalysis 5.2 is `−W₀(−z)`. Rests on the README and on Chatzigeorgiou2013 as read.

## Not verifiable

- CorlessEtAl1996, locators §2, (2.4)–(2.5), (3.1)–(3.4), (3.13)–(3.14) (cited in 2.1, 2.2, 2.3, 3.1, 5.1, 5.2): the published article is behind a paywall and the technical-report copy the pull request names is on a host the sources service does not classify; recorded as cited by locator alone. The mathematics of those six targets was recomputed independently.
- HoorfarHassani2007, Theorems 2.1, 2.3, 2.6, 2.8, 3.1, Lemma 2.2, Corollaries 2.4, 2.7 in the RGMIA numbering (cited in 4.1, 4.2, 4.3, 5.3): the repository copy the pull request names is on an unclassified host and the journal's archive refused the request; a request for the text is filed. Whether the RGMIA numbers agree with the published article could not be checked. The four targets were recomputed independently.
- Stanley, *Enumerative Combinatorics* 2, Proposition 5.3.1, and DLMF §4.13: cited in the references only, through FormalLagrangeInversion 7.2 and as background; not opened.
- The outside formalisations credited in "Prior formalization": seven of the PaperLib names and the list of its Lambert files were confirmed at the cited commit; lean-DLMF and atlas-lean were not opened.

## Source issues

- **Gap** in Chatzigeorgiou2013 at Theorem 1, proof, p. 2: the source says the identity for `u` is obtained by splitting a logarithm of a negative number through a formal `ln(−1)` term; it should take logarithms of `(−W)e^W = e^(−u−1)`, both sides positive; affects nothing.

## For the human reviewers

- **Not tested.** CorlessEtAl1996 has the largest share of the locators (6 of 12 locator lines) and its text and table of contents could not be read: wording and arrangement were not compared with it. The same holds for HoorfarHassani2007.
- **Licence.** The pull request read Corless et al. from a University of Waterloo technical-report server and Hoorfar–Hassani from the Victoria University repository; neither host is in a licence class known to the sources service.
- **Licence.** `README.md` (Prior formalization, lines 499–545) says google-deepmind/formal-papers (Apache-2.0) already proves much of Layers 1–3; `lambertW` and `lambertWNegOne` are names that library also uses (`PaperLib/Analysis/SpecialFunctions/LambertW.lean`, `LambertWLower.lean`), with different definitions and bundled statements here.
- **Scope.** The four headline results have refereed sources (Corless et al. 1996, Hoorfar–Hassani 2008, Chatzigeorgiou 2013). The README names no downstream consumer in Tau Ceti; 5.2 (the power tower) is, by the pull request's account, stated in its source without proof.

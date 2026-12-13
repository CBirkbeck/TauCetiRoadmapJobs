# Review of FractionalCalculusAndMittagLeffler (pull request #3470 at 3127435)

**Verdict:** accepted

**Summary.** Accepted: no finding. The move of the Riemann–Liouville integral, the Laplace predicate, the transform of a derivative and the complex Gamma–Laplace integral from local copies and roadmap citations to the pinned Tau Ceti is sound: each cited declaration exists at the pin with the statement the README gives, all 29 Lean statements were rederived by hand against Tau Ceti's definitions, and every numerical Check that double precision can reach was recomputed and agrees. There are four small corrections and no format notes, none blocking. For the humans: none of the five book sources could be read, so no wording or locator was compared with them.

## C01 — The Dependencies line of Layer 6 names Layer 5, which no section of Layer 6 uses

An implementer reading "Layers 4 and 5" (the Dependencies paragraph of Layer 6, line 711) would hold complete monotonicity back until the Abel–Volterra and relaxation theorems are done. The three *Needs:* lines of Layer 6 cite only 4.1, 4.3 and 6.1 (lines 618, 639, 673), and the guide near the top says "Layer 6 proves complete monotonicity from Layer 4 and Tau Ceti's Bernstein–Widder theory". Writing "Layer 4 (and, through §4.3, §1.1)" would agree with both.

## C02 — The `C^n` hypothesis of `riemannLiouvilleDeriv_natCast` is not needed

The statement holds for every `f` continuous on `[0, ∞)`: `iteratedDeriv (n + 1) (I^1 f) = iteratedDeriv n (deriv (I^1 f))` by Mathlib's `iteratedDeriv_succ'`, and `deriv (I^1 f) = f` on a neighbourhood of each `x > 0`, so the two sides are the iterated derivative of the same germ. Instance: `n = 1`, `f(t) = |t − 1|`, `x = 1`; both sides are `deriv f 1`, the junk value `0`, although `f` is not `C¹` on `(0, ∞)`. The hypothesis `hf'` (and "of class `C^n` on `(0, ∞)`" in §2.1) could be dropped, or kept with a clause saying it is there so that the right-hand side is the genuine derivative.

## C03 — The prose target for the Laplace transform of the Riemann–Liouville derivative does not say for which `s`

In §3.3 (lines 345–348) the rule `𝓛[D^α f](s) = s^α 𝓛f(s) − I^(1−α) f(0+)` is stated "when `I^(1−α) f` is absolutely continuous on each `[0, T]` with an exponentially bounded derivative", with no half-plane and no statement that `𝓛f(s)` converges; for `Re s` below the exponential rate neither side exists. With `|(I^(1−α) f)′(t)| ≤ C e^(σt)` the route (§1.3 and `TauCeti.hasLaplace_deriv` applied to `g = I^(1−α) f`, then `f = I^α g′ + g(0) t^(α−1)/Γ(α)` from §2.2) gives it for `Re s > max(0, σ)`, where `𝓛f(s)` then converges. Adding "for `Re s > max(0, σ)`, where `σ` is the exponential rate" makes the target as exact as the headline above it.

## C04 — The description's list of related open pull requests omits the one that builds on this roadmap

The description says "Related open PRs of ours, none of which owns a target here: #5620 … and #5744, #5745". Pull request #5884, FractionalIntegralsAndAbelIntegralEquations, is closer than any of these: its README lists this roadmap under *Exact supplier contracts* (§§1.1, 2.1, 2.2), says its theorems "contain its §§1.1, 2.1 and 2.2 as the case of real `α` and `a = 0`", and names its derivative `riemannLiouvilleDerivFrom` because the plain name is owned here. Ownership is consistent on both sides (real order and base point `0` here; complex order and arbitrary base point there), so nothing changes in the folder; the description would be right with one more clause: "#5884 FractionalIntegralsAndAbelIntegralEquations extends Layers 1–2 to complex orders and arbitrary base points and cites §§1.1, 2.1, 2.2 here."

## Verified sound

Previous findings: the previous review, of `c2cfbb2`, had no finding, no small correction and no format note; nothing to repair. Its one accepted design point (a local copy of `HasLaplace`) is gone: the head imports `TauCeti.HasLaplace` and `TauCeti.fractionalIntegral`.

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 1.1 `integrableOn_fractionalIntegral` | `T ≤ 0`; `f = 1`, `μ = 0.3`, `x = 1.2` | empty set: `0 ≤ T^μ/Γ·0`; Tonelli bound `∫|f(u)|(T−u)^μ/Γ(μ+1) ≤ T^μ/Γ(μ+1)∫|f|`; `I^0.3 1 = 1.1768851872` | holds |
| 1.1 semigroup, a.e. and everywhere | `μ = 0.3`, `ν = 0.5`, `g = e^t cos 3t`, `x = 1.2`; `μ+ν ≥ 1` bound | `I^0.8 g(1.2) = −1.2237344772` (quadrature); majorant `B(μ,ν) x^(μ+ν−1)∫|f| < ∞` | holds; Check agrees |
| 1.2 `continuousOn_fractionalIntegral` | `x = 0`; `T = 0`; `M < 0`; `f = 1` | `I^μ f(0) = 0 ≤ M·0^μ/Γ`; `M < 0` vacuous on nonempty `[0,T]`; equality `x^μ/Γ(μ+1)` at `f = 1` | holds |
| 1.3 `hasLaplace_fractionalIntegral` | `α = 0.4`, `f = cos`, `s = 1.5+0.8i`; `f = e^(2t)` control | `s^(−0.4) s/(s²+1) = 0.3492381997 − 0.1684997980i`; Tonelli: `Γ(α)σ^(−α)∫e^(−σu)|f|`; control `1/(s−2) = −0.5618 − 0.8989i`, not integrable | holds |
| 2.1 `riemannLiouvilleDeriv` (definition), power rule | `α = 0`; `α = 1/2`, `β = 0, −1/2`; `α = 3/2`, `β = 5/2`; pole `β+1−α = −j` | `D^0 f = D¹I¹f = f`; `0.5150322693` at `x = 1.2`; `Γ(1/2)/Γ(0) → 0` with factor `i = j+1 ≤ m` zero; `3.9880211645` | holds; `m = ⌊α⌋₊+1` excludes `I^0` |
| 2.1 `riemannLiouvilleDeriv_natCast` | `n = 1`, `f = |t−1|`, `x = 1` | both sides `deriv f 1 = 0` (junk); holds without `C^n` | holds; C02 |
| 2.2 left inverse; correction term | `f = 1`, `α = 1/2`: `g = I^(1/2)1`, `g(0) = 0`; `f = t^(−1/2)`: `g ≡ Γ(1/2)` | `I^(m−α)I^α f = I^m f` everywhere (`m ≥ 1`); `f = t^(−1/2)`: `D^α f = 0`, `f − Γ(1/2)x^(−1/2)/Γ(1/2) = 0` | holds |
| 3.1 `caputoDeriv`, Caputo's form, relation | `α = 0`; `α = m`; `f = 1`, `α = 1/2`; `g = cos t + t²`, `α = 0.6, 1.4`, `x = 1.2` | empty sum at `0`; poles kill all `k < m` at `α = m`; `D_*1 = 0` vs `0.5150322693`; `1.2117325417`, `1.6445940255` | holds |
| 3.1 `caputoDeriv_rpow` | `α = 1/2`, `β = 0.7`; `α = 3/2`, `β = 0` control | `Γ(1.7)/Γ(1.2) = 0.9896206338`; control `0` vs `−x^(−3/2)/(2√π)`; Taylor coefficients vanish since `β > ⌈α⌉₊−1 ≥ k` | holds |
| 3.2 inverse laws | `α = m` integer; `k < ⌈α⌉₊` | `(I^α f)^(k)(0) = I^(α−k)f(0) = 0`; `α = m`: `I^m f^(m) = f − T_(m−1)f` | holds |
| 3.3 `hasLaplace_caputoDeriv` | `α = 1.6`, `f = cos`, `s = 1.5+0.8i` | `s^1.6·s/(s²+1) − s^0.6 = −s^(−0.4)s/(s²+1) = −0.3492381997 + 0.1684997980i` | holds; `hasLaplace_deriv` hypotheses met for `k < m` |
| 4.1 `mittagLeffler`, recurrences, derivative | `E_{1,1}, E_{1,2}, E_{2,1}, E_{2,2}, E_{1,0}` at `z = 0.7−1.3i`; pole terms `αk+β ∈ {0, 1}` | `0.5386764903 − 1.9403679046i`; `1.0089687 − 0.8981551i`; `E_{2,2}(z²) = 0.7863766314 − 0.2673410695i`; recurrence sides `0.1131168669 − 1.1485953375i`; pole terms `0 = 0` | holds for all complex `β` |
| 4.1 roots-of-unity prose target | `α = 0.7`, `β = 1.3+0.4i`, `m = 3` | sum `1.1428430815 + 1.4452224065i`; `3E_{2.1,β}(z³)` the same, modulus `1.8424869370` | holds |
| 4.2 order and type | `(1/2, 1)`, `(2, 1)` at `x = 10, 100, 1000`; zero coefficients | `1.0069315, 1.0000693, 1.0000007`; `0.7813737, 0.9306853, 0.9780808`; `1/Γ(αk+β) = 0` for finitely many `k` only | lower bound valid for all large `r` |
| 4.3 Laplace transform; fractional integral | `λ = 0`; `|λ|^(1/α) = 2.3163 < 3`; control `α = β = 1`, `λ = 1`, `s = 0.1+2i` | `s^(−β)`; geometric ratio `|λ||s|^(−α) < 1`, majorant `Γ(αk+Re β)/|Γ(αk+β)|` bounded; control `|λ/s| = 0.4993761694`, integrand `e^(0.9t)` | holds; half-plane needed |
| 5.1 `caputoDeriv_mittagLeffler` | `α = 1`, `α = 2`, non-integer `α` | `(e^(λx))′`; `(cosh √λ t)″ = λ cosh`; Taylor part is `1` since `αj ≥ α > ⌈α⌉₊−1`; `j = 1` term gives `λ` | holds |
| 5.2 `abelVolterra_iff` | `α = 1/2`, `λ = 1`, `f = 1`, `t = 1/4`; wrong kernel `E_{α,1}` | resolvent with `E_{α,α}`: `1.9523604892 = e^t erfc(−√t)`; with `E_{α,1}`: `2.3972319271` | holds; Check separates the kernels |
| 5.3 `caputo_relaxation_iff` | `T < 0`, `T = 0`; both directions | vacuous; `u(0) = u(0)E_α(0) = u(0)`; forward `g = I¹(λu+q)` from bounded `g′`, backward `I^(1−α)(u−u(0)) = I¹(λu+q)` | holds in both directions |
| 6.1 `isCompletelyMonotone_mittagLeffler_neg` | `α = 1`; `α = 1/2`, `k ≤ 3`; `α = 2` control | `δ₁`, moments `1`; `1, 1.1283791671, 2, 4.5135166684`; `∫s^(−q)dσ = Γ(q/α+1)/Γ(q+1)`; `E_2(−π²) = −1` | holds |
| 6.2 `…_neg_of_le` | `β = α`; `β > α`; controls `(1, 1/2)`, `(0.6, 0.3)` | `E_{α,α} = αE′_α` (termwise); mixture from §4.3 at `t = 1`; `E_{1,1/2}(−2) = −0.1579596270`, `E_{0.6,0.3}(−1) = −0.0255459816` | holds |
| 6.3 spectral density, Stieltjes form | `α = 0.3`, `t = 1`; `(α, s) = (0.5, 2), (0.8, 1.5), (0.3, 0.7)`; `∫K_0.3` | `0.4565944083` both; `0.2928932188`, `0.3869262614`, `0.6761069622` both; `1.0000000000`; `−π⁻¹ Im G(re^(iπ)) = K_α(r)` by hand | holds |
| C03 target, §3.3 Riemann–Liouville Laplace rule | `Re s ≤ σ` | neither transform converges; for `Re s > max(0, σ)` the route gives the identity | underspecified, true where meant |

Cross-roadmap citations (none stands in a *Needs:* line; all bound the scope):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary, Scope | AsymptoticExpansions §9.3 | yes, "9.3 Fractional integrals" (DLMF 2.6.33–2.6.47) | nothing used | boundary |
| Summary, Scope | HardyHilbertAndCarlemanInequalities §2.2 | yes, "2.2 Integrals" | nothing used | boundary |
| Summary, Scope | InfinitelyDivisibleLawsAndTriangularArrays §7.2 | yes, "7.2 Stable laws" | nothing used | boundary |
| Summary, Scope | SpecialFunctionsBessel (DLMF §10.46 deferred) | yes, "Deferred, with no planned roadmap" | nothing used | this roadmap takes 10.46.3 only |
| Summary, Scope, Consumers | SecondKindIntegralEquations §6.2 | yes, continuous data, kernel `(t−s)^(−α)K` | nothing used | §5.2 here: `L¹` data, constant coefficient |
| Conventions, Scope | ArithmeticDirichletSeriesPartII §§0.1–0.1a | yes; link anchor resolves to heading 0.1 | nothing used | realised by `TauCeti.HasLaplace`, `TauCeti.hasLaplace_deriv` |
| Summary, Scope | AnalyticNumberTheoryPartII §4.5c | yes, "Complex Gamma–Laplace adapter" | nothing used | realised in Tau Ceti |
| Scope | DispersiveHarmonicAnalysis Layer 1 | yes, "fractional derivatives on Lᵖ" | nothing used | different operator |
| Scope | SpecialFunctionsEiLiErfIncompleteGamma | yes, `faddeeva`, complex `erfc` | nothing used | boundary |

- Source locators checked against the text: 1 (DLMF 10.46.3, `dlmf` lines 114–118: the series with `a > 0`). Every other locator of the sample lies in a text that could not be read (below); those statements were rederived and computed instead.
- Library declarations opened at the pin (Tau Ceti f98bd9c): `TauCeti.fractionalIntegral`, `fractionalIntegral_rpow` (`TauCeti/Analysis/MellinTransform/FractionalIntegral.lean`); `HasLaplace`, `hasLaplace_deriv` (`TauCeti/Analysis/LaplaceTransform/Basic.lean`); the two complex-rate Gamma integrals (`…/Gamma/IntegralComplexRate.lean`); `IsCompletelyMonotone`, `IsCompletelyMonotoneOnIoi`, `IsContinuousCompletelyMonotoneOnIoi`; `RepresentsLaplace`, `isCompletelyMonotone_laplaceTransform_of_moments`, `Measure.ext_of_forall_laplaceTransform_natCast_eq`; `hausdorff_bernstein_widder_existsUnique`; `IsCompletelyMonotone.neg_derivWithin`; `isBernsteinFunction_rpow`, `IsBernsteinFunction.smul`, both `comp_isBernsteinFunction`; `isContinuousCompletelyMonotoneOnIoi_exp_neg_mul_rpow`; `Contour.classicalResidueTheorem_nullHomologous`; `AbsolutelyContinuousOnInterval.isNullHomologous_of_starConvex`; `weylFractionalIntegral`. Each is in the file the README names and states what the contract says. Mathlib: `iteratedDeriv_succ'`; the seven `#check`ed names elaborate.
- Duplication by object: the pinned Tau Ceti has `fractionalIntegral` with linearity, congruence and the power rule only (no semigroup, continuity, `L¹` or Laplace statement); no Riemann–Liouville or Caputo derivative and no Mittag-Leffler function in Tau Ceti or Mathlib (the `MittagLeffler` hits are the inverse-system condition). None of the 32 declarations has a same-name or same-statement library match.
- Supplier order: no roadmap is consumed. Dependency check output: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Elaboration: `Suggested.lean` elaborates with 29 `sorry` warnings, the `#check` output and no error; no `set_option`, no `lemma`, no sorried definition; the three definitions have real bodies. Elaborated signatures read against the README: every `E`-valued statement keeps `[CompleteSpace E]`; no binder lost; README and Lean generality agree (real-valued `f` in the correction term, `ℂ`-valued in the Laplace rules, in both).
- Headlines and padding: all Lean-named headlines of the README are stated; the docstring lists the eleven prose targets. One-tactic probe (`first | rfl | simp | infer_instance` on a probe copy of the file): 0 of 29 close.
- The pull request's text: pins (Lean 4.37.0-rc1, Mathlib 9a422c5, Tau Ceti f98bd9c), 29 headlines, three definitions, four Tau Ceti imports and the supplier lists agree with the head; one omission (C04).
- Downstream use: solution formula of `D_*^α u = λu + q` (README summary; *Downstream consumers*, anomalous diffusion), 6 clauses: `D_*^α` → 3.1 `caputoDeriv`; `I^(1−α)` → `TauCeti.fractionalIntegral`; `E_α`, `E_{α,α}` → 4.1 `mittagLeffler`; continuity of `q` → Mathlib `ContinuousOn`; kernel integral → Mathlib interval integral; equivalence → 5.3.
- Downstream use: Caputo Laplace rule (*Downstream consumers*), 5 clauses: `HasLaplace` → Tau Ceti; `C^m` on `[0, ∞)` → Mathlib `ContDiffOn`; initial values → `iteratedDerivWithin`; exponential integrability → hypothesis `hexp`; half-plane → `max 0 σ < s.re`.
- Downstream use: Pollard's theorem (*Downstream consumers*, renewal theory), 4 clauses: complete monotonicity → `TauCeti.IsCompletelyMonotone`; representing measure → `TauCeti.RepresentsLaplace` on `ℝ≥0`; probability → Mathlib `IsProbabilityMeasure`; moments → Bochner integral against `Real.Gamma`. All three are in `Suggested.lean` and elaborate.

Overlap check: read FractionalIntegralsAndAbelIntegralEquations (#5884), RieszDistributionsAndFractionalIntegralsOnMatrixCones (#5620), AbelianAndTauberianTheoremsForLaplaceIntegrals (#5881), LaplaceTransformConditionalConvergenceAndAbscissae (#5744), AsymptoticExpansions, SpecialFunctionsAiry, SecondKindIntegralEquations (OneParameterSemigroups has no folder on main and names none of these objects at its open head); real-order base-point-`0` calculus, Caputo derivative, `E_{α,β}`: this roadmap (#5884 and #5620 cite it); complex-order and arbitrary-base integrals and derivative: #5884; `HasLaplace`: Tau Ceti; asymptotics of `I^μ f`: AsymptoticExpansions §9.3; weakly singular Volterra theory: SecondKindIntegralEquations §6.2.

Source independence: 1 passage compared with 1 source (DLMF 10.46.3, a formula; none shared); the five book sources and Pollard's note could not be read, so no further passage was compared; largest share Diethelm, 28 of about 65 locators; contents not opened (the publisher's page asks for a login); by the theorem numbers cited, Layers 1 and 2 both draw on Diethelm's Chapter 2, Layers 1 and 3 also on Chapter 7, Layer 4 mostly on Gorenflo–Kilbas–Mainardi–Rogosin Chapters 3–4, Layer 6 on none of Diethelm: no one-to-one mapping; the order 1 → 2 → 3 → 5 and 4 → 5, 4 → 6 is forced by the *Needs:* lines.

Research link: Caputo calculus and linear fractional differential equations (Diethelm, 2010); Mittag-Leffler functions and the Hille–Tamarkin resolvent (Gorenflo–Kilbas–Mainardi–Rogosin, 2014); Pollard's complete monotonicity theorem (1948); used in fractional diffusion and continuous-time random walks (Evangelista–Lenzi, 2018). Rests on the README's references and *Downstream consumers*; no source text was read.

## Not verifiable

- Diethelm (2010): every locator of §§1.1–3.3, 5.1, 5.3 in the sample; paywalled, recorded as uncertified.
- Gorenflo–Kilbas–Mainardi–Rogosin (2014): every locator of §§4.1, 4.3, 5.2, 6.1, 6.2, 6.3; paywalled, uncertified. The two source issues the README reports in it (the index in (4.4.1)–(4.4.3), the conditions of (4.10.1)) could therefore not be confirmed in print; the README's corrected statements are right by computation.
- Mathai–Haubold (2008): locators of §§4.1–4.3; paywalled, uncertified.
- Evangelista–Lenzi (2018) and Schilling–Song–Vondraček (2012): not in the cache and not requested (books behind a paywall).
- Pollard (1948): the cached text is the host's refusal page; the sources service, asked again by DOI, found no legal copy (the AMS page answers 403).
- NIST Handbook, p. 261 for 10.46.3: only the online DLMF was read.
- The value `0.8294312171… + 0.1744132068…i` of the misprinted side in the roots-of-unity Check of Layer 4, and the `x = 10`, `α = 0.3` Check of Layer 6: the series cancel beyond double precision and no multiprecision library was available; the leading asymptotic terms give moduli near `1` and `0.0726`, consistent with both.

## Source issues

- none

## For the human reviewers

- Not tested: Diethelm has the largest share of the locators (28 of about 65) and Gorenflo–Kilbas–Mainardi–Rogosin the next (26); neither text nor table of contents could be read, so wording and arrangement were not compared with them.
- Licence: `TauCetiRoadmap/FractionalCalculusAndMittagLeffler/README.md`, *Prior formalization*, names the author's lean-CKMA (Apache 2.0 as stated, commit f2c08ab) as the starting point of §§1.1 and 4.1; that repository was not opened to compare declarations.
- Licence: the manifest records `pollard1948` as certified from Project Euclid, but the cached text is a refusal page of the host, so no text of Pollard's note is held.
- Scope: the README reports two misprints in Gorenflo–Kilbas–Mainardi–Rogosin ((4.4.1)–(4.4.3) and the conditions of (4.10.1)); nobody on the project has read the book to confirm them before they are published as corrections.

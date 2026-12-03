# Review of FractionalCalculusAndMittagLeffler (pull request #3470 at 85089bf)

**Verdict:** accepted

**Summary.** Accepted: no statement of the roadmap was found false or unsupported. All 29 Lean statements were re-derived at degenerate cases and junk values, and the numerical Checks recomputed agree to the digits printed. The one finding of the previous review is repaired (the two tools of complete monotonicity that the pinned Tau Ceti proves are now cited). There are two small corrections and no format notes, none blocking. For the humans: neither Diethelm nor Gorenflo–Kilbas–Mainardi–Rogosin could be read legally, so no locator into them was checked against the text.

## C01 — The README calls the Riemann–Liouville integral, the Laplace predicate, the power rule and the Laplace rule for derivatives Tau Ceti's without saying that this is a Tau Ceti later than the pin, and lists the last two as both owned and not owned

A reader at the pin cannot tell whether the power rule of §1.2 and the Laplace rule for derivatives of §1.3 are to be proved or cited. *Scope and ownership* lists "the semigroup, continuity, power and Laplace theorems … and the Laplace rule for derivatives (Layer 1)" under *Owned here* (lines 721–722) and then says under *Not owned here* that the same two prose targets "are discharged by that formalization" (lines 731–734). The summary (lines 41–42) and the Conventions (line 83) say that Tau Ceti defines `fractionalIntegral` and `HasLaplace`.

At the pinned Tau Ceti (2fd255d) there is no `fractionalIntegral`, no `HasLaplace`, and no `TauCeti/Analysis/MellinTransform/` or `TauCeti/Analysis/LaplaceTransform/` directory. On Tau Ceti's main branch, `TauCeti/Analysis/MellinTransform/FractionalIntegral.lean` has the definition with the body copied here and `TauCeti.fractionalIntegral_rpow` (`μ > 0`, `β > −1`, `x > 0`), and `TauCeti/Analysis/LaplaceTransform/Basic.lean` has `TauCeti.HasLaplace` and `TauCeti.hasLaplace_deriv`. The pull-request description says exactly this ("newer than the pin … prose targets with routes"); the README does not.

It would be enough to say once, in *Not owned here*, that these declarations are in a Tau Ceti later than the pin, to name the two theorems, and to say that the prose targets of §§1.2 and 1.3 stand until the pin has them and are then replaced by those citations; and to remove either the "Owned here" mention of the two rules or the words "are discharged by that formalization".

## C02 — The routes of §1.1 and §2.2 pass from "almost everywhere" to "everywhere" by a continuity of `I^μ I^ν f` that the bounded kernel does not give

An implementer following the route for the everywhere semigroup law with `μ + ν ≥ 1` and `f` only integrable is stuck: the sentence "the kernel `(x − u)^(μ+ν−1)` is bounded, so both sides are continuous" (lines 138–140) gives continuity of `I^(μ+ν) f`, but for `μ < 1` the left side `I^μ(I^ν f)` is a weakly singular integral of an `L¹` function, and its continuity is known only through the identity being proved. The route of §2.2 (lines 250–251) uses the same step for `I^(m−α) I^α f = I^m f`.

The statement itself is true, by a direct argument at each point: for fixed `x ∈ (0, T]`, Tonelli gives `∫₀^x (x − t)^(μ−1) ∫₀^t (t − u)^(ν−1) |f(u)| du dt = B(μ, ν) ∫₀^x (x − u)^(μ+ν−1) |f(u)| du ≤ B(μ, ν) x^(μ+ν−1) ‖f‖₁ < ∞` when `μ + ν ≥ 1`, so Fubini applies at that `x` and no continuity is needed. Replacing the continuity sentence by this one, and citing the everywhere form of §1.1 in §2.2, would make the route complete.

## Verified sound

Earlier findings, at this head: R01 repaired (§6.1 lines 584–589 cite `TauCeti.IsCompletelyMonotone.neg_derivWithin` and `TauCeti.isCompletelyMonotone_laplaceTransform_of_moments`; only the mixture tool stays a prose target; both are in the supplier contracts and the module docstring). C01 repaired (contract lines 797–799: "continuous on `[0, ∞)` … completely monotone on `(0, ∞)` if and only if"). C02 partly (the copies are explained and routes added; see C01 above). C03 repaired (§6.3 *Needs* names `TauCeti.Measure.ext_of_forall_laplaceTransform_natCast_eq`, `TauCeti.Contour.classicalResidueTheorem_nullHomologous`, `TauCeti.Contour.isNullHomologous_of_starConvex`; the Stieltjes form is a prose target with a route). C04 repaired (description). N01, N02 repaired (no "notes" pointer; SecondKindIntegralEquations is named).

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 1.1 `integrableOn_fractionalIntegral` | `T ≤ 0`; `f = 1` | empty set, `0 ≤ 0`; Tonelli: `∫₀^T‖I^μ f‖ ≤ ∫|f(u)|(T−u)^μ/Γ(μ+1) du ≤ T^μ/Γ(μ+1)‖f‖₁` | holds |
| 1.1 semigroup, a.e. and everywhere | `μ+ν ≥ 1`, `f ∈ L¹`; `μ = 0` junk | pointwise Tonelli bound `B(μ,ν) x^(μ+ν−1)‖f‖₁` finite at every `x`; `I^0 = 0` excluded by `μ > 0` | holds (route: C02) |
| 1.2 `continuousOn_fractionalIntegral` | `f = 1`, `μ = 0.3`, `x = 1.2`; `μ = 1/2`, `x = 1`; `M < 0` | `1.1768851872` both; `2/√π = 1.1283791671`; hypothesis empty unless `T < 0` | holds |
| 1.2 power rule (prose) | `μ = 0.3`, `β = −0.4`, `x = 1.2` | `Γ(0.6)/Γ(0.9)·1.2^(−0.1) = 1.3683771322` | holds |
| 1.3 `hasLaplace_fractionalIntegral` | `α = 0.4`, `f = cos`, `s = 1.5+0.8i` | `s^(−0.4)s/(s²+1) = 0.3492381997 − 0.1684997980i`; `e^(−st)(f∗g) = (e^(−st)f)∗(e^(−st)g)`, both `L¹` | holds |
| 1.3 derivative rule (prose) | `f = cos`, same `s`; `s = 0` | `−1/(s²+1) = s·s/(s²+1) − 1 = −0.2076025485 + 0.1908988952i`; without `−f(0)`: `0.7923974515…`; `∫f′ = −f(0)` | holds, any `s` |
| 2.1 definition, `_natCast`, `_rpow` | `α = 0`; `n = 0`; `β+1−α = −j` | `D^0 t^β = x^β`; `(x−t)^0 = 1`, `d/dx∫₀^x f = f`; `j < α < m` so the falling factorial has the factor `0`, `Real.Gamma(−j)⁻¹ = 0` | holds |
| 2.1 Checks | `D^(3/2) t^(5/2)` at `1.2`; `D^(1/2) 1` at `1.2` | `Γ(3.5)/Γ(2)·1.2 = 3.9880211645`; `0.5150322694` | agree |
| 2.2 left inverse, correction term | `f = t^(−1/2)`, `α = 1/2` | `I^(1/2) f = Γ(1/2) = g`, `D^(1/2) f = 0`; right side `t^(−1/2) − Γ(1/2)/Γ(1/2)·x^(−1/2) = 0` | holds |
| 3.1 definition, three forms | `α = 0` (`m = 0`); `α = m`; `α = 3/2`, `β = 0`; `α = 1/2`, `β = 0.7` | empty sums; `1/Γ(k−m+1) = 0` for `k < m`; `D_* 1 = 0` versus `−x^(−3/2)/(2√π)`, excluded by `β > ⌈α⌉−1`; `Γ(1.7)/Γ(1.2) = 0.9896206339` | holds |
| 3.2 inverse laws | Taylor coefficients of `I^α f`, `k < ⌈α⌉`; `α = m` | `(I^α f)^(k)(0) = I^(α−k) f(0) = 0` since `α − k > 0`; `I^m f^(m) = f − T_{m−1}f` | holds |
| 3.3 `hasLaplace_caputoDeriv` | `α = 1.6`, `f = cos`; `α = m` | `s^1.6·s/(s²+1) − s^0.6 = −s^(−0.4)s/(s²+1)`, minus the value of 1.3; `s^(α−m)s^(m−1−k) = s^(α−1−k)` | holds |
| 4.1 entireness, recurrences, derivative | `αk+β = 0`, `−n`; `α = 0.7`, `β = 1.3+0.4i`, `z = 0.7−1.3i`; `β = 1` | pole terms `0 = 0`; residuals `8·10⁻¹⁶`, `1·10⁻¹¹`; `t⁻¹E_{α,0}(ct^α) = c t^(α−1)E_{α,α}` | holds |
| 4.1 roots of unity (prose) | `m = 3`, same parameters | sum `1.1428430815 + 1.4452224065i` = `3E_{2.1,β}(z³)` | holds |
| 4.2 order and type | `(2,1)` at `x = 10, 100`; `(1/2,1)`; `k = (1+δ)r^(1/α)/α` | `0.7813737`, `0.9306853`; `1 + ln 2/100`; Cauchy term `r^(1/α)(1+δ)(1−log(1+δ))` | holds for all large `r` |
| 4.3 Laplace transform, fractional integral | `λ = 0`; `α = 0.6`, `β = 0.8+0.3i`, `λ = −1.5+0.7i`, `s = 3+i`; `α = β = λ = 1`, `s = 0.1+2i` | `s^(−β)`; series and closed form `0.2392619102 − 0.0788295195i`, `|λ|^(1/α) = 2.3163`; modulus `e^(0.9t)`, not integrable | holds; half-plane needed |
| 5.1 `caputoDeriv_mittagLeffler` | `α = 1`, `α = 2`; `β = 1` shift | `(e^(cx))′`; `cosh(√c x)″ = c cosh`; `c·d^m/dx^m[x^m E_{α,m+1}] = c E_α` | holds |
| 5.2 `abelVolterra_iff` | `α = 1/2`, `λ = 1`, `f = 1`, `t = 1/4` | `E_{α,α}` kernel `1.9523604892 = e^(1/4)erfc(−1/2)`; `E_{α,1}` kernel `2.3972319271` | holds |
| 5.3 `caputo_relaxation_iff` | `T < 0`; `T = 0`; both directions | vacuous both sides; `u(0) = u(0)·1`; `u − u(0) = I^α(λu+q)` both ways through `g = I^1(λu+q)` | holds |
| 6.1 Pollard | `α = 1`; `α = 1/2`, `k ≤ 3`; `E_{1/2}(−1.3)` | `δ₁`, moments `1`; `1, 1.1283791671, 2, 4.5135166684`; `0.3576426691` both; `∫s^(−q)dσ_α = Γ(q/α)/(αΓ(q)) = Γ(q/α+1)/Γ(q+1)` | holds |
| 6.2 two parameters | `E_{1,1/2}(−2)`; `E_{0.6,0.3}(−1)`; `β = α` | `−0.1579596270`; `−0.0255459816`; `E_{α,0} = zE_{α,α} = αzE′_α` | holds |
| 6.3 spectral density and Stieltjes form | `α = 0.3, 0.5`, `t = 1`; mass; `(α,s) = (0.5,2), (0.8,1.5), (0.3,0.7)` | `0.4565944083`, `0.4275835762` both sides; `∫K_α = 1.0000000000`; `0.2928932188`, `0.3869262614`, `0.6761069622` both sides | holds |
| 6.3 Check at `s = 1` | `∫₀^∞ erfc(√t) dt` | second moment of `N(0, 1/2)` = `1/2 = 1/(1·2)` | holds |

- Source locators checked against the text: 1 (`dlmf` lines 114–118, formula 10.46.3 with `a > 0`). Chapter page ranges of Diethelm from Crossref agree with every cited page (Ch. 2 pp. 13–47, Ch. 3 pp. 49–65, Ch. 4 pp. 67–73, Ch. 6 pp. 85–132, Ch. 7 pp. 133–166). The facts of 3.3, 4.2, 6.2 and 6.3 were read in two open texts that the README does not cite: arXiv:0805.3823v1 (Gorenflo–Mainardi; lines 337, 1044–1051, 2071–2076) and arXiv:0909.0230v2 (Haubold–Mathai–Saxena; lines 58, 431–433).
- Library declarations opened at the pin: 9 Tau Ceti (`IsCompletelyMonotone` `Basic.lean:192`, `RepresentsLaplace` `Representation.lean:509`, `isCompletelyMonotone_laplaceTransform_of_moments` `:496`, `ext_of_forall_laplaceTransform_natCast_eq`, `neg_derivWithin` `Closure.lean:141`, `hausdorff_bernstein_widder_existsUnique` `HausdorffBernsteinWidder.lean:74`, `classicalResidueTheorem_nullHomologous` `Cycle.lean:226`, `isNullHomologous_of_starConvex` `StarConvex.lean:74`) and 2 Mathlib (`IntervalIntegrable.ae_hasDerivAt_integral`, `Complex.integral_cpow_mul_exp_neg_mul_Ioi`). The pin has no Mittag-Leffler function, no `fractionalIntegral` and no `HasLaplace`.
- Cross-roadmap citations resolved on main: AsymptoticExpansions §9.3, HardyHilbertAndCarlemanInequalities §2.2, InfinitelyDivisibleLawsAndTriangularArrays §7.2, SpecialFunctionsBessel (DLMF §10.46 deferred), SecondKindIntegralEquations §6.2, DispersiveHarmonicAnalysis Layer 1, SpecialFunctionsEiLiErfIncompleteGamma.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 29 `sorry` warnings and nothing else. The 34 elaborated signatures were compared with the README statements; none lost a binder, and the theorem statements are unchanged since the previous head. One-tactic probe (`rfl`, `trivial`, `infer_instance`, `simp`) on a copy: none of the 29 theorems closes; no padding.
- Numerical Checks recomputed in double precision: 27, all agreeing to the printed digits.
- Headlines: every headline of the README's summary carries a Lean statement; the prose targets are named in the module docstring.
- Overlap check: searched AsymptoticExpansions (main and both open heads), OneParameterSemigroups (main and open head), TurningPointsAndUniformAiryExpansions, ScatteredDataKernelInterpolation, SpecialFunctionsAiry; nothing shared. Asymptotics of `I^μ f`: AsymptoticExpansions §9.3. Hardy's inequality for `I^r`: HardyHilbertAndCarlemanInequalities §2.2. Complete monotonicity and Bernstein–Widder: Tau Ceti (ScatteredDataKernelInterpolation also only consumes it). Weakly singular Volterra equations with continuous data: SecondKindIntegralEquations §6.2. The two derivatives, `E_{α,β}` and the `L¹` resolvent: this roadmap.

Source independence: 6 passages compared with 3 texts (DLMF 10.46.3; arXiv:0805.3823 and arXiv:0909.0230, which the README does not cite), none shared beyond formulas; largest share Diethelm, 33 of 74 locators; its text was not read; contents compared with its chapter list: independent (Layers 1–2 split Ch. 2, Layer 4 exceeds Ch. 4, Layer 6 has no chapter; order forced by *Needs* 2.1→1.2, 3.1→2.1, 5.1→3.1 and 4.1, 6.1→4.1).

Research link: Caputo calculus and linear fractional equations of Diethelm (2010); Mittag-Leffler theory of Gorenflo–Kilbas–Mainardi–Rogosin (2014); Pollard's theorem (1948), with Schneider's two-parameter extension as quoted by Gorenflo–Mainardi (arXiv:0805.3823); used in fractional diffusion (Evangelista–Lenzi, 2018). Rests on the README's references and *Downstream consumers*, and on arXiv:0805.3823.

## Not verifiable

- Diethelm (2010), Gorenflo–Kilbas–Mainardi–Rogosin (2014), Mathai–Haubold (2008): paywalled, recorded as uncertified; every locator of the sampled targets 1.1–6.3 into them (theorem numbers, pages, hypotheses) is unchecked against the text. In particular whether Diethelm's Theorem 7.1 states the Laplace rule for `I^α` (§1.3) as well as the Caputo rule (§3.3).
- Pollard (1948): the Project Euclid page returns no text and the AMS copy is refused (HTTP 403); only the bibliographic data were confirmed (Crossref: Bull. Amer. Math. Soc. 54, 1115–1116).
- Evangelista–Lenzi (2018) and Schilling–Song–Vondraček (2012): no legal copy.
- The misprints the README reports in Gorenflo–Kilbas–Mainardi–Rogosin (4.4.1)–(4.4.3) and the conditions of (4.10.1): the corrected mathematics was recomputed (table); what the book prints was not seen. The same conditions as reported for (4.10.1) do appear in arXiv:0909.0230 (11.13).
- DLMF print page 261: the online edition carries no page numbers.

## Source issues

- **Error** in arXiv:0909.0230v2 (Haubold–Mathai–Saxena, not a source of this roadmap) at (7.5), §7: the source says the Laplace integral of `ζ^(mα+β−1) E^(m)_{α,β}(±aζ^α)` has the stated value for all `Re s > 0`; it should be `Re s > |a|^(1/α)` (at `α = β = 1`, `a = 1`, `m = 0`, `s = 1/2` the integrand is `e^(ζ/2)`); affects nothing.
- **Error** in arXiv:0909.0230v2 (Haubold–Mathai–Saxena, not a source of this roadmap) at (11.13), §11: the source says `Re s > 0` and `|a s^(−α)| < 1` suffice; it should be `Re s > |a|^(1/α)` (at `α = β = γ = a = 1`, `s = 0.1 + 2i` the integrand has modulus `e^(0.9t)`); affects nothing.

## For the human reviewers

- Not tested: Diethelm has the largest share of the locators (33 of 74); its text could not be read, so wording was not compared with it, nor with Gorenflo–Kilbas–Mainardi–Rogosin (27 locators). Only Diethelm's chapter list was compared.
- Licence: `README.md`, *Prior formalization*, names the author's lean-CKMA (Apache 2.0 as stated there, commit f2c08ab) as the starting point of §§1.1 and 4.1; that repository was not opened to compare declarations.
- Licence: `Suggested.lean` lines 65–84 copy two definitions with their docstrings from Tau Ceti modules later than the pin (the project's own library).

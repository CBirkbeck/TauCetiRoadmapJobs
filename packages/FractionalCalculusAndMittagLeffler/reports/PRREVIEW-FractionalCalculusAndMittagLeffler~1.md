# Review of FractionalCalculusAndMittagLeffler (pull request #3470 at 4a088eb)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: two of the three "tools of complete monotonicity" that §6.1 plans as new targets, and says Tau Ceti lacks, are theorems of the pinned Tau Ceti and must be cited instead. No statement of the roadmap was found false: all 29 Lean statements were recomputed at degenerate cases and the numerical Checks sampled agree to the digits printed. There are four small corrections and two format notes, none blocking. For the humans: no cited book could be read legally, so no locator into Diethelm or Gorenflo–Kilbas–Mainardi–Rogosin was checked against the text, and the wording and arrangement were not compared with them.

## R01 (P2) — Tools (i) and (iii) of §6.1 are already theorems of the pinned Tau Ceti, and the README says they are not

An implementer of Layer 6 is told to prove two results the library has, and the supplier contracts omit the two declarations the routes of §6.1 and §6.2 actually rest on. The sentence in §6.1 (README line 560) reads "tools of complete monotonicity on `[0, ∞)`, none of them in Tau Ceti".

At the pin, `TauCeti.IsCompletelyMonotone.neg_derivWithin` (`TauCeti/Analysis/CompletelyMonotone/Closure.lean`, line 141) states that for `IsCompletelyMonotone f` the function `t ↦ −derivWithin f (Ici 0) t` is `IsCompletelyMonotone`: this is tool (i). `TauCeti.isCompletelyMonotone_laplaceTransform_of_moments` (`TauCeti/Analysis/CompletelyMonotone/Laplace/Representation.lean`, line 496) states that if `p ↦ p^n` is integrable for every `n` then `laplaceTransform μ` is `IsCompletelyMonotone`: this is tool (iii), smooth up to `0` included. The second file is already imported by `Suggested.lean`. Tool (ii), the mixture over a general finite measure, I did not find at the pin (the library has only the finite exponential mixture of `FiniteMixture.lean`), so it stays.

Smallest change: in §6.1 keep (ii) as the prose target and replace (i) and (iii) by citations of the two declarations; add both to "From Tau Ceti" in the supplier contracts; in the *Needs* lines of §6.1 and §6.2 point to them; in the module docstring of `Suggested.lean` (lines 38–40) replace "the three tools of complete monotonicity" by the mixture tool alone.

## C01 — The supplier contract misdescribes the Bernstein–Widder theorem it cites

The contract (README lines 744–748) says that "a completely monotone function on `[0, ∞)` is the Laplace transform of a unique finite measure". In this README "completely monotone on `[0, ∞)`" means `TauCeti.IsCompletelyMonotone`, smooth on the closed half-line, and `exp(−t^α)`, to which §6.1 applies the theorem, is not smooth at `0`. The declaration `TauCeti.hausdorff_bernstein_widder_existsUnique` (`Bernstein/HausdorffBernsteinWidder.lean`, line 74) is an equivalence for `IsContinuousCompletelyMonotoneOnIoi`: continuous on `[0, ∞)` and completely monotone on `(0, ∞)`. The route uses it correctly; the contract should say "continuous on `[0, ∞)` and completely monotone on `(0, ∞)`, if and only if".

## C02 — The Tau Ceti files cited for the Riemann–Liouville integral, the Laplace predicate and the `erfc` series are not in the pinned Tau Ceti

A reader at the pin who opens `TauCeti/Analysis/MellinTransform/FractionalIntegral.lean`, `TauCeti/Analysis/LaplaceTransform/Basic.lean` and `Elementary.lean`, or `TauCeti/Analysis/SpecialFunctions/Erf/` (README lines 684–691, and "Tau Ceti supplies the Riemann–Liouville integral and the Laplace-transform predicate", lines 41–42) finds none of them: the directories do not exist at the pinned revision. The pull-request description says the declarations are newer than the pin; the README does not, and it names no declaration for the two facts its routes consume (the power rule of `I^μ` in §2.1, the Laplace rule for derivatives in §3.3).

It would be enough to say in *Scope and ownership* that these modules postdate the pin, which is why `Suggested.lean` carries the two copies, and to name the consumed declarations (the power rule is `TauCeti.fractionalIntegral_rpow` in a later Tau Ceti, with hypotheses `μ > 0`, `β > −1`, `x > 0`), so the contract can be checked when the pin moves and the copies replaced by imports.

## C03 — The *Needs* line of §6.3 attributes to Mathlib a residue theorem and a Laplace uniqueness theorem it does not have

The line (README lines 621–622) reads "Mathlib's uniqueness of the Laplace transform (Fourier injectivity) and the residue theorem on a keyhole contour or the Mellin–Barnes integral". The pinned Mathlib has no residue theorem and no keyhole or Hankel contour under `Mathlib/Analysis`, and no uniqueness theorem for the Laplace transform by name. The pinned Tau Ceti has residue calculus under `TauCeti/Analysis/Contour/Residue/` and `TauCeti.Measure.ext_of_forall_laplaceTransform_natCast_eq` (`CompletelyMonotone/Laplace/Representation.lean`, line 713) for uniqueness of the representing measure. Name the declarations the route means, or state the contour evaluation `∫₀^∞ K_α(r)/(s + r) dr = s^(α−1)/(s^α + 1)` as a prose target of §6.3 with its own *Needs*.

## C04 — The description repeats that Tau Ceti lacks all three tools

The description says "three tools of complete monotonicity that Tau Ceti lacks (negative derivative, mixtures, Laplace transforms of measures with finite moments) are prose targets". After R01 the right text is: one tool (mixtures over a finite measure) is a prose target; the negative derivative and the Laplace transform of a measure with finite moments are cited from Tau Ceti.

## N01 — "see the notes" points at nothing in the folder

The Check of §1.3 on the Laplace rule (README line 187) says "see the notes", and the description says "scripts in the notes"; no notes are part of the roadmap. Drop the pointer or say what was computed.

## N02 — "The roadmap on second-kind integral equations" is not named

README lines 51–53, 664–665 and 709–713 refer to it without its name. It is SecondKindIntegralEquations, §6.2 (weakly singular Volterra equations with continuous data); naming it lets a reader check the boundary stated for §5.2.

## Questions for the author

- §1.3 cites Diethelm, Theorem 7.1, p. 134, for the Laplace rule of `I^α`. Is that theorem not the rule for the Caputo derivative, with the rule for the integral inside its proof? I could not read the book.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `integrableOn_fractionalIntegral` | `T ≤ 0`; `f = 1` | empty set: `0 ≤ 0`; Tonelli gives `∫|f(u)|(T−u)^μ/Γ(μ+1) ≤ T^μ/Γ(μ+1)‖f‖₁` | holds |
| 1.1 semigroup (a.e. and everywhere) | `μ=0.3, ν=0.5`; `μ+ν ≥ 1` with `f ∈ L¹`; junk `μ = 0` | kernel `(x−u)^(μ+ν−1)` bounded iff `μ+ν ≥ 1`, so Fubini at every `x`; `I^0 = 0` excluded by `μ > 0` | holds |
| 1.2 `continuousOn_fractionalIntegral` | `f = 1`, `μ=0.3`, `x=1.2`; `x = 0`; `M < 0` | `1.2^0.3/Γ(1.3) = 1.1768851872` (equality); `0 ≤ 0`; hypothesis empty | holds |
| 1.3 `hasLaplace_fractionalIntegral` | `f = cos`, `s = 1.5+0.8i`; principal power | `e^(−st)(f∗g) = (e^(−st)f)∗(e^(−st)g)`, both `L¹`; `𝓛g = s^(−α)` for `Re s > 0` | holds |
| 2.1 definition, `riemannLiouvilleDeriv_natCast`, `_rpow` | `α = 0`; `n` integer; `β+1−α = −j` | `D^0 t^β = x^β`; `Γ(1)=1`, `I^1 f = ∫f`; pole forces `j ≤ ⌊α⌋`, falling factorial contains `0` | holds |
| 2.2 left inverse, correction term | `f = t^(−1/2)`, `α = 1/2`; `x = T` | `I^(1/2)f = Γ(1/2)`, `D = 0`; correction `g(0)x^(−1/2)/Γ(1/2) = f`, so `I^α D^α f = 0`; endpoint is null | holds |
| 3.1 definition, Caputo's form, relation, power rule | `α = 0` (`m = 0`); `α = m`; `α=3/2, β=0` | empty sum; `k+1−m ≤ 0` poles give `0`; `D_* 1 = 0` versus `−x^(−3/2)/(2√π)`, excluded by `β > ⌈α⌉−1` | holds |
| 3.2 inverse laws | `k < ⌈α⌉` Taylor coefficients of `I^α f` | `(I^α f)^(k)(0) = I^(α−k)f(0) = 0` since `α−k > 0`; `α = m`: `I^m f^(m) = f − T` | holds |
| 3.3 `hasLaplace_caputoDeriv` | `α=1.6`, `f = cos`, `m=2`; `α = m` | `s^1.6·s/(s²+1) − s^0.6`; `s^(α−m)s^(m−1−k) = s^(α−1−k)` (`s ≠ 0`) | holds |
| 4.1 entireness, recurrences, derivative | `β = 0`, `αk+β = 0, −n`; `α=0.7, β=1.3+0.4i, z=0.7−1.3i` | pole terms `0 = 0` both sides; residuals `4·10⁻¹⁶` and `2·10⁻¹⁰` (finite difference) | holds |
| 4.1 roots-of-unity sum | `m = 3`, same parameters | sum `1.1428430815+1.4452224065i` = `3E_{2.1,β}(z³)` | holds |
| 4.2 order and type | `(α,β) = (2,1), (1/2,1)`; `α ≥ 2`; `β = −n`, `α = 1` | `log cosh√10/√10 = 0.78137`; `(100+log 2)/100 = 1.00693`; `k ≈ r^(1/α)/α` gives `r^(1/α)(1−O(δ²))`; `z^(n+1)e^z` | holds for all large `r` |
| 4.3 Laplace transform, fractional integral | `λ = 0`; `α=β=λ=1`, `s=0.1+2i`; `|λ|^(1/0.6)` at `−1.5+0.7i` | `s^(−β)`; `|1/s| = 0.4993761694`, integrand modulus `e^(0.9t)`; `2.3163 < 3` | holds; half-plane needed |
| 5.1 `caputoDeriv_mittagLeffler` | Taylor terms for `k < ⌈α⌉`; `α = 1` | `f(0) = 1`, `αj ≥ α > k` so higher coefficients `0`; `(e^(λx))' = λe^(λx)` | holds |
| 5.2 `abelVolterra_iff` | `α=1/2, λ=1, f=1, t=1/4` | `E_{α,α}` kernel `1.9523604892 = e^(1/4)erfc(−1/2)`; `E_{α,1}` kernel `2.3972319271` | holds |
| 5.3 `caputo_relaxation_iff` | `T < 0`, `T = 0`; both directions | vacuous both sides; `u(0) = u(0)·1`; `u−u(0) = I^α(λu+q)` both ways via `g = I^1(λu+q)` | holds |
| 6.1 Pollard | `α = 1`; `α = 1/2`, `k ≤ 3`; `E_{1/2}(−1.3)` | `δ₁`, moments `1`; `1, 1.12838, 2, 4.51352`; `0.3576426691`; `∫s^(−q)dσ = Γ(q/α+1)/Γ(q+1)` | holds |
| 6.2 two parameters | `E_{1,1/2}(−2)`, `E_{0.6,0.3}(−1)`; `β = α` | `−0.1579596270`, `−0.0255459816` (controls); `E_{α,α} = αE'_α` from both recurrences at `β = 0` | holds |
| 6.3 spectral density | `α=0.3, t=1`; `α=1/2`; mass | `0.4565944083` both sides; `e·erfc(1) = 0.4275835761`; `∫K_α = 1.0000000000`; jump sign recomputed | holds |
| R01: tools (i), (iii) | pinned Tau Ceti | `neg_derivWithin`, `Closure.lean:141`; `isCompletelyMonotone_laplaceTransform_of_moments`, `Representation.lean:496` | already proved |

- Source locators checked against the text: 1 (DLMF 10.46.3, the series with `a > 0`); every other locator is under Not verifiable.
- Library declarations opened at the pin: 14 (Mathlib `Complex.integral_cpow_mul_exp_neg_mul_Ioi`, `Gamma/Basic.lean:372`, real `r`; Tau Ceti `IsCompletelyMonotone` `Basic.lean:192`, `IsCompletelyMonotoneOnIoi` `:328`, `IsContinuousCompletelyMonotoneOnIoi` `:479`, `RepresentsLaplace` `Representation.lean:509`, `laplaceTransform` `:75`, the Bernstein–Widder pair, `isBernsteinFunction_rpow` `Power.lean:47`, `isContinuousCompletelyMonotoneOnIoi_exp_neg_mul_rpow` `:62`, and those of R01, C01, C03). Mathlib has no order of an entire function, as the README says.
- Cross-roadmap citations resolved on main: AsymptoticExpansions §9.3, HardyHilbertAndCarlemanInequalities §2.2, InfinitelyDivisibleLawsAndTriangularArrays §7.2, SpecialFunctionsBessel (DLMF §10.46 left aside), DispersiveHarmonicAnalysis Layer 1, SpecialFunctionsEiLiErfIncompleteGamma; at its open head, SecondKindIntegralEquations §6.2.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; the 34 elaborated signatures were compared with the README statements, none lost a binder. One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) on a copy of the file: none of the 29 theorems closes; no padding.
- Numerical Checks recomputed in double precision: 22, all agreeing to the printed digits.
- The two copied definitions agree verbatim with a later Tau Ceti snapshot; they are absent at the pin (C02).
- Overlap check: read AsymptoticExpansions, OneParameterSemigroups (completed), SpecialFunctionsParabolicCylinder, SpecialFunctionsGamma, SecondKindIntegralEquations; nothing shared. Complete monotonicity and Bernstein–Widder are OneParameterSemigroups' (in Tau Ceti, cited); weakly singular Volterra equations with continuous data are SecondKindIntegralEquations §6.2; the explicit `L¹` resolvent of §5.2 is this roadmap's.

Source independence: 1 passage compared with 1 source (DLMF 10.46.3, a formula), none shared; largest share Diethelm, 33 of 79 locators in the layers; its text and contents were not read. By theorem numbers alone, Layers 1–2 ↔ Ch. 2, Layer 3 ↔ Ch. 3, Layer 4 ↔ Ch. 4, in an order the *Needs* lines 2.1→1.1, 3.1→2.1, 5.1→3.1 and 4.1 force; Layers 4–6 rest mainly on other sources. Not tested against the text.

Research link: the calculus of Caputo equations in Diethelm (2010) and the Mittag-Leffler theory of Gorenflo–Kilbas–Mainardi–Rogosin (2014); Pollard's theorem (1948) on `E_α(−x)`; used by fractional diffusion (Evangelista–Lenzi, 2018). Rests on the README's references and *Downstream consumers*.

## Not verifiable

- Diethelm (2010), Gorenflo–Kilbas–Mainardi–Rogosin (2014), Mathai–Haubold (2008): Springer, paywalled; every locator of the sampled targets 1.1–6.3 into them is unchecked against the text.
- Evangelista–Lenzi (2018) and Schilling–Song–Vondraček (2012): no legal copy found at the publishers' pages.
- Pollard (1948): the open page reached gave no text.
- The misprints the README reports in Gorenflo–Kilbas–Mainardi–Rogosin (4.4.1)–(4.4.3) and the conditions of (4.10.1): the mathematics of the corrected forms was recomputed (table above); what the book prints was not seen.
- DLMF print page 261: the online edition carries no page numbers.
- Whether a Tau Ceti newer than the pin already proves targets of Layer 1: only the pin is authoritative here.

## Source issues

- none

## For the human reviewers

- Not tested: Diethelm has the largest share of the locators (33 of 79); its text and table of contents could not be read, so wording and arrangement were not compared with it, nor with Gorenflo–Kilbas–Mainardi–Rogosin (28 locators).
- Licence: `README.md`, *Prior formalization*, names the author's own lean-CKMA (Apache 2.0 as stated there) as the starting point of §§1.1 and 4.1; I did not open that repository to compare declarations.
- Licence: `Suggested.lean` lines 60–79 copy two definitions and docstrings from Tau Ceti modules newer than the pin.

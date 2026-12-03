# Review of FractionalCalculusAndMittagLeffler (pull request #3470 at 421de60)

**Verdict:** needs changes

**Summary.** Changes are needed on one point of ownership; no mathematics was found false. The revision now lists the Laplace-transform predicate `HasLaplace` and the Laplace rule for derivatives as owned here, but ArithmeticDirichletSeriesPartII, on main, already owns both (§0.1 and §0.1a), with the identical definition and a more general derivative rule. The repaired route for the everywhere semigroup law is correct and the three new Checks recompute to the printed digits. There is one small correction and no format note; the questions for the humans are unchanged.

## R01 (P2) — `HasLaplace` and the Laplace rule for derivatives are listed as owned here, and ArithmeticDirichletSeriesPartII on main already owns both

An implementer of Layer 1 would define the predicate and prove the derivative rule a second time. *Scope and ownership* now reads "Owned here: the Riemann–Liouville integral `fractionalIntegral` and the Laplace-transform predicate `HasLaplace` (Conventions) …" and "… the Laplace rule for derivatives (Layer 1)" (lines 730–734), *From other roadmaps* says "None" (line 834), and the paragraph that used to say these are not restated here is gone.

On main, `TauCetiRoadmap/ArithmeticDirichletSeriesPartII/README.md` §0.1 (lines 123–186) defines `HasLaplace f s z μ` for `f : ℝ → E` with `NormedSpace ℝ E`, `SMul ℂ E` and the default measure `volume.restrict (Set.Ioi 0)`, as integrability of `t ↦ exp(−st) • f t` together with the value of the integral, and gives its API (uniqueness, congruence, linearity, dilation); its `Suggested.lean` line 52 has the definition with the same binders and the same body as line 79 here. Its §0.1a (lines 213–216) states `hasLaplace_deriv`: `f` continuous at `0` from the right, `HasDerivAt f (f' t) t` for every `t > 0`, `HasLaplace f s z` and `e^(−st) • f'` integrable give `HasLaplace f' s (s • z − f(0))`, for a complex Banach space and every complex `s`. The prose target of §1.3 here (lines 174–180) is the scalar case of that statement with the stronger hypothesis "continuous on `[0, ∞)`". The first new Check of Layer 1 (`1` has transform `1/s`, line 209) is also a Check of that §0.1.

The smallest change: move `HasLaplace` and the derivative rule from *Owned here* to *Not owned here*, citing ArithmeticDirichletSeriesPartII §0.1 and §0.1a; say in the Conventions bullet (line 100) that the predicate is the one of that §0.1; replace the prose target of §1.3 by the citation (the route of §3.3 and the *Needs* lines of §§1.3 and 3.3 then name §0.1a); and list the two sections under *From other roadmaps*. `Suggested.lean` may keep its local definition, since a roadmap's module cannot be imported and the headlines need the predicate; its docstring would say whose predicate it is. The pull-request description then changes with it: "Suppliers, on main: no roadmap is consumed", "five owned definitions (… `HasLaplace` …)" and "there is no double ownership" each describe the present head and would be wrong after the repair. ArithmeticDirichletSeriesPartII is on main, so the citation is in order.

## C01 — The complex power rule of §1.3 is the Complex Gamma–Laplace adapter of AnalyticNumberTheoryPartII §4.5c

The prose target "`HasLaplace (t ↦ t^(w−1)) s (Γ(w) s^(−w))` for `Re w > 0` and `Re s > 0`" (lines 170–173) states what `TauCetiRoadmap/AnalyticNumberTheoryPartII/README.md` §4.5c (line 215, on main) already owns: `∫₀^∞ t^(s−1) e^(−ct) dt = Γ(s) exp(−s Log c)` for `Re s > 0`, `Re c > 0`, absolutely convergent, with the principal logarithm, which is `Γ(w) s^(−w)` with Mathlib's `cpow`. ArithmeticDirichletSeriesPartII consumes it from there. Citing §4.5c in §1.3 and in *Not owned here*, and dropping the prose target and its route through the identity theorem, would leave one owner. This passage was not changed by the revision, so it does not block.

## Previous findings

The previous report had no finding; its two small corrections are accounted for here.

- C01 — partly repaired: the README no longer says "Tau Ceti's" or "discharged by that formalization", and the description states the relation to the later Tau Ceti; but "Owned here: … the Laplace-transform predicate `HasLaplace`" collides with a roadmap on main (R01).
- C02 — repaired: "at a fixed `x ∈ (0, T]`, Tonelli gives … in either case it is finite, so Fubini applies at that `x` … No continuity of `I^μ I^ν f` is used" (§1.1); §2.2 cites the everywhere law with `(m − α) + α = m ≥ 1`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 1.1 `fractionalIntegral_fractionalIntegral`, new route | `μ + ν ≥ 1`, `f ∈ L¹`; `‖f‖ ≤ M`; `μ = ν = 0.1`, `f = |u−1|^(−3/4)`, `x = 1` | `(x−u)^(μ+ν−1) ≤ x^(μ+ν−1)`; `∫₀^x (x−u)^(μ+ν−1) du = x^(μ+ν)/(μ+ν)`; exponent `−1.55`, divergent, excluded by the disjunction | holds; route complete |
| 2.2 left inverse, new route | `m = ⌊α⌋₊ + 1`, `α = 0.5`, `α = 2` | `m − α = 0.5`, `1 > 0`; `(m−α)+α = m ≥ 1`, so the everywhere law applies to integrable `f` | holds |
| Layer 1 Check, constant `1` | `s = 1.5 + 0.8i` | `|s|² = 2.89`; `1/s = 0.5190311419 − 0.2768166090i` | agrees |
| Layer 1 Check, `e^(t/2)` | `s = 1.5 + 0.8i` | `1/(1 + 0.8i) = (1 − 0.8i)/1.64 = 0.6097560976 − 0.4878048780i`; `Re s = 1.5 > 1/2` | agrees |
| Layer 1 negative control, `e^(2t)` | `s = 1.5 + 0.8i` | `1/(−0.5 + 0.8i) = (−0.5 − 0.8i)/0.89 = −0.5617977528 − 0.8988764045i`; modulus `e^(0.5t)`, not integrable | agrees |
| `HasLaplace`, definition (R01) | this file line 79 against ArithmeticDirichletSeriesPartII `Suggested.lean` line 52 | same binders `[NormedSpace ℝ E] [SMul ℂ E]`, same default measure, same conjunction | identical |
| 1.3 derivative rule (R01) | this README lines 174–176 against ArithmeticDirichletSeriesPartII §0.1a | here: continuous on `[0, ∞)`, scalar; there: right-continuous at `0`, Banach-valued; same conclusion `s F − f(0)` | special case of §0.1a |
| 1.3 complex power rule (C01) | AnalyticNumberTheoryPartII §4.5c with `s := w`, `c := s` | `Γ(w) exp(−w Log s) = Γ(w) s^(−w)` for `Re w, Re s > 0` | same statement |

The rows of the previous review for the untouched statements stand as in that review, of `85089bf`; no Lean statement changed (only two docstrings, two section names and the module docstring).

- Source locators checked against the text: 0 in the changed passages (the changed routes cite Diethelm only, which cannot be read; the new Checks cite no source).
- Library declarations: neither pinned library has `fractionalIntegral` or `HasLaplace` (searched the pinned Mathlib and Tau Ceti trees), so the two local definitions do not duplicate the pins.
- Cross-roadmap citations resolved on main: ArithmeticDirichletSeriesPartII §0.1, §0.1a, its `Suggested.lean` line 52 and its supplier contract for AnalyticNumberTheoryPartII §4.5c; AnalyticNumberTheoryPartII §4.5c (line 215); AsymptoticExpansions §9.3 (writes `I^μ` as a formula, declares no definition of it).
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 29 `sorry` warnings, the output of its `#check` lines and nothing else; no `set_option`, no `lemma`, no sorried definition.
- Headlines and padding: no theorem statement changed since `85089bf`, so the previous probe stands.
- Overlap check: read AsymptoticExpansions, OneParameterSemigroups, SpecialFunctionsAiry, and, by object, ArithmeticDirichletSeriesPartII and AnalyticNumberTheoryPartII; `HasLaplace` and the Laplace rule for derivatives: ArithmeticDirichletSeriesPartII §§0.1, 0.1a; the complex Gamma–Laplace integral: AnalyticNumberTheoryPartII §4.5c; `fractionalIntegral`, the two derivatives and `E_{α,β}`: this roadmap.

Source independence: changed passages only; 3 passages compared (the route of §1.1, the route of §2.2, the three new Checks) with ArithmeticDirichletSeriesPartII §0.1 and the open texts of the previous review, none shared beyond formulas; largest share Diethelm, 33 of 74 locators, text not read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Caputo calculus and linear fractional equations of Diethelm (2010); Mittag-Leffler theory of Gorenflo–Kilbas–Mainardi–Rogosin (2014); Pollard's theorem (1948), with Schneider's two-parameter extension as quoted by Gorenflo–Mainardi (arXiv:0805.3823); used in fractional diffusion (Evangelista–Lenzi, 2018). Rests on the README's references and *Downstream consumers*, and on arXiv:0805.3823.

## Not verifiable

- Diethelm (2010), Theorem 2.2 with its proof (pp. 14–15) and Theorem 2.14 (p. 30), cited by the changed routes of §§1.1 and 2.2: paywalled, recorded as uncertified; the mathematics was re-derived instead (table).
- The other items of the previous review stand: Gorenflo–Kilbas–Mainardi–Rogosin, Mathai–Haubold, Pollard (1948), Evangelista–Lenzi and Schilling–Song–Vondraček could not be read legally.

## Source issues

- none

## For the human reviewers

- Not tested: Diethelm has the largest share of the locators (33 of 74); its text could not be read, so wording was not compared with it, nor with Gorenflo–Kilbas–Mainardi–Rogosin (27 locators). Only Diethelm's chapter list was compared.
- Licence: `README.md`, *Prior formalization*, names the author's lean-CKMA (Apache 2.0 as stated there, commit f2c08ab) as the starting point of §§1.1 and 4.1; that repository was not opened to compare declarations.
- Licence: `Suggested.lean` lines 63–81 define `fractionalIntegral` and `HasLaplace` with the bodies that, by the pull-request description, Tau Ceti has after the pin (the project's own library); the docstrings no longer say so.

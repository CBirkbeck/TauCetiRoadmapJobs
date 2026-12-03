# Review of FractionalCalculusAndMittagLeffler (pull request #3470 at c2cfbb2)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired: the Laplace-transform predicate and the transform of a derivative are now cited from ArithmeticDirichletSeriesPartII §§0.1–0.1a, and the complex power rule from AnalyticNumberTheoryPartII §4.5c, each matching the supplier's statement on main, and the three routes that use them (§§1.3, 3.3, 4.3) go through with the supplier's hypotheses. There are no small corrections and no format notes; the questions for the humans are those of the previous review.

## Previous findings

- R01 — repaired: "ArithmeticDirichletSeriesPartII §0.1 owns the Laplace-transform predicate `HasLaplace` with its API, and §0.1a the transform of a derivative; this roadmap uses the predicate (a verbatim local copy in `Suggested.lean`)"; the prose target of §1.3 is gone and §3.3 cites §0.1a.
- C01 — repaired: "Consumed, not restated: the complex power rule … is AnalyticNumberTheoryPartII §4.5c (there `Γ(w) exp(−w Log s)`, which is `Γ(w) s^(−w)` with Mathlib's principal `cpow`)"; the route through the identity theorem is dropped.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §1.3 consumed complex power rule against AnalyticNumberTheoryPartII §4.5c | `w = 0.4`, `s = 1.5 + 0.8i`; `w = 0.7 + 0.9i`, same `s` | `Γ(w) exp(−w Log s) = Γ(w) s^(−w) = 1.7596195996 − 0.3493395305i`, quadrature `1.7596195996 − 0.3493395305i`; complex `w`: both `0.0591591279 − 0.6299630532i` | same statement; agrees |
| §1.3 route, transform of the kernel `t^(α−1)/Γ(α)` | `α = 0.4`, `s = 1.5 + 0.8i` | §4.5c at `w = α` divided by `Γ(α)`: `s^(−0.4) = 0.7932790969 − 0.1574907141i` | route's input is the cited statement |
| §1.3 consumed rule for derivatives against ArithmeticDirichletSeriesPartII §0.1a | `f = cos`, `s = 1.5 + 0.8i` | `𝓛[cos] = 0.4641229389 − 0.1202663040i`; `s 𝓛[cos] − 1 = −0.2076025485 + 0.1908988952i = 𝓛[−sin]` | hypotheses as §0.1a; agrees |
| §3.3 `hasLaplace_caputoDeriv`, new route (§0.1a applied to `f^(k)`, `k < m`) | `α = 1.6`, `m = 2`, `f = cos`, `s = 1.5 + 0.8i` | step 2: `s 𝓛[−sin] − 0 = −0.4641229389 + 0.1202663040i = 𝓛[−cos]`; `s^(−0.4) 𝓛[f″] = −0.3492381997 + 0.1684997980i = s^1.6 F − s^0.6` | route complete; equals the Check's value |
| §3.3 route, hypotheses of §0.1a at each step | `k < m`, `Re s > max(0, σ)`, `t > 0` | `|e^(−st) f^(j)| = e^(−t Re s) |f^(j)| ≤ e^(−σt) |f^(j)|`; `f^(k)` continuous on `[0, ∞)`, derivative `f^(k+1)` on `(0, ∞)`; `HasLaplace f^(k)` by induction from `F` | all four hypotheses hold |
| §4.3 route, termwise with §4.5c | `w = αk + β`, `Re β > 0`, `α > 0` | `Re w = αk + Re β > 0` for every `k ≥ 0`, so §4.5c applies to each term; sum `∑ λ^k s^(−αk−β)` geometric since `|λ| < |s|^α` | holds |
| `HasLaplace`, local copy | `Suggested.lean` line 84 against ArithmeticDirichletSeriesPartII `Suggested.lean` line 52 | same binders `[NormedSpace ℝ E] [SMul ℂ E]`, same default measure, same conjunction; namespaces differ, so no shared qualified name | identical body |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `421de60`; no Lean statement changed (the module docstring, one definition's docstring and three `#check` lines).

- Source locators checked against the text: 0 in the changed passages (they add citations of two roadmaps on main and remove Diethelm's Example D.1 (b) and Theorem D.11 (d); no source locator is added).
- Cross-roadmap citations resolved on main: ArithmeticDirichletSeriesPartII §0.1 (README lines 123–185), §0.1a (lines 187–216, `hasLaplace_deriv`: right-continuous at `0`, `HasDerivAt` on `t > 0`, complex Banach `E`, every complex `s`); AnalyticNumberTheoryPartII §4.5c (line 215: `Re s > 0`, `Re c > 0`, principal logarithm, integrable majorant). The link anchor of the first resolves to its heading 0.1.
- Supplier order: both suppliers are on main and earlier in the merge order; no open pull request changes either. Dependency check: `depcheck: 34 roadmaps, 259 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 29 `sorry` warnings, the output of its `#check` lines and nothing else; no `set_option`, no `lemma`, no sorried definition. The three removed `#check` lines pinned declarations the README no longer uses.
- Headlines and padding: no theorem statement changed since `85089bf`, so the earlier probe stands.
- The pull request's text: the description names the two suppliers with their sections, the local copy, four owned definitions and 29 headlines, as the head has them.
- Overlap check: read AsymptoticExpansions, OneParameterSemigroups, SpecialFunctionsAiry, and, by object, ArithmeticDirichletSeriesPartII and AnalyticNumberTheoryPartII; `HasLaplace` and the transform of a derivative: ArithmeticDirichletSeriesPartII §§0.1, 0.1a (cited here); the complex Gamma–Laplace integral: AnalyticNumberTheoryPartII §4.5c (cited here); `fractionalIntegral`, the two derivatives and `E_{α,β}`: this roadmap.

Source independence: changed passages only; 5 passages compared (the consumed-rules bullet of §1.3, the route of §3.3, the route of §4.3, the two new supplier contracts) with ArithmeticDirichletSeriesPartII §§0.1–0.1a and AnalyticNumberTheoryPartII §4.5c, none shared beyond formulas and the statement of the predicate; largest share Diethelm, 31 of 72 locators (the previous count less the two removed), text not read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Caputo calculus and linear fractional equations of Diethelm (2010); Mittag-Leffler theory of Gorenflo–Kilbas–Mainardi–Rogosin (2014); Pollard's theorem (1948), with Schneider's two-parameter extension as quoted by Gorenflo–Mainardi (arXiv:0805.3823); used in fractional diffusion (Evangelista–Lenzi, 2018). Rests on the README's references and *Downstream consumers*, and on arXiv:0805.3823.

## Not verifiable

- Diethelm (2010), Theorem 7.1 (p. 134), cited by the unchanged headlines of §§1.3 and 3.3 whose routes changed: paywalled, recorded as uncertified; the routes were recomputed instead (table).
- The other items of the previous reviews stand: Gorenflo–Kilbas–Mainardi–Rogosin, Mathai–Haubold, Pollard (1948; the cached text is a refusal page of the host), Evangelista–Lenzi and Schilling–Song–Vondraček could not be read legally.

## Source issues

- none

## For the human reviewers

- Not tested: Diethelm has the largest share of the locators (31 of 72, the previous count less the two removed); its text could not be read, so wording was not compared with it, nor with Gorenflo–Kilbas–Mainardi–Rogosin (27 locators). Only Diethelm's chapter list was compared.
- Licence: `README.md`, *Prior formalization*, names the author's lean-CKMA (Apache 2.0 as stated there, commit f2c08ab) as the starting point of §§1.1 and 4.1; that repository was not opened to compare declarations.
- Licence: `Suggested.lean` defines `fractionalIntegral` and `HasLaplace` with the bodies that, by the pull-request description, Tau Ceti has after the pin (the project's own library); `HasLaplace` is now marked as a copy of ArithmeticDirichletSeriesPartII §0.1.

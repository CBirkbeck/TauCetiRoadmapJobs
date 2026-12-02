# Review of SpecialFunctionsBessel (pull request #3436 at 5e626c9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `a650241`. Accepted: the one changed statement, Schläfli's integral for `Y_ν` in `Suggested.lean`, now reads as DLMF 10.9.7 term by term; it was read against the source, against the README's 5.1 and against AnalyticNumberTheoryPartI §3.23b, and recomputed at six pairs `(ν, z)`, and the description's claim that the earlier parse had the same value was confirmed. There is no finding and no small correction; one format note concerns untouched text. Nothing is left for a human to decide.

## N01 — Untouched text: three decimals in the Checks of 10.6 are rounded but end in an ellipsis

In the Checks of 10.6 (`TauCetiRoadmap/SpecialFunctionsBessel/README.md`, lines 1295–1296), `6.31235…` (a zero), `6.31236…` and `9.44447…` (the expansion) are roundings of `6.3123495`, `6.3123554` and `9.4444653`, the values the earlier review computed, not their leading digits. Truncating (`6.31234…`, `6.31235…`, `9.44446…`) or dropping the ellipses would settle it. This pull request did not write these lines; it is a remark for a separate one.

## Previous findings

- The previous review (of another pull request, at `862c486`) had no finding and no small correction.
- N01 of that review — not repaired, in untouched text the change does not affect: "`6.31235…`, `9.44446…`; the corrected expansion at `m = 1, 2, 3` gives `3.19708…`, `6.31236…`, `9.44447…`". Carried above as N01.

## Verified sound

Values computed in double precision (power series for `J_{±ν}` with DLMF 10.2.3 off the integers, tabulated `Y_0(1)`, `Y_1(2.5)` at the integers; Simpson's rule for the integrals). `A` and `B` are the first and second integrals of 10.9.7.

| Statement | Instances | Left side | Right side | Result |
|---|---|---|---|---|
| `besselY_eq_schlafli` at the head: `Y_ν(z) = A/π − B/π` | `(ν, z) = (0.5, 1+i)`, `(0.3, 0.4−2i)`, `(−2.5, 3)` | `−0.2628946386+0.8270501820i`; `−0.4466622095−2.1261313485i`; `0.4127100322` | the same to 14 digits | agree |
| the same, further orders | `(1.7, 2+0.5i)`, `(0, 1)`, `(1, 2.5)` | `−0.4792471467+0.2494427470i`; `0.0882569642`; `0.1459181380` | the same to 13 digits | agree, integer orders included |
| Parse at the merge base: `π⁻¹ ∫₀^π (sin(…) − B/π) dθ` | the same six pairs | equal to the head's value to 13 digits | `A/π − π⁻¹·π·B/π` | same value, as the description says; the formula was not 10.9.7 as printed |
| Head parse is two separate terms | `(0.5, 1+i)` | `A/π = −0.0803111210+0.6570148357i` | `B/π = 0.1825835176−0.1700353463i` | elaborated type shows `((↑π)⁻¹ * ∫ θ in 0..π, …) - (↑π)⁻¹ * ∫ t in Ioi 0, …` |
| Hypothesis `0 < z.re` against the source's `|ph z| < π/2` | `z = 0`, `z = i`, `Re z < 0` | excluded by `0 < z.re` | excluded by the source's condition | same domain; the second integrand grows for `Re z < 0` |
| README 5.1, "The right side of 10.9.7 is that roadmap's definition of `Y_ν` on `Re z > 0`" | AnalyticNumberTheoryPartI §3.23b on main | `π⁻¹∫₀^π sin(z sin θ − νθ)dθ − π⁻¹∫₀^∞[e^{νt} + cos(πν)e^{−νt}]e^{−z sinh t}dt` | the Lean right side at the head | the same expression |

- Source locators checked against the text: 1 (DLMF 10.9.7 with its condition, `DLMF-10.9` lines 350–354; 10.9.6 at lines 313–317 read beside it). Of the seeded sample only 5.1 touches the changed passage.
- Library declarations opened at the pin: the interval-integral and set-integral notations (`Mathlib/MeasureTheory/Integral/IntervalIntegral/Basic.lean` line 664, `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean` line 177): the body is parsed at precedence 60, so it takes a following `-` and `*` but not `=`. No `besselY` or Schläfli integral exists in the pinned Mathlib or Tau Ceti.
- Other integrals of `Suggested.lean` read for the same pattern: 19 occurrences; each is parenthesized, ends its term, or is followed only by `=`. None has a trailing `+` or `-` term.
- Cross-roadmap citations resolved: AnalyticNumberTheoryPartI §3.23b (main, its README line 2613); SpecialFunctionsStruve cites 5.1 for Schläfli's integral of `Y_ν` and is unaffected, the value being unchanged.
- README at the merge base against the head: identical (the diff touches `Suggested.lean` only); no layer or item removed or retitled.
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Nothing changed outside the folder. The automatic checks all passed.
- Elaboration of `TauCetiRoadmap/SpecialFunctionsBessel/Suggested.lean`: 50 warnings, all "declaration uses `sorry`", no error. The elaborated type of the changed theorem was compared with the README's 5.1 statement: it agrees. The one-tactic probe was decided by reading: the statement equates a series-defined function with two integrals and cannot close by `simp` or `rfl`.
- Pull request text read against the head: the section (5.1), the declaration name, "Only this line of `Suggested.lean` changes" and the unchanged value all agree with it.

Overlap check: read SpecialFunctionsConfluent, SpecialFunctionsStruve, SpecialFunctionsAiry (main, their scope sections) and AnalyticNumberTheoryPartI §3.23b; one shared object, the Schläfli form of `Y_ν` on `Re z > 0`: AnalyticNumberTheoryPartI §3.23b owns it as a definition, this roadmap owns the agreement with its `besselY` (5.1) and cites §3.23b; SpecialFunctionsStruve consumes 5.1.

Source independence: changed passages only; 1 passage (a formula, which the mathematics forces) compared with 1 source (DLMF §10.9), none shared; largest share DLMF, about 725 of 990 locators as counted in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: 10.3 states the Lorch–Szegő higher monotonicity of zero differences (Andrews–Askey–Roy 1999, Theorem 4.15.1); 6.3 and 9.1 rest on Olver's (1974) error-bound theory; AnalyticNumberTheoryPartI and SpecialFunctionsStruve consume the Bessel kernels and Schläfli's integrals. Rests on the README's sources and the cited roadmaps.

## Not verifiable

- The description's sentence that a maintainer's review of another pull request found this pattern: that review was not read; nothing in the folder depends on it.
- The books cited in the Sources paragraph of 5.1 for Schläfli's integrals (Lebedev, Temme) were not read; the change adds no locator into them.

## Source issues

- none

## For the human reviewers

- none

# Review of AsymptoticExpansions (pull request #3508 at 67cde3d)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 2 lines changed since `44509cf`. The one finding of the previous review, the Taylor remainder bound in the route of the quadratic phase (6.3), is repaired: the bound now carries the factor `(‖Q⁻¹‖/2)^k` and was recomputed on three instances. The description now names the two roadmaps in open pull requests that the boundary bullet of 4.4a points at. One small correction on untouched text is carried over and does not block; there is no format note. One fact about overlap and one untested source are left for the human reviewers.

## C01 — Untouched text: the Mathlib supplier contract says the layers' Laplace integrand has "exactly" the shape of the Mathlib pull request's `laplace`, but the two differ by `neg_mul`

Carried from the two previous reviews; the passage is unchanged and this pull request does not affect it. In `## Exact supplier contracts`, under "From Mathlib", `laplace` is quoted with the integrand `Complex.exp ((−s) * t) • f t`, and the next sentence says the layers write their integrals "in exactly this shape, `∫ t in Ioi 0, cexp (−(z * t)) • q t`", so that adopting the API is "a rewrite by definition". An earlier probe at the pins: `rfl` between the two integrals times out, `simp only [neg_mul]` closes the goal. A wording that would be right: "… in this shape up to `neg_mul`, so that adopting that API when it lands is one rewrite." This belongs in a separate pull request.

## Previous findings

- R01 — repaired: the route of 6.3 now reads "with remainder bounded by `(‖Q⁻¹‖/2)^k |ξ|^{2k} λ^{−k}/k!`". On the previous counterexample (`Q = (1/10)`, `λ = 1`, `k = 1`, `ξ = 0.1`) the remainder is `0.049995` against the bound `0.05`. No new problem introduced.
- The previous C01 (the description did not say that the boundary bullet names two roadmaps in open pull requests) is repaired in the description: it now says that BorelSummabilityAndResurgence §4.2 and FractionalCalculusAndMittagLeffler §1.3 are named only to draw the boundary and nothing is consumed from them. The previous C02 is not repaired and is C01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 6.3 route, Taylor remainder of `e^{iθ}`, `θ = −ξᵀQ⁻¹ξ/(2λ)` | `Q = (1/10)`, `λ = 1`, `ξ = 0.1`, `k = 1, 2` | remainders `0.0499948`, `0.00124991`; new bound `0.05`, `0.00125` (old bound at `k = 1`: `0.01`) | holds, sharp to 4 digits | none |
| same, indefinite `Q` | `Q = diag(1/10, −1/4)`, `ξ = (0.3, −0.2)`, `λ = 2`, `‖Q⁻¹‖ = 10`, `k = 1, 2, 3` | remainders `0.18474`, `0.017096`, `0.0010546`; new bound `0.325`, `0.052813`, `0.0057214`; old bound `0.065`, `0.0021125`, `0.0000458` | new bound holds, old fails at each `k` | none |
| same, derivation | `|θ| ≤ ‖Q⁻¹‖ |ξ|²/(2λ)`, operator norm for the Euclidean `|ξ|` of the `EuclideanSpace` the route moves to | `|θ|^k/k! ≤ (‖Q⁻¹‖/2)^k |ξ|^{2k} λ^{−k}/k!` | sentence true | none |
| 6.3 `isBigO_integral_fresnel_quadratic_sub` (cited by the changed sentence) | constant `(‖Q⁻¹‖/2)^k/k!` depends on `Q`, `k` only, not on `λ` | `∫ |ξ|^{2k} |û| dξ` finite for Schwartz `u`; remainder `O(λ^{−m/2−k})` | statement consistent with the route | none |

The rows of the previous review for the untouched statements (4.4a, 5.6–5.9, 6.3–6.5 and the scope paragraph) stand as in the previous review, of `44509cf`.

- Change since `44509cf`: one README line (the route of 6.3); `Suggested.lean` unchanged; nothing changed outside the folder. The seeded sample has no target in the changed passage (6.1 is untouched and does not cite it).
- Source locators checked against the text: 0 new; the changed sentence carries no locator and changes none.
- Library declarations opened at the pins: 0 new; the changed sentence names none.
- Cross-roadmap citations resolved: the citation scan finds none missing; the two Lean names it reports (`Asymptotics.HasAsymptoticExpansion`, `Asymptotics.IsAsymptoticScale`) are in untouched text describing a Mathlib pull request, passed by the previous review.
- Overlap facts: no id cited here is dropped by an open pull request, no id is defined only by an open revision, and this pull request drops no id. Of the two other open pull requests that change this README, one merges cleanly; the other conflicts with this branch only in two other roadmaps' READMEs, which this pull request does not change.
- Dependency check: `depcheck: 22 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AsymptoticExpansions/Suggested.lean` gives 48 `sorry` warnings, no error and no other warning.
- Pull request text: the title and the counts (9 theorems, 3 definitions, 39 → 48 `sorry`, 44 `#check`s) agree with the head; the description now states the two pointers into open pull requests; the one-line repair changes nothing the description describes.

Overlap check: read TurningPointsAndUniformAiryExpansions, PositivityOfDirichletSeriesWithKernels, BorelSummabilityAndResurgence, FractionalCalculusAndMittagLeffler, SpecialFunctionsAiry, ArithmeticDirichletSeriesPartII and AnalyticNumberTheoryPartIII in the previous review; the change touches no owned object, so its result stands: Lerch's theorem and the Laplace convolution theorem for functions, and stationary phase for real phases on `ℝ^m` with the full expansion, are owned here; `HasLaplace` and the derivative rule by ArithmeticDirichletSeriesPartII; pointwise inversion by AnalyticNumberTheoryPartIII; holomorphic phases on `ℂ^n` by PositivityOfDirichletSeriesWithKernels §8.1.

Source independence: changed passages only; 1 passage compared (the remainder bound, a formula the mathematics forces) with 0 texts, since Hörmander's volume, the source of 6.3, is not readable; largest share in the pull request's passages Hörmander, 18 of 52 source mentions; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: 5.9 and 6.3–6.5 are the Laplace and stationary-phase theorems of Wong 1989 (Ch. IX) and Hörmander 1983 (Theorems 7.7.1–7.7.6), in the form Zworski 2012 uses for semiclassical analysis; PositivityOfDirichletSeriesWithKernels §8.1 and QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §1.3 use neighbouring forms. Rests on the README's references and those roadmaps' text.

## Not verifiable

- Hörmander, *The Analysis of Linear Partial Differential Operators I* (Lemma 7.7.3, the source of the changed route, and the other locators of 5.6–6.5): paywalled; no legal copy. The bound was checked as mathematics.
- Wong, Zworski, Grigis–Sjöstrand, Arendt–Batty–Hieber–Neubrander and Cohen: as in the previous review (paywalled, or the author's page returned no file); none is cited by the changed sentence.

Automatic checks set aside as false positives: the scan for TeX-only syntax reported 19 hits on README lines 882–883, 1084–1085 and 1098–1099; all are inside fenced `text` blocks that are indented under a list item, where `^{…}` and `_{…}` are allowed.

## Source issues

- none

## For the human reviewers

- Not tested: Hörmander's volume has the largest share of the locators in this pull request's passages (18 of 52 mentions) and its text could not be read; the wording of 5.6–5.9 and 6.3–6.5 was not compared with it.
- Scope: after this change two roadmaps on `main` each plan a proof of Hörmander's Theorem 7.7.5: PositivityOfDirichletSeriesWithKernels §8.1(c) and 6.4 here. The scope paragraph of this README states that neither contains the other.

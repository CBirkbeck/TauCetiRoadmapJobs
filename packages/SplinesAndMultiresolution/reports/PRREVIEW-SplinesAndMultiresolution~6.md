# Review of SplinesAndMultiresolution (pull request #3317 at 0b2bb32)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no finding, and the three sentences changed since `3cb0799` are each true as now written. I recomputed the `N`-th wavelet moments (`−√3/8 ≈ −0.2165` for the printed `N = 2` mask, `+0.2165` for its reversal, `−0.2965` for `N = 3` in either orientation), the Hölder threshold (`N = 5`, exponents below `0.0376`), and opened the cited prior formalization at its commit to confirm its Schoenberg–Whitney statement. No small corrections and no format notes; the two source sentences that no legal copy lets anyone check stay with the human reviewers.

## Questions for the author

- §4.3 says Stoer–Bulirsch's theorem (2.4.3.3) "bounds the cases `k ≤ 2` by constants `c_k ≤ 2` independent of the partition and puts the factor `K` only in the case `k = 3`". Is that the displayed inequality, or does the display carry `K` for all `k`, with the `K`-free bounds only in the proof? The stated inequality of §4.3 is unaffected. I could not open the book: no legal copy was found.
- §6.3 says [C, Thm 2.10.1, (2.10.14), p. 104] "is stated for the whole family with no restriction on `N`". I could not open the book to confirm it, for the same reason; the case `N = 1` is true independently (previous review).

## Previous findings

- The previous report (of `3cb0799`) had no finding, no small correction and no format note; its two questions are carried above, since the passages they concern are unchanged.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 6.2 Check, `N`-th moment of `ψ = ∑ (−1)ⁿ h_{1−n} φ(2·−n)`, `N = 2` | printed mask `(1+√3, 3+√3, 3−√3, 1−√3)/4`; its reversal | `∫x²ψ = (1/8)∑ gₙ n² = (4h₃ − h₂ − h₀)/8`: printed `−√3/8 = −0.21651`; reversed `+√3/8 = +0.21651` | README `−0.2165` / `0.2165`: agree | none |
| 6.2 Check, `N = 3` | extremal-phase mask `(0.4705, 1.1411, 0.6504, −0.1909, −0.1208, 0.0498)` and reversal; `∑h = 2`, `∑h² = 2` | `(1/16)∑ gₙ n³ = −0.29646` for both; reversal multiplies the `N`-th moment by `(−1)^{N+1}`, so sign flips at `N = 2` only | README `−0.2965`, unqualified: correct | none |
| 6.3 Check and `daubechiesScaling_holderWith` (`0 < μ < 1`, `μ + 1 < N(1 − ½log₂3)`) | `N = 1, …, 6` | bounds `0.2075, 0.4150, 0.6226, 0.8301, 1.0376, 1.2451`; `N = 4`: `μ < −0.17`, none; `N = 5`: `0 < μ < 0.0376` | first nonempty range at `N = 5`, as the README now says; Lean hypothesis is the same inequality | none |
| 3.3 `det_bSpline_collocation_ne_zero_iff` against the prior formalization's statement (changed sentence) | lean-NASC at 609a366, `NASC/SplinesAndKernels.lean`, `NASC.det_bSpline_collocation_ne_zero_iff` | there: `Monotone t`, `StrictMono x`, `det ≠ 0 ↔ ∀ i, bSpline t m i (x i) ≠ 0`, no `t_r < t_{r+k+1}`, body `sorry`; here: identical shape | "same criterion, without the source hypothesis, with `sorry`": true | none |

The rows for the untouched statements stand as in the previous review, of `3cb0799`.

- Source locators checked against the text: 0 (the changed passages add or change no locator; S, DL, SB, C, D98 have no legal copy).
- Prior formalization opened at its commit: the five declarations named in "Prior formalization" exist; the file's three `sorry` are in the Schoenberg–Whitney statement and in two kernel theorems the README does not name; the repository's licence file is Apache-2.0.
- Library declarations: none new; `Suggested.lean` is unchanged since `4095616`.
- Cross-roadmap citations: none added or changed; none unresolved.
- Dependency check: `depcheck: 52 roadmaps, 231 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 42 `sorry` warnings, no error, no other warning; one `import Mathlib` and two `TauCeti.*` imports, no `set_option`.
- Pull request text against this head: the description's sentences on Schoenberg–Whitney ("not needed"; "its Schoenberg–Whitney statement is `sorry`"), its counts and its suppliers agree with the head; the change is three sentences of Checks and commentary. Files changed outside the folder: none.
- Automatic checks: all passed.

Overlap check: read SplineApproximationAndTotalPositivity, PositiveOperatorsAndMuntzTheorems (open), ClassicalApproximationSpaces, ApproximationSpaces, ChebyshevSeriesAndRationalApproximation (main); SplineApproximationAndTotalPositivity is a consumer (it cites §§1.1–4.2 here and owns knot insertion, total positivity, variation diminution and quasi-interpolants, which this README lists under "Beyond this roadmap"); dyadic B-spline basis: ClassicalApproximationSpaces CA-E03, cited; Hilbert-basis `n`-term spaces: ApproximationSpaces AS-A13, cited; nothing else shared.

Source independence: changed passages only; 3 passages compared with 0 sources (two are computed Checks, one describes the author's own repository, which was opened); largest share DL, 20 of 83 locators as counted earlier; contents not compared with DL (no layer added, removed or reordered, and no legal copy).

Research link: Layers 5–7 supply the abstract Jackson, Bernstein and thresholding theorems that wavelet characterizations of Besov spaces and `n`-term wavelet approximation in `Lᵖ(ℝ^d)` (DeVore 1998; Cohen 2003; Temlyakov's property) rest on; rests on the README's "Downstream consumers" and "Beyond this roadmap", no source read.

## Not verifiable

- [SB, (2.4.3.3), p. 109]: where the theorem places the factor `K`; no legal copy found.
- [C, Thm 2.10.1, (2.10.14), p. 104]: that the theorem has no restriction on `N`; no legal copy found.
- [DL, Ch. 4, (f), p. 120] for continuity in the nodes: no legal copy, as in the previous reviews.

## Source issues

- none

## For the human reviewers

- **Not tested.** None of the five cited texts (S, DL, SB, C, D98) could be read legally; no locator, no wording and no table of contents was compared. DL has the largest share, 20 of 83 locators.
- **Not tested.** §4.3 describes the displayed inequality of SB (2.4.3.3), p. 109, as `K`-free for `k ≤ 2`; someone holding the book can confirm whether the display or only the proof is `K`-free.
- **Not tested.** §6.3 says Cohen's Thm 2.10.1, p. 104, has no restriction on `N`; someone holding the book can confirm it.
- **Scope.** ClassicalApproximationSpaces on main says in its scope that it owns dyadic splines and B-splines; this roadmap owns B-splines on arbitrary knots and cites CA-E03 as the dyadic instance (README, "Not owned").
- **Licence.** `det_bSpline_collocation_ne_zero_iff` and `sum_bSpline_eq_one` in `TauCetiRoadmap/SplinesAndMultiresolution/Suggested.lean` share name and statement shape with the pull request author's own lean-NASC (Apache-2.0 licence file at commit 609a366, `NASC/SplinesAndKernels.lean`); the README's "Prior formalization" discloses it.

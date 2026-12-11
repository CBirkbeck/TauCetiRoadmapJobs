# Review of AnalyticNumberTheoryPartIII (pull request #3027 at a918dfc)

**Verdict:** accepted

**Summary.** Accepted with no findings. This is an incremental re-review of the 137 lines changed since `7633b39`: all of them come from merging main, which brought the inversion at a Dini point into 7.3 (two paragraphs, three Checks, two Lean statements, one reference) and the generated progress files; the pull request's own change to this folder against main is still §8.2a and the docstring sentence, 76 lines. The new statements of 7.3 were recomputed and hold, the file elaborates, and the description's two sentences on this folder agree with the head. One format note (Robinson's page) is carried, not blocking; one licence question remains for the human reviewers.

## N01 — Give Robinson's page

8.2a (line 543) and the References (line 1776) cite `robinson1944` as "the theorem of its title". The paper states the classical theorem only in its opening paragraph, p. 795 (`robinson1944` line 11); "p. 795" would be the exact locator.

## Previous findings

- none: the previous report (of `7633b39`) raised no finding (no R01).
- Its format note N01 — not repaired: line 543 still reads "the theorem of its title"; carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (left vs right) | Result | Change |
|---|---|---|---|---|
| 7.3, Fourier inversion at a Dini point | route recomputed; `h = 0` | truncated integral `= ∫ h(u₀−v) sin(2πRv)/(πv) dv`; constant part `h(u₀)(2/π)I(2πRδ) → h(u₀)·(2/π)(π/2)`; `h = 0`: `0 → 0` | holds | none |
| 7.3, Laplace form at a Dini point, `tendsto_truncated_laplaceInv_of_dini` | `g = e^{−|u|}`, `c = 0`, `u₀ = 0`; reduction to the Fourier form | `G(iy) = 2/(1+y²)`; `(2π)⁻¹ ∫ 2/(1+y²) dy = 1 = g(0)`; quotient `(e^{−|v|}−1)/v` bounded. `G(c+iy) = 𝓕h(y/2π)`, limit `e^{cu₀}h(u₀) = g(u₀)` | holds; Lean signature equals the README statement | none |
| 7.3, Mellin form at a Dini point, `tendsto_truncated_mellinInv_of_dini` | `f = 1_(0,1]`, `x₀ = 1` (negative control); substitution `t = e^{−u}` | quotient `1/(t−1)` on `(1, 1+δ)`, not integrable: hypothesis fails, and the bounded-variation form gives `1/2 ≠ f(1) = 1`. `x₀^{−(σ+iy)} = e^{(σ+iy)u₀}` at `u₀ = −log x₀`; `t − x₀ = x₀(e^v − 1) ~ x₀v` | holds; consistent with the Perron Check | none |
| Check: Dini does not imply bounded variation | `f = (t−1) sin(1/(t−1))` | quotient `sin(1/(t−1))`, bounded by 1; extrema at `t−1 ≈ 1/(nπ)` of size `≈ 1/(nπ)`, `Σ 1/n = ∞` | true | none |
| Check: bounded variation does not imply Dini | `f = 1/log(1/|t−1|)` | monotone on each side, value `1/log 2` at `|t−1| = 1/2`; `∫_0^{1/2} dv/(v log(1/v)) = ∫_{log 2}^∞ dw/w = ∞` | true | none |
| Description: "gains §8.2a … loses or renumbers no section and gains no supplier" | folder diff against main at this head | 68 insertions, 8 deletions; headings: 1 added (8.2a, line 535), 0 removed; 0 Lean declarations added or removed against main | true | none |

The rows for the untouched statements stand as in the previous review, of `7633b39`.

- The change since `7633b39`: README +51 −5, `Suggested.lean` +29 −1, all identical to main's text (the diff of the folder against main is unchanged: 8.2a, five sentences that mention it, the `ToeplitzOperators §1.2` citation, two reference lines, one docstring sentence). No layer added, removed or reordered.
- Seeded sample in the changed passages: 7.3. Its new source `pntplus-laplaceinversion` was opened at commit `88fda43`: `laplaceTransformBilateral` (line 32) and `laplaceIntegralCpowTrunc_tendsto_of_integrable_local_quotient` (line 459) exist, the latter in the variable `x` with limit `f(log x)` and the Dini quotient formed from `e^{−σu}f(u)`, as the README says.
- Library declarations opened at the pins: 1 (`Real.zero_at_infty_fourier`, `Mathlib/Analysis/Fourier/RiemannLebesgueLemma.lean`, for functions into a complete normed complex space, as the Fourier form needs).
- Cross-roadmap citations: the changed passages cite no other roadmap (the *Needs* line of 7.3 names 7.1, 7.2, Mathlib and Tau Ceti only), so there is no citation table. The inbound citations of the other folders still resolve: 8.1, 8.2, 8.2a, 8.3, 9.2 at lines 382, 508, 535, 581, 665.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 129 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. Against main the pull request changes no file outside the roadmap folders (132 files, all under `TauCetiRoadmap/`).
- Elaboration of `Suggested.lean`: 29 "declaration uses `sorry`" warnings and nothing else; no `set_option`, no `lemma`. The elaborated types of the two new theorems were compared with their README statements: no binder lost.
- The pull request's text: its two sentences on this folder (the gain of §8.2a; the docstring-only change of `Suggested.lean`) agree with the head. The Dini passages are main's and are rightly not described as this pull request's change.
- Overlaps: one other open pull request touches this roadmap (the marking of core roadmaps) and merges cleanly; no dropped id.

Overlap check: read ZerosOfLFunctions, RiemannHypothesisStatementsAndConsequences and ZeroFreeRegionsAndPrimesInShortWindows; one object is shared, Hadamard's three-circles theorem, owned here (8.2a) and cited by RiemannHypothesisStatementsAndConsequences. Inversion at a Dini point is stated by no other roadmap, on main or open.

Source independence: changed passages only: 3 passages (the Laplace statement, its docstring, the reference entry) compared with 1 source, `pntplus-laplaceinversion`, none shared; largest share of locators `kontorovichtao-pntplus`, about 42 of 109; no layer added, removed or reordered, so the contents comparison stands as before: independent.

Research link: 10.2–10.3 are the contour route from a zero-free region to a prime number theorem with error term, Ingham's theorem as refined by Pintz (Platt–Trudgian 2020, lines 21–56). 13.1 is Erdős problem 392 (Alexeev et al. 2025, §1). 13.2 is Helfgott–Platt's (2013) prime ladder. Titchmarsh Ch. XIV uses 8.2a. This rests on the README and on these sources.

## Not verifiable

- `titchmarsh1986`, Chapter XIV (8.2a): settled as uncertified; not opened.
- The other uncertified sources (`montgomeryvaughan2007`, `brown1967`, `iwanieckowalski2004`, `tenenbaum2015`, `apostol1976`, `hardy1949`, `katznelson2004`) and `dlmf-ch6` beyond its contents page: untouched; as in the previous review.
- The description's counts for the pull request as a whole concern other folders and were not recounted here.

## Source issues

- none

## For the human reviewers

- **Licence.** Sections 7.4, 8.1a, 8.1b, 13.1 and 13.2 cite six files of the IEANTN Lean project (stated Apache-2.0, commit `466b41b`). The Goldbach predicates of 13.2 share their one-sentence statements with `ieantn-goldbach-vocabulary` lines 25 and 38, but differ in name and carrier (`ℝ` against `ℕ`).
- **Licence.** 7.3 now cites `PrimeNumberTheoremAnd/LaplaceInversion.lean` of the project's fork (commit `88fda43`, stated Apache-2.0, text from main). The file opens with its imports, with no copyright header; the two Lean statements here differ from it in name and form.

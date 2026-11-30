# Review of OneSidedPrimeSumBoundsAndAdmissibleData (pull request #3298 at 2ff7e36)
Folder: `TauCetiRoadmap/ShortGRH/OneSidedPrimeSumBoundsAndAdmissibleData/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `1baa1ad`. The one change is on the *Needs:* line of 3.3: the class number bound is now taken from Tau Ceti `NumberField.classNumber_le_bound` (`h_E ≤ 4^n·d_E`) instead of ExplicitNumberFields §5.3. The declaration exists at the pin with that statement, the passage to `h_E ≤ (2^n·d_E)^{n+1}` is correct, and 3.3 (c) follows as before; the description states the change and the loss of the supplier. Accepted, with no finding and no small correction; four format notes are carried over from the previous review, none blocking. Two points are left to the human reviewers.

## N01 — The symbol `C_q` is reused for an arbitrary constant

In 7.4 (e) (line 1518) and in its echo in 0.2 (line 177) the hypothesis is `|R_q(y)| ≤ C_q·y^{β−1}`, while (c) and (d) introduce `C_q` as the constant those items produce. (e) holds for any constant; "for some constant `C`" would say so.

## N02 — The docstring of `Suggested.lean` does not mention Layer 7

The module docstring lists, layer by layer, what the file does not state, and the list stops at Layer 6. A line saying that the comparisons of Layer 7 are not stated there, and why, would keep the list complete.

## N03 — The letter `m` has two meanings within three lines of the method of 3.7

Line 797 says that the modulus `q₀d` is "written `m` there", and the next sentence uses `24m log b` and `m ≤ 2^s` for the rank `m` of the data. Writing "its modulus" for the first would remove the clash.

## N04 — The *Needs:* line of 6.2 keeps a citation for a step that the method takes from 0.2

The line (1153) ends with RiemannHypothesisStatementsAndConsequences §8.4a "for the value of the constant"; the method obtains `F(1) = G_q(1) = c_q` from the transform stated in 0.2, whose own *Needs:* line names §8.4a.

## Previous findings

The previous report, of `1baa1ad`, was an acceptance with no finding (no R01). Its other remarks:

- C01 (the description did not say that 6.2 drops RieszSumsOverPrimesAndExceptionalZeros) — repaired: the description now says that the *Needs:* line of 6.2 no longer names §1.4i of that roadmap and that the roadmap "loses both as suppliers".
- C02 (the description placed the passage from the Chebyshev sum to `R_q` in 6.2) — repaired: the description now says the passage "is stated in the same 4.2 (a)" and that §6.2 "cites it as a comparison and does not use it".
- N01 (`C_q` in 7.4 (e)) — not repaired: passage unchanged; written again as N01.
- N02 (docstring and Layer 7) — not repaired: `Suggested.lean` unchanged; written again as N02.
- N03 (two meanings of `m` in 3.7) — not repaired: passage unchanged; written again as N03.
- N04 (§8.4a on the *Needs:* line of 6.2) — not repaired: line unchanged; written again as N04.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 3.3 *Needs:*, `h_E ≤ 4^n·d_E` ⇒ `h_E ≤ (2^n·d_E)^{n+1}` | `n = 1, 2`; `d_E = 1`; general `n ≥ 1` | `4^n = 2^{2n}`, right side `2^{n(n+1)}·d_E^{n+1}`; `n = 1`: `4d ≤ 4d²`; `n = 2`: `16d ≤ 64d³`; `2n ≤ n(n+1)` iff `n ≥ 1`; `d_E ≤ d_E^{n+1}` as `d_E ≥ 1` | holds |
| 3.3 *Needs:*, the cited declaration | pinned Tau Ceti | `NumberField.classNumber_le_bound (F) [Field F] [NumberField F] : (classNumber F : ℝ) ≤ |(discr F : ℝ)| * 4 ^ finrank ℚ F`; no further hypothesis | as cited |
| 3.3 (c), `log h_E ≤ x^{30}` (statement unchanged) | `n ≤ 2x^{12}`, `d_E = rd_E^n ≤ x^{12n}` | via the form used: `(n+1)(n log 2 + 12n log x) ≤ 3n²·13 log x ≤ 156x^{24} log x ≤ x^{30}` for large `x`; directly from `4^n d_E`: `≤ 2x^{12}(1.39 + 12 log x)` | holds |
| Headlines 0.2, 6.2 (c), 6.3 conditional (Lean, unchanged) | elaboration | three `declaration uses sorry` warnings (lines 83, 97, 106), nothing else | stated |

The rows of the previous review, of `1baa1ad`, for the untouched statements stand as they are there.

- Library declarations opened at the pin: 1, `NumberField.classNumber_le_bound` (`TauCeti/NumberTheory/EffectiveBounds/ClassNumber/Basic.lean`, line 81; docstring lines 79–80).
- Cross-roadmap citations resolved: the changed line removes the only citation of ExplicitNumberFields (the README at this head names it nowhere; on main, ExplicitNumberFields §5.3 exists and itself names the same Tau Ceti declaration). ZeroFreeRegionsAndPrimesInShortWindows §§1.4, 2.1, 2.2, 3.5, 4.2 keep their numbers at this head; its 4.2 (a) changed since `1baa1ad` and still states the comparison that 6.2 cites. DivisibilityOfThetaDerivatives §§1.1, 1.7, cited by 3.3, are untouched by that roadmap's change (which is in its 4.2 and its supplier list).
- The record: the diff adds, removes or renumbers no layer or item; the statement of 3.3 is unchanged.
- The description: its section on changed dependencies states the replacement in 3.3 and that the roadmap loses ExplicitNumberFields as a supplier; nothing in it contradicts this head for this folder.
- Overlap check: read ZeroFreeRegionsAndPrimesInShortWindows (head), and the scope of RiemannHypothesisStatementsAndConsequences and GeneralizedRiemannHypothesisFromWindowBounds as in the previous review; the class number bound is owned by Tau Ceti and cited; nothing else shared, ownership as in the previous review.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`. The files changed outside the folder since `1baa1ad` are four READMEs of the same family, each with a review of its own; no file outside the family is changed.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning.
- Source independence: changed passages only: 1 passage (the *Needs:* line of 3.3) compared with 1 text (the docstring of the Tau Ceti declaration), nothing shared beyond the formula; largest share [ShortProof], which carries nearly all external locators of the README; no layer added or reordered, so the arrangement was not compared again.
- Research link: the end theorems 6.3–6.4 are the Riemann hypothesis for Dirichlet L-functions and for `ζ`, by the route of [ShortProof] with Landau's theorem (Landau 1905). Layer 7 ties the route's objects to the explicit formula for Riesz remainders, Arakelov degrees and Weil heights. Rests on the README's overview and References.

## Not verifiable

- The [ShortProof] locator `New.classNumber_le` on the changed line (kept from the earlier text) was not reopened in this round.
- "[ShortProof] states no such comparison" (Origins of 7.1, 7.2, 7.4) and "[ShortProof] proves the implications 1.1 (f) and 1.1 (g), and states no comparison" (Origin of 7.3): negative statements about a whole repository, in untouched text.

## Source issues

- none

## For the human reviewers

- Scope: the route follows [ShortProof], which the References describe as a Lean formalization of RH and GRH in a GitHub repository at commit `72fead1`; no refereed publication is cited for the route.
- Not tested: [ShortProof], the source with the largest share of locators, was not reopened in this round; its arrangement was not compared with the README's.

# Review of NormalAndPoissonApproximationForDependentSums (pull request #3278 at f039b39)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair is correct. The isolated-vertex bound of 3.2 now carries the exact second moment `e₂ + 2e₁ + 1 − r^(n−1)` in the README, the route and the Lean statement; it agrees with exact enumeration, and the rate `1/s` now holds on the whole range `1 ≤ α < 2`. Every number in the rewritten Examples was recomputed and is right. There are no small corrections and one format note; nothing new is left for a human to decide.

## N01 — "so the statement is a consequence of theirs" in 4.1 holds only up to the factor of `b₃`

In the locator parenthesis of 4.1 (README line 471), the statement with `b₃ ≥ b₃′` follows from the source's theorem with the source's factor `1 ∧ 1.4 λ^(−1/2)`; with the smaller `min(1, λ^(−1/2))` it needs PoissonApproximation 2.3, as the same parenthesis says two sentences earlier. Would "a consequence of theirs up to that factor" be closer?

## Previous findings

- R01 — repaired: "within `μ s⁻² √(2/π) (√2/n) √(V₁ + s²) + μ s⁻³ (e₂ + 2e₁ + 1 − r^(n−1))` of `N(0, 1)`"; route, Examples and `wassersteinEDist_isolatedCount_le` agree.
- C01 (small correction) — repaired by the second option offered: "Their Theorem 1 is stated with the smaller `b₃′` … the `b₃ ≥ b₃′` of their p. 10 is used here". See N01 for the wording.
- N01 (format note) — repaired: both files read "Layer 5: Poisson approximation of counts".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.2 second moment `E(Xˢ − X)² = e₂ + 2e₁ + 1 − r^(n−1)` | exact enumeration of `G(n, p)` × uniform vertex: `(2, ⅓), (3, ½), (4, ⅓), (5, ¾)` | enumeration = formula: `4/3`, `5/2`, `181/81`, `4683/4096`; `n = 2`: `4p` both sides, exponent `2n − 5` junk killed by `n − 2 = 0` | exact | none |
| 3.2 bound, fixed `p = ½` (Examples) | `n = 6, 10, 20` | `3.046`, `7.401`, `161.9` (README `3.05`, `7.40`, `162`); with `1` in place of `1 − r^(n−1)`: `3.106`, `7.414`, `161.9` | Examples true | none |
| 3.2 rate `1/s` for `n^α p → c`, `1 ≤ α < 2` | `p = n^(−3/2)`, `n = 10³, 10⁵, 10⁷`; `p = 1/n`, `n = 10³, 10⁵` | bound `0.4576`, `0.1431`, `0.04522`; bound·`s` = `3.538`, `3.590`, `3.595`; `α = 1`: bound·`s` = `2.402`, `2.401`; old term gave `2.49`, `6.44`, `19.9` | true; factor `n^(α−1)` confirmed (`e₁, e₂, 1 − r^(n−1) ≍ np`, `μ s⁻³ np ≍ 1/s`) | none |
| `wassersteinEDist_isolatedCount_le` (Lean) | elaborated type against README; `n = 2` | last factor `e₂ + 2 * e₁ + 1 - r ^ (n - 1)`, natural exponent `n − 1 ≥ 1` under `2 ≤ n`; equals README | agrees | none |
| 4.1 locator sentence | `min(1, x)` against `1 ∧ 1.4x`; `b₃′ ≤ b₃` | conditioning on `σ(∑_{j ∉ Nᵢ} xⱼ) ⊆ 𝓕ᵢ` gives `b₃′ ≤ b₃` by the `L¹` contraction; `min(1, λ^(−1/2)) ≤ 1 ∧ 1.4 λ^(−1/2)` | true; wording N01 | none |

The rows for the untouched statements stand as in the previous review, of `5af577d`.

- Changed passages read in full: README 3.2 statement, route and Layer 3 Examples, 4.1 locator parenthesis; `Suggested.lean` 3.2 docstring and statement, Layer 5 section comment.
- Source locators: none re-opened; the two the change touches (Ross, Theorem 3.17, p. 27; Arratia–Goldstein–Gordon, p. 10 and Theorem 1, p. 11) were read at those places in the previous review, which recorded `b₃′` in Theorem 1 and `b₃ ≥ b₃′` on p. 10.
- Library declarations opened at the pins: none new; the change cites none.
- Cross-roadmap citations: none added or changed; PoissonApproximation 2.3, cited beside the changed sentence, resolved on main in the previous review.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (12). One-tactic probe of the changed theorem (`simp`, `norm_num`, `positivity`, `rfl`): none closes it.
- Automatic checks: all passed; nothing set aside. No file changed outside the folder.
- Pull request text: title and description read against this head; no sentence is contradicted (3.2 is described by its explicit right side and exact `V₁`, 4.1 by `b₃` on the coordinates outside each neighbourhood).

Overlap check: read BranchingProcessesAndRandomGraphs, PolyaUrnsAndExchangeableSequences, CouplingFromThePast, PoissonApproximation, SteinsMethodForNormalApproximation, MalliavinSteinAndFourthMoment (as in the previous review; the change adds no object); nothing shared.

Source independence: changed passages only; 3 passages compared with 2 sources as recorded in the previous review, none shared (the new sentences are computations made here and one attribution); largest share Ross (arXiv:1109.1880v1), 20 of 25 locators; no layer added, removed or reordered, so the contents comparison stands: independent.

Research link: the bounds are those of Stein's method for local dependence and couplings as in Ross (2011), Arratia–Goldstein–Gordon (1989), Baldi–Rinott (1989), Goldstein–Rinott (1996) and Barbour–Holst–Janson (1992), used for random-graph counts and longest runs; rests on the README's sources and the three texts read.

## Not verifiable

- The two source locators beside the changed sentences were not opened again in this round; they rest on the previous review's reading of the texts.
- Stein (1972), Chen (1975), Baldi–Rinott (1989), Goldstein–Rinott (1996), Barbour–Holst–Janson (1992): cited through the two surveys only, as before.

## Source issues

- none

## For the human reviewers

- Reuse: the README (Scope and ownership) names a public Lean development, ProbabilityApproximation (Apache-2.0), and says nothing is taken from it; that repository was not opened in this review.

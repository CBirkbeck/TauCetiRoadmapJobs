# Review of VariationalInequalities (pull request #4670 at bcf02ea)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no new finding arises from the 27 changed lines. The Conventions sentence on strong monotonicity with modulus `α ≤ 0` is now true (recomputed below), the overview's Lions–Stampacchia bullet carries `α > 0`, and the two format points are settled. There are no small corrections and no format notes; two points remain for the human reviewers (the located sources are preprints and lecture slides; the roadmap restates results that exist in public Lean repositories).

## Previous findings

- R01 — repaired: "the modulus `α` is any real number. Modulus `0` is monotonicity, a negative modulus is still a condition (`F x = -2 x` on `ℝ` is not strongly monotone with modulus `-1`), and for `α ≤ 0` the bound of 1.3 holds trivially."
- C01 — repaired: "For a bounded bilinear form `a` with `a(u, u) ≥ α ‖u‖²` for some `α > 0` and a nonempty closed convex `K`", as in 2.2 and `lionsStampacchia` (`hα : 0 < α`).
- N01 — repaired: the paragraph on prior formalizations ends "No declaration was copied from any of them."; no sentence about Tau Ceti after the pin remains in the README.
- N02 — repaired: "`K = [0, 1]` and `F x = -x`: 3.1 applies; the solutions are `0` and `1`; there is no uniqueness without monotonicity."

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Conventions: modulus `0` is monotonicity | definition at `α = 0` | `0·‖x-y‖² ≤ ⟪x-y, Fx-Fy⟫` is the monotone-set condition on `K.graphOn F` for `innerₗ E` | holds |
| Conventions: negative modulus is a condition | `F x = -2x` on `ℝ`, `α = -1`, `d = x-y` | right side `-2d²`, left side `-d²`; `-d² ≤ -2d²` false for `d ≠ 0` | holds |
| Conventions and 1.3: bound trivial for `α ≤ 0` | `α ≤ 0`, any `x₁, x₂, f₁, f₂` | `α‖x₁-x₂‖ ≤ 0 ≤ ‖f₁-f₂‖`; Lean statement has `α : ℝ` with no sign hypothesis | holds |
| Overview and 2.2 Lions–Stampacchia | `a = 0`, `K = E = ℝ`, `ℓ v = v` (`α ≤ 0`) | no `u` has `0 ≥ v - u` for all `v`; excluded by "for some `α > 0`" | overview now equals 2.2 and the Lean signature |
| Layer 3 Example | `K = [0,1]`, `F x = -x`, `x₀` any | sublevel set closed in compact `K`, so 3.1 applies; at `0`: `0 ≥ 0`; at `1`: `1-y ≥ 0`; at `0<x<1`, `y=1`: `-x(1-x) < 0` | holds: solutions `{0, 1}` |

The rows for the untouched statements stand as in the previous review, of `c5bc8da`; the diff changes no statement of a layer and no line of `Suggested.lean`.

- Previous remarks checked at this head: 4 (R01, C01, N01, N02), all repaired; no repair introduced a new problem.
- Library and Lean declarations opened: `IsStronglyMonotoneOnWith`, `mul_norm_sub_le_of_mem_viSolutionSet` and `lionsStampacchia` in `TauCetiRoadmap/VariationalInequalities/Suggested.lean`, each agreeing with the changed README sentences.
- Source locators: none in the changed passages; the seeded sample falls outside them and stands as verified in the previous review.
- Cross-roadmap citations: none added, removed or changed by the diff.
- Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: 14 `sorry` warnings, nothing else; single `import Mathlib`, no `set_option`.
- Automatic checks: rerun on this head, all passed.
- Pull request text read against the head: the last paragraph of the account of repairs states the four changes of this head correctly; title, layer list, suppliers and boundaries agree with the head; no correction.

Overlap check: read KakutaniFixedPointAndContinuousGames, PotentialGamesAndPriceOfAnarchy, RegretMinimizationAndEquilibria, ApproximateNashEquilibria, GeneralEquilibriumTheory, EvolutionaryGameTheory; nothing shared (as in the previous review; the diff adds no object, and no open pull request changes this roadmap or drops an id it cites).

Source independence: changed passages only; 4 passages compared with 5 sources, none shared (the new sentences are the roadmap's own computations and have no counterpart in a source); largest share [C] and [O], 3 of 10 locators each; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Lions–Stampacchia and Hartman–Stampacchia are the existence theory behind obstacle problems ([C] §2.1) and behind Arefizadeh–Nedić 2025 on Minty solutions and Gourdel–Le Van–Pham–Tran Viet 2026 on fixed-point equivalences; Layer 5 is Rosen 1965. Rests on the sources read.

## Not verifiable

- Rosen 1965 and Kinderlehrer–Stampacchia 1980: not read; the README gives them no locator.
- The credits to PaperLib, `math-convex-analysis`, `numlib-auto`, `atlas-lean` and `lean-CKMA` (declaration names, what each proves): the repositories were not opened in this review.

## Source issues

- none

## For the human reviewers

- Scope: all ten locators point to arXiv preprints or lecture material ([C] lecture notes, [AN] 2025, [L] 2013, [G] 2026, [O] course slides); the two refereed references, Rosen 1965 and Kinderlehrer–Stampacchia 1980, carry no locator.
- Licence: the README's paragraph on prior formalizations (in "Scope and ownership") says most targets exist in five public Lean repositories, four stated as Apache-2.0, and that no declaration was copied; the repositories were not opened in this review.

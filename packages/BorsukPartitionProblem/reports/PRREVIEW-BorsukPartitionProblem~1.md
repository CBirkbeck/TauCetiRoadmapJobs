# Review of BorsukPartitionProblem (pull request #3541 at c8e7fdd)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, route, Check and number was recomputed (the simplex coordinates, the Lusternik–Schnirelmann argument for the ball, the three-point lemma and the choice of sectors in the plane, the distance formula and diameter of the Kahn–Kalai set, the values for `p = 13`, the binomial and Bertrand estimates), every source locator was read in Kahn–Kalai and in Pak, and every cited Mathlib declaration and supplier section was opened; nothing failed. There are no small corrections and two format notes, none blocking. Two points are left for the human reviewers (the status of Pak's text, and the public Lean developments named under *Prior formalization*, which were not opened).

## N01 — The Conventions bullet on splitting is true only in a nonempty space, while 1.1 defines the predicate on every pseudometric space

In the *Splitting* bullet of the Conventions (line 45), "a set with `diam S = 0` … never splits" and "no set splits into `0` parts" hold in `ℝᵈ`; in the empty space the empty set splits into `0` parts (the colouring to `Fin 0` exists and there is no class). The bullet does say "since the space is nonempty"; saying "in `ℝᵈ`" at its start, and "or two points at distance `0`" for a pseudometric space, would remove the ambiguity with 1.1.

## N02 — Two `*Needs:*` lines omit a declaration their route names

The route of 1.6 uses `Metric.diam_mono` (line 130) and its `*Needs:*` line (line 141) does not list it; 1.3 uses `finFunctionFinEquiv` and has no `*Needs:*` line (its Dependencies entry says "1.1, Mathlib").

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `SplitsIntoSmaller` | `{x, y}`, `m = 1, 2`; `univ ⊆ ℝ`; `m = 0`; `≤` variant | two classes diam `0 < dist x y`; one class diam `= diam S`; `diam univ = 0`, no class `< 0`; `Fin 0` has no map from nonempty space | holds; `≤` variant excluded by first Check | N01 |
| 1.2 `borsukNumber` | `d = 0`, `d = 1` | `d = 0`: defining set is all of `ℕ`, `sInf = 0`; `d = 1`: halves of `[a, b]` have diam `≤ (b−a)/2 < b−a`, with 1.5 gives `2` | holds | none |
| 1.3 cubes | `d = 0, 1, 2` | `d = 0`: no set, `1⁰ = 1`; same-colour points differ `≤ D/(d+1)` per coordinate, distance `≤ √d·D/(d+1)`: `D/2`, `0.471 D` | holds | none |
| 1.4 threshold | `d = 0`; `m <` and `≥ f(d)` | `d = 0`: `0 ≤ m` and right side vacuous; set nonempty by 1.3 so `sInf` is attained; `Fin.castLE` adds empty classes of diam `0 < diam S` | both directions hold | none |
| 1.5 simplex | `d = 1, 2`; `d = 0` | `t = (1−√(d+1))/d` solves `dt² − 2t − 1 = 0`; `dist(eᵢ,v)² = 1 − 2t + dt² = 2`; `d = 1`: points `1`, `1−√2`; `d = 0` would read `1 ≤ 0`, excluded by `1 ≤ d` | holds | none |
| 1.6 ball | `d = 1`, `d = 2` | `d = 1`: one class is `[−1,1]`, diam `2`; route: target `ℝ⁰`, `c(x) = c(−x) = 0`; general: `infDist = 0` puts `x, −x` in closed `Fⱼ` of diam `< 2` | holds; supplier 4.1 hypotheses met (`finrank = d−1 < d`, `r = 1`) | N02 |
| 2.1 `f(2) = 3` | three-point identity; arcs; equilateral triangle; two points at `2π/3`; disc of diameter 1 | `|z₃−m|² − |z₁−z₂|²/4 = ⟪z₁−z₃, z₂−z₃⟫`; acute: `ρ = a/(2 sin α) ≤ a/√3`; `s²+t²+st ≤ 3R² = D²`, equality only at the two corners; Check: `θ = π` separates the two points; sector class diam `√3/2` | holds; each case of step 1 leaves at most one corner direction in `U` | none |
| 3.1 `cutVector` | `m = 3`, `A = {0}`, `B = {1}`; complement; all pairs for `m = 4, 8, 12` | `(1,1,0)` vs `(1,0,1)`: 2 differences, `s(m−s) = 2`; `s = m` gives `0`; brute force: `dist² = s(m−s)` for every pair | holds | none |
| 3.2 `kahnKalaiSet` | `p = 1, 2, 3` | distinct cut vectors: `4, 56, 792 = C(4p, 2p−1)` | holds | none |
| 3.3 diameter | `p = 0, 1, 2, 3` | `p = 0`: one point, `0 = 2·0`; brute force max `dist²`: `4, 16, 36`, attained exactly when `|A ∩ B| = p − 1`; witness sets have sizes `2p−1`, meet in `p−1` | holds | none |
| 3.4 parts | `p = 2`; `p = 1` (not prime); `m = 0` | `56 ≤ 9m` gives `m ≥ 7`; `p = 1`: `4/1 = 4`, true value `4`; `m = 0`: hypothesis false (nonempty space) | holds; supplier 2.4 statement matches (`#A = 2p − 1`, `#(A ∩ B) ≠ p − 1`, bound `∑ i < p`) | none |
| 3.5 dimension `C(4p,2) − 1` | `p = 2, 13` | coordinate sum `(2p−1)(2p+1)` constant, hyperplane of dimension `n − 1`: `27`, `1325` | holds | none |
| 3.6 `1663 ≤ f(1325)` | exact integers | `N = 477551179875952`, `B = 287191809724`, `1662B = 477312787761288 < N ≤ 1663B = 477599979571012`; other primes: `7, 11, 28, 76, 590` in dimensions `27, 65, 189, 377, 945` | holds | none |
| 3.7 asymptotic | `1 ≤ p ≤ 400`; `64 ≤ d ≤ 200000` | `3·3ᵏN_p > 2·5ᵏB_p` for all `p ≤ 400`; factor `≥ 5/3` iff `8i ≤ 12p − 5`; `8p² ≤ 32n² ≤ (8/9)d`; `(2/3)(5/3)^(1/2)(5/3)^(1/3) = 1.0204 > 1`; Bertrand chain true on the whole range | holds | none |

- Source locators checked against the text: 11 (Kahn–Kalai §1 p. 60, §2 p. 61 for `S(A, B)`, the dimension and the partition bound, Theorem 1 and Theorem 2 p. 61, §3 Remark 1 p. 62; Pak Corollary 1.8 pp. 14–15, Theorem 3.2 and §3.3 p. 27, Theorem 3.3, §3.5 p. 29); all agree.
- Library declarations opened at the pin: 22 Mathlib names of the supplier contracts, each in the file the README gives (among them `Convex.helly_theorem_compact'` in `Mathlib/Analysis/Convex/Radon.lean`, `Nat.exists_prime_lt_and_le_two_mul`, `Metric.diam_closedBall_eq` with `[Nontrivial E]`, `Affine.Triangle.dist_div_sin_oangle_eq_two_mul_circumradius`); no Borsuk number, splitting predicate, cut vector or Jung theorem in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved on main: LinearAlgebraMethodInCombinatorics 2.4 (`card_le_sum_choose_of_inter_ne`) and its Scope sentence; TopologicalCombinatorics 4.1 (`borsuk_ulam`) and its Scope sentence; TopologicalDataAnalysis §6.1 (Jung for finite sets, in a route).
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (10 declarations); the 14 elaborated types were compared with the README statements, none lost a binder, none differs in generality.
- One-tactic probe on a copy of the file (`rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`, `decide`): none of the 10 theorems closes; no padding.
- Downstream use: `borsukNumber 2 = 3`, 2 clauses: the Borsuk number → 1.2; the plane `EuclideanSpace ℝ (Fin 2)` → Mathlib. Downstream use: `1663 ≤ borsukNumber 1325`, 1 clause: the Borsuk number → 1.2 (proof through 3.5, supplier LinearAlgebraMethodInCombinatorics 2.4). Downstream use: `∃ c > 1, ∃ d₀, ∀ d ≥ d₀, c ^ √d ≤ borsukNumber d`, 3 clauses: the Borsuk number → 1.2; `Real.sqrt`, real power → Mathlib; quantifier order (`c`, then `d₀`, then `d`) as in 3.7. All three are in `Suggested.lean` (taken from the README's headline list and Kahn–Kalai, Theorem 1).
- Automatic checks: all passed on this head.

Overlap check: read BodiesOfConstantWidth, HellyTypeTheoremsAndPiercing, IlluminationAndCoveringByHomothets, TopologicalCombinatorics, TopologicalDataAnalysis, MeanWidthAndCauchyFormulas; nothing shared (BodiesOfConstantWidth names Borsuk's problem as left out; Jung's theorem for finite sets belongs to the route of TopologicalDataAnalysis §6.1 and is a route step, not a target, here).

Source independence: 12 passages compared with 2 sources, none shared; largest share KahnKalai1993, 8 of 14 locators; contents compared with KahnKalai1993 (§1 introduction, §2 construction, §3 remarks) and with Pak2010 §3: independent, the three layers follow neither.

Research link: Layer 3 is the construction and Theorem 1 of Kahn and Kalai (1993), the disproof of Borsuk's conjecture, with the Frankl–Wilson forbidden-intersection method; Layers 1–2 are Borsuk's (1933) problem and its planar case. Rests on the README and on Kahn–Kalai §1–§3, read.

## Not verifiable

- The *Prior formalization* paragraph (formal-conjectures, the mo271 fork, openai/math, atlas-lean: file names, declaration names, commits, licences): these repositories are not among the pinned libraries and were not opened.
- Ownership against open pull requests was checked through the search over the open heads (no other roadmap states a Borsuk number or a partition into parts of smaller diameter), not by reading each of them.

## Source issues

- none

## For the human reviewers

- **Licence.** Pak2010 was read from the author's own page (an author's version dated April 20, 2010, which the README cites as such); its page numbers are those of that version, not of a published edition.
- **Licence.** README lines 427–456 name four public Lean developments with Borsuk material, one (atlas-lean) with a notice restricting use for model training, and say nothing is taken from them; `Suggested.lean` was not compared with those repositories.

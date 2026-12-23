# Review of BoundedConicHulls (pull request #2215 at ccbb181)

**Verdict:** needs changes

**Summary.** Needs changes: one finding. Every statement, Check and example of the roadmap was recomputed and is true, and every sampled locator that could be read matches its source; but the hull theorem is planned only for branches cut out by a coordinate box, while the theorem its own sources state has no box, and the unboxed statement is excluded from scope with no owner. There is one small correction and one format note, neither blocking. A licence question about the author's own Lean repository is left for the human reviewers.

## R01 (P2) — The hull theorem is stated only for the boxed lift, below the generality of the sources it cites

A user whose branches are bounded by anything other than a coordinate box (a ball given by a second-order cone constraint, a simplex), or are unbounded with a common recession part, gets no theorem from this roadmap, and a later roadmap for the general conic-union theorem would have to restate 2.1 and 3.2 as corollaries. A roadmap plans the general statement and keeps the special case as a consequence.

The exclusion is explicit: in Scope and ownership (line 314), "Unbounded unions, common-summand theorems, … are outside this bounded roadmap", and in 2.1 (line 211), "this is the stated bounded variant, not their full unboxed theorem". No other roadmap is named as the owner, and none on main or among the open roadmaps states a hull of a union of conic sets. The cited theorem has no box: Bernal Neira–Grossmann, arXiv v3, Theorem 1, pp. 7–8 (BG21 lines 349–385), for `P i = {x | A i x ≽ b i}`, gives `conv ⋃ P i ⊆ proj` always, `proj ⊆ cl conv ⋃ P i` when every `P i` is nonempty, and equality when `P i = S i + W`; Lodi–Tanneau–Vielma Theorem 4 (p. 10) and Ben-Tal–Nemirovski Proposition 3.3.5 (pp. 99–100) say the same. The scaled bounds appear only in the HR-Cone model (BG21 line 401).

The boxed statement is a special case of an unboxed one with the same proof. For pointed cones `K i` with `∀ i w, A i w ∈ K i → w = 0`, the set `{∑ i, v i | 0 ≤ w i, ∑ i, w i = 1, A i (v i) − w i • b i ∈ K i}` equals `convexHull ℝ (⋃ i, P i)`, empty branches allowed: a zero weight gives `A i (v i) ∈ K i`, so `v i = 0`; a positive weight normalizes into `P i`; one-hot points lift because `0 ∈ K j`. Taking the residual `(A x − b, x − l, u − x)` and the cone `K × ℝⁿ₊ × ℝⁿ₊` turns this lift into `lift D K` exactly, and the hypothesis holds because `w ≥ 0` and `−w ≥ 0` force `w = 0`. I wrote the unboxed statement over arbitrary real modules `E i` with `K i : PointedCone ℝ (E i)` as a test statement: it elaborates at the pin with `sorry` as its only warning.

The smallest change: add a section 2.2 to Layer 2 for the unboxed lift with (a) `convexHull ℝ (⋃ i, P i) ⊆` its projection; (b) the projection `⊆ closure (convexHull ℝ (⋃ i, P i))` when every `P i` is nonempty (Theorem 1(1)); (c) equality under `∀ i w, A i w ∈ K i → w = 0`; (d) equality with the closed hull when `P i = S i + W`, `S i` nonempty compact convex, `W` closed convex (Theorem 1(2)). Say in 2.1 that `hull_exact` follows from (c) with the augmented cone, state (b) and (c) in `Suggested.lean`, and drop "Unbounded unions, common-summand theorems" from line 314 with the qualifying clauses of lines 211 and 280. A negative control for (b) and (c): `P₁ = {0}` (`A = id`, `b = 0`, `K = {0}`) and `P₂ = ∅` (`A = 0`, `b = 1`, `K = {0}`) on ℝ give the whole line as projection (`w = (1,0)`, `v = (0,x)`), while the hull is `{0}`. Sections 2.1 and 3.2 keep their numbers.

## C01 — The lift of 1.2 is one disjunction of HR-Cone with its binary variables relaxed, not HR-Cone itself

In 1.2 (line 80) the text says of `L`: "This is the finite scaled-box HR-Cone construction of Bernal Neira–Grossmann". HR-Cone in the source (arXiv v3 p. 8, BG21 lines 388–405) is an optimization model over several disjunctions `k`, with an objective, global constraints, logic constraints and `y ∈ {0,1}`; `L` is the constraint set of a single disjunction with `y` replaced by weights `λ i ≥ 0`. A reader who opens the source finds a different object. Saying "the continuous relaxation of the constraints of one disjunction of HR-Cone" would make the sentence exact.

## N01 — A few sentences describe how the text was prepared

"with intentional admissions rather than proofs" (line 13), "the inspected 2001/6/18 layout" and "no identity of uninspected editions is assumed" (lines 360–362), and the last sentence of Software provenance (lines 378–380), which instructs an implementer, are process wording; the first two could give the edition cited, and the third could be left to the pull request's description.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 `branch`, `boundedUnion` | `n=1`, `A=0`, `K={0}`, `b=0` and `b=1`; `n=0`; empty `ι` | residual `0` in `{0}`: branch `[0,1]`; residual `−1`: `∅`; `n=0`: box is the point, residual `−b i`; union `∅` | Checks true | none |
| 1.2 `lift`, `sumBlocks`, `projection`, `fullLift` | interval branch; empty `ι`; only the empty branch; wrong model "sum the weights" | `(1,1/2)`: residual `0`, `0 ≤ 1/2 ≤ 1`; empty sum `0 ≠ 1` so `L=∅`; `λ=1` gives residual `−1`, `L=P=∅`; weights give `{1}`, blocks `[0,1]` | Checks true, each excludes a wrong model | C01 (wording) |
| 1.3 bounds and zero block | `λ i = 0`; `l<0`; `l j > u j`; `n = 0` | `0 ≤ v ≤ 0`; `l λ ≥ min(l,0)` both signs of `l`; `(l j − u j) λ i ≤ 0` forces `λ=0`, contradiction with sum `1`; `n=0` vacuous | true | none |
| 1.4 normalization, one-hot, empty branch | `λ i>0`; one-hot at `i`; non-cone control `K={1}`, `b=−2` | `A(v/λ)−b = λ⁻¹(Av−λb) ∈ K`, `l ≤ v/λ ≤ u`; other blocks: residual `0 ∈ K k`, bounds `0≤0≤0`; control: `2λ=1`, `λ=(1/2,1/2)`, sums `0` and `1`, branches empty | true; control shows cone hypothesis needed | none |
| 2.1 `hull_exact` | two intervals in `[0,3]`; `K₂=ℝ²`; `K=(0,∞)`; empty `ι`; `l>u`; non-closed cone | `(1/2,1/2)`, blocks `(1/2,1)`: residuals `0`, sum `3/2`; `U=P=[0,1]`; without `0∈K`: `U=[0,1]`, `L=∅`; `∅=conv ∅`; both sides `∅` | true both inclusions | R01 (generality) |
| 2.1 Example | `1≤x≤2`, weights `(2−x,x−1)` | blocks `(2−x, 2(x−1))`, sum `x`; residuals `0` | true | none |
| 3.1 compactness | two intervals; `n=0`, `m=(0,1)`; half-plane cone | `0≤v₁≤s`, `2(1−s)≤v₂≤3(1−s)`; `−λ₂≥0` gives `L={((1,0),0)}`; `(v,1)∈K` iff `v>0`, `P=(0,1]` not closed | true; closedness needed | none |
| 3.2 `closed_hull_exact` | two intervals; empty `ι`; half-plane cone | `[0,3]` both sides; `∅` both sides; `closure = [0,1] ≠ (0,1] = P` | true; follows from 2.1 and 3.1 in two steps, not one tactic | R01 |
| Unboxed statement (c) of R01 | augmented cone `K×ℝⁿ₊×ℝⁿ₊`; `P₁={0}`, `P₂=∅` unboxed | residual gives the four constraints of `lift`; `w≥0`, `−w≥0` gives `w=0` (Lean closes); control: projection `ℝ`, hull `{0}` | statable, elaborates | R01 |
| One-tactic probe of the five theorems | `rfl`, `simp` with the definitions unfolded | none closes; `simp` leaves `IsCompact {…}` and the closure equality open | no padding | none |

- Sources: 9 locators checked against the text. BG21 arXiv v3 Theorem 1 (lines 349–385, printed pp. 7–8) and HR-Cone (lines 388–405, p. 8); Gusev–Bernal Neira arXiv v2 Proposition 1 with its zero-weight case (lines 350, 378, printed p. 8) and the passage before Proposition 2 (lines 460, 468, p. 10); Ben-Tal–Nemirovski Proposition 3.3.5 (line 6636, p. 99; (i) and (3.3.24) on p. 100; the positive-weight normalization on p. 101, lines 6755–6791); Lodi–Tanneau–Vielma Theorem 4 (line 391, p. 10). All match.
- Library: 20 Mathlib supplier names of the contracts table looked up at `1b1ccf4`; `PointedCone.convex`, `smul_mem`, `smul_mem_iff` opened in `Mathlib/Geometry/Convex/Cone/Pointed.lean`. `Convex.convexHull_union` (`Mathlib/Analysis/Convex/Join.lean`) is the two-set join formula, not the lift: no duplication. Tau Ceti at `2fd255d` has no hull-of-union statement; `antitoneOn_mul_map_div` is in `TauCeti/Analysis/Convex/Perspective.lean` as the README says.
- Cross-roadmap citations: the README cites no roadmap; no citation table is owed. Nothing outside the folder changes.
- Overlap check: read ExponentialCone, ConvexLifting, FiniteAffineBoundTightening (main) and searched the open heads, ExactPenalties and IntegerHullsAndChvatalGomoryCuts among them, for hulls of unions and disjunctive lifts; nothing shared (ExponentialCone leaves boxed-union hulls to this roadmap; IntegerHullsAndChvatalGomoryCuts excludes disjunctive formulations).
- Dependency check: `depcheck: 88 roadmaps, 363 edges, 0 problem(s)`; no UPWARD or CYCLE line. The section check is unavailable in this checkout.
- Automatic checks: all passed at `ccbb181`. Elaboration: `lake env lean` on `Suggested.lean` gives 5 `sorry` warnings and nothing else; the elaborated types of the 14 declarations agree with the README (`branch` and `boundedUnion` carry no `[Fintype ι]` and do not use it).
- Downstream use: `hull_exact`, 4 clauses: finite index → `[Fintype ι]`; data → `Data`; cones → Mathlib `PointedCone`; `projection`, `boundedUnion` → 1.1, 1.2. `closed_hull_exact`, 5 clauses: the same and closedness → `IsClosed`. `isCompact_lift`, 3 clauses: `Data`, closed sets, `lift` → 1.2. All stated in `Suggested.lean`.
- Filed text: none found.

Source independence: 8 passages compared with 4 sources (BG21, Gusev–Bernal Neira, Ben-Tal–Nemirovski, Lodi–Tanneau–Vielma), none shared; largest share BG21 and Ben-Tal–Nemirovski, 5 of 14 locator sites each; contents compared with BG21 (Section 3 and appendix): independent, the three layers follow the dependencies 1.1–1.4 → 2.1 → 3.2.

Research link: `hull_exact` and `closed_hull_exact` are the boxed case of the hull theorem for unions of conic-representable sets (Ben-Tal–Nemirovski 2001, Proposition 3.3.5), which Lodi–Tanneau–Vielma (2020) and Bernal Neira–Grossmann (2024) use for disjunctive cuts and hull reformulations of generalized disjunctive programs; rests on the sources read.

Scope: mainstream mathematics — convex optimisation; headline theorem in Ben-Tal–Nemirovski (SIAM, 2001), Bernal Neira–Grossmann (Comput. Optim. Appl. 88, 2024, pp. 251–312) and Ceria–Soares (Math. Program. 86, 1999), venues verified in Crossref. The pull request's author co-wrote the second; the theorem does not rest on it alone.

## Filed text

Filed text: none found.

## Not verifiable

- Bernal Neira–Grossmann, published version, pp. 259–260: not read (publisher page); the arXiv v3 text was read instead.
- Ceria–Soares, Theorem 1, pp. 600–601: paywalled; only the journal, volume and pages were confirmed in Crossref.
- The description's statements about private checks, their axiom reports and the two CI runs: the checks are not in the pull request and the runs were not opened.
- The section check: unavailable in this checkout.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` shares the names `Data`, `LiftPoint`, `branch`, `boundedUnion`, `lift`, `projection`, `fullLift` with `lean-modern/Chapter08ContinuousHull.lean` of `bernalde/complete-retained-library`, the pull request author's repository, which README lines 374–380 describe as Apache-2.0.
- Generality: R01 asks for the unboxed theorem; the description says the author chose to keep the bounded statement when the unboxed extension was proposed. Whether the roadmap may stay bounded is yours to decide.
